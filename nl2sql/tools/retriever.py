import hashlib
import json
import chromadb
from chromadb.utils import embedding_functions

chroma_client = chromadb.PersistentClient(path="./vectordb")

bge_m3_ef = embedding_functions.SentenceTransformerEmbeddingFunction(
    model_name="BAAI/bge-m3"
)

#collection 생셩(DB의 테이블 같은 개념)
schema_collection = chroma_client.get_or_create_collection(
    name="schema_collection",
    embedding_function=bge_m3_ef
)
fewshot_collection = chroma_client.get_or_create_collection(
    name="fewshot_collection",
    embedding_function=bge_m3_ef
)
program_collection = chroma_client.get_or_create_collection(
    name="program_collection",
    embedding_function=bge_m3_ef
)




def _schema_entries(data):
    return [(f"schema_{i}", json.dumps(schema, ensure_ascii=False), None) for i, schema in enumerate(data)]


def _fewshot_entries(data):
    return [(f"fewshot_{i}", fs["question"], {"query": fs["sql"]}) for i, fs in enumerate(data)]


def _program_entries(data):
    # 프로그램 이름, 별칭을 각각 문서로 임베딩
    return [(f"program_{i}_{j}", name, {"specs": json.dumps(program["specs"])})
            for i, program in enumerate(data)
            for j, name in enumerate([program["name"]] + program["aliases"])]


# (컬렉션, 원본 파일, 원본 → [(id, 문서, 메타데이터)])
SOURCES = [
    (schema_collection, "data/schema_docs.json", _schema_entries),
    (fewshot_collection, "data/few_shot_examples.json", _fewshot_entries),
    (program_collection, "data/program_specs.json", _program_entries),
]


def init_vector_db_if_need():
    """원본 JSON 이 바뀐 컬렉션만 다시 임베딩한다. 서버가 뜰 때마다 실행한다.

    컬렉션 메타데이터에 원본 파일의 sha256 을 남겨 두고, 다르면(또는 비어 있으면) 다시 넣는다.
    저장소의 vectordb 가 오래됐거나 원본 JSON 만 고쳐도 다음 기동에서 맞춰진다.
    """
    for collection, path, to_entries in SOURCES:
        with open(path, "rb") as f:
            raw = f.read()
        digest = hashlib.sha256(raw).hexdigest()
        if collection.count() > 0 and (collection.metadata or {}).get("source_sha256") == digest:
            continue

        print(f"vector db 갱신: {collection.name} ({path} 변경)", flush=True)
        entries = to_entries(json.loads(raw.decode("utf-8")))
        ids = [entry_id for entry_id, _, _ in entries]
        keep = set(ids)
        stale = [i for i in collection.get(include=[])["ids"] if i not in keep]
        if stale:
            collection.delete(ids=stale)
        metadatas = [meta for _, _, meta in entries]
        collection.upsert(
            ids=ids,
            documents=[doc for _, doc, _ in entries],
            metadatas=metadatas if any(m is not None for m in metadatas) else None,
        )
        collection.modify(metadata={"source_sha256": digest})


REQUIRED_TABLES = ["modules", "categories"]
PROGRAM_MATCH_THRESHOLD = 0.075
SPEC_LABELS = {"vram_gb": "VRAM", "ram_gb": "RAM", "storage_gb": "저장공간"}


def get_schema(question: str) -> str:
    """질문과 연관된 스키마 정보를 반환. modules, categories는 항상 포함"""
    required = schema_collection.get(
        where_document={"$or": [{"$contains": f'"table": "{t}"'} for t in REQUIRED_TABLES]}
    )

    # modules, categories 테이블을 제외한 나머지에서 유사도 검색
    results = schema_collection.query(
        query_texts=[question],
        n_results= 6 - len(REQUIRED_TABLES),
        where_document={"$and": [{"$not_contains": f'"table": "{t}"'} for t in REQUIRED_TABLES]}
    )

    docs = required.get("documents", []) + results.get("documents", [[]])[0]
    return "\n".join(docs) if docs else "관련 스키마 없음"

def get_examples(question: str) -> str:
    """few shot을 위한 질문-쿼리 예시문을 반환"""
    results = fewshot_collection.query(
        query_texts=[question],
        n_results=3
    )

    docs = results.get("documents", [[]])[0]
    metas = results.get("metadatas", [[]])[0]

    few_shot_str = ""
    for doc, meta in zip(docs, metas):
        few_shot_str += f"Question: {doc}\nSQL: {meta['query']}\n\n"

    return few_shot_str if few_shot_str else "참고할 예시 없음"

def get_program_requirements(program: str) -> str:
    """프로그램의 권장 사양을 반환. 찾지 못하면 빈 문자열"""
    results = program_collection.query(
        query_texts=[program],
        n_results=1
    )

    # 유사도 검색은 항상 가장 가까운 문서를 반환하므로 거리로 없는 프로그램을 걸러냄
    if results["distances"][0][0] > PROGRAM_MATCH_THRESHOLD:
        return ""

    specs = json.loads(results["metadatas"][0][0]["specs"])
    requirements = [f"{label} {specs[key]}GB 이상" for key, label in SPEC_LABELS.items() if specs[key] is not None]
    if specs["cpu_cores"] is not None:
        requirements.append(f"CPU {specs['cpu_cores']}코어 이상")
    return ", ".join(requirements)
