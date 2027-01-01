{

   // Essentials
   "trustgraph-base": import "core/trustgraph.jsonnet",
   "rev-gateway": import "core/rev-gateway.jsonnet",
   "pulsar": import "pubsub/pulsar.jsonnet",
   "pulsar5": import "pubsub/pulsar5.jsonnet",
   "rabbitmq": import "pubsub/rabbitmq.jsonnet",
   "kafka": import "pubsub/kafka.jsonnet",

   // LLMs
   "azure": import "llm/azure.jsonnet",
   "azure-openai": import "llm/azure-openai.jsonnet",
   "bedrock": import "llm/bedrock.jsonnet",
   "claude": import "llm/claude.jsonnet",
   "cohere": import "llm/cohere.jsonnet",
   "dashscope": import "llm/dashscope.jsonnet",
   "deepseek": import "llm/deepseek.jsonnet",
   "glm": import "llm/glm.jsonnet",
   "googleaistudio": import "llm/googleaistudio.jsonnet",
   "llamafile": import "llm/llamafile.jsonnet",
   "lmstudio": import "llm/lmstudio.jsonnet",
   "mistral": import "llm/mistral.jsonnet",
   "ollama": import "llm/ollama.jsonnet",
   "near-ai": import "llm/near-ai.jsonnet",
   "openai": import "llm/openai.jsonnet",
   "opendesign": import "llm/opendesign.jsonnet",
   "vertexai": import "llm/vertexai.jsonnet",
   "tgi": import "llm/tgi.jsonnet",
   "vllm": import "llm/vllm.jsonnet",

   // Embeddings
   "embeddings-ollama": import "embeddings/embeddings-ollama.jsonnet",
   "embeddings-hf": import "embeddings/embeddings-hf.jsonnet",
   "embeddings-fastembed": import "embeddings/embeddings-fastembed.jsonnet",

   // OCR options
   "ocr": import "ocr/ocr.jsonnet",
   "mistral-ocr": import "ocr/mistral-ocr.jsonnet",

   // Vector stores
   "vector-store-milvus": import "vector-store/milvus.jsonnet",
   "vector-store-qdrant": import "vector-store/qdrant.jsonnet",
   "vector-store-pinecone": import "vector-store/pinecone.jsonnet",

   // Keyword (BM25) index - sparse retrieval path for Document-RAG.
   // Including it turns on hybrid retrieval (vector + keyword, RRF-fused).
   "keyword-index-fts5": import "keyword-index/fts5.jsonnet",

   // Image-to-text - describes images with a vision-capable model over an
   // OpenAI-compatible endpoint (serves the optional image-to-text service)
   "image-to-text-openai": import "image-to-text/openai.jsonnet",

   // Object store (S3-compatible) for the librarian. Import exactly one of
   // these to select how the librarian gets its object store.
   "garage": import "backends/garage.jsonnet",

   // Distributed Garage override (include AFTER garage)
   "garage-cluster": import "backends/garage-cluster.jsonnet",

   // Iceberg REST catalog (Altinity ice-rest-catalog with embedded SQLite).
   // Requires an S3-compatible object store (e.g. garage) for warehouse storage.
   "ice-rest-catalog": import "backends/ice-rest-catalog.jsonnet",


   // External S3-compatible store (AWS S3, R2, managed MinIO, ...). Deploys
   // nothing; wires the librarian to read creds from env-var secrets.
   "object-store-s3": import "backends/object-store-s3.jsonnet",

   // Distributed Qdrant override (include AFTER vector-store-qdrant)
   "qdrant-cluster": import "backends/qdrant-cluster.jsonnet",

   // Triples stores
   "triple-store-cassandra": import "triple-store/cassandra.jsonnet",
   "triple-store-neo4j": import "triple-store/neo4j.jsonnet",
   "triple-store-falkordb": import "triple-store/falkordb.jsonnet",
   "triple-store-memgraph": import "triple-store/memgraph.jsonnet",

   // Row stores
   "row-store-cassandra": import "row-store/cassandra.jsonnet",

   // Self-hosted Cassandra (single node). List this to deploy it; consumers
   // talk to host "cassandra". Mutually exclusive with cassandra-external.
   "cassandra": import "backends/cassandra.jsonnet",

   // Distributed Cassandra override (include AFTER the cassandra store)
   "cassandra-cluster": import "backends/cassandra-cluster.jsonnet",

   // External (managed/secured) Cassandra: deploys nothing, supplies
   // connection via env secrets. Mutually exclusive with cassandra-cluster.
   "cassandra-external": import "backends/cassandra-external.jsonnet",

   // Observability support
   "grafana": import "monitoring/grafana.jsonnet",
   "loki": import "monitoring/loki.jsonnet",

   // Pulsar manager is a UI for Pulsar.  Uses a LOT of memory
   "pulsar-manager": import "pulsar/pulsar-manager.jsonnet",

   // Chunker overrides
   "chunker-recursive": import "core/chunker-recursive.jsonnet",
   "chunker-token": import "core/chunker-token.jsonnet",

   // The prompt manager
   "prompt-overrides": import "core/prompt-overrides.jsonnet",

   // UI customisation
   "customize-ui": import "ui/customize-ui.jsonnet",

   // Extra MCP services
   "ddg-mcp-server": import "mcp/ddg-mcp-server.jsonnet",

   // Optional MCP server
   "mcp-server": import "core/mcp-server.jsonnet",

   // RBAC IAM: switches control to enterprise image with RBAC processor
   "rbac-iam": import "enterprise/rbac-iam.jsonnet",

   // Attestation: adds attestation processor to RAG, switches to enterprise image
   "attestation": import "enterprise/attestation.jsonnet",

   // Decision scoring: adds decision scoring processor to RAG group
   "decision-scoring-laya": import "decision-scoring/laya.jsonnet",

   // Field extraction: adds field extraction processor to RAG group
   "field-extraction-span": import "field-extraction/span.jsonnet",

   // Cloze: deploys cloze processor in its own container (trustgraph-torch)
   "cloze-hf": import "cloze/hf.jsonnet",

   // Action services: standalone action workers for the execution engine
   "action-demo-erp": import "action/demo-erp.jsonnet",
   "action-joke": import "action/joke.jsonnet",
   "action-redact": import "action/redact.jsonnet",
   "action-web": import "action/web.jsonnet",
   "action-iceberg-query": import "action/iceberg-query.jsonnet",

   // Does nothing.  But, can be a hack to overwrite parameters
   "null": {},

   // Merges incoming parameters into the top-level 'parameters' object.
   "override": {
       with_params:: function(pars)
           { parameters +:: pars },
   },

   // Memory profiles
   "memory-profile-low": import "profiles/memory-profile-low.jsonnet",

   // Model hosting

   "hosting-intel-battlemage-vllm":
       import "model-hosting/intel-battlemage-vllm.jsonnet",

   "hosting-cpu-tgi":
       import "model-hosting/cpu-tgi.jsonnet",

   "hosting-intel-xpu-tgi":
       import "model-hosting/intel-xpu-tgi.jsonnet",

   "hosting-intel-gaudi-tgi":
       import "model-hosting/intel-gaudi-tgi.jsonnet",

   "hosting-intel-xpu-vllm":
       import "model-hosting/intel-xpu-vllm.jsonnet",

   "hosting-intel-gaudi-vllm":
       import "model-hosting/intel-gaudi-vllm.jsonnet",

   "hosting-nvidia-gpu-vllm":
       import "model-hosting/nvidia-gpu-vllm.jsonnet",

}
// Local components: dynamically generated by the packager from .jsonnet
// files in the local directory. Returns {} when local components are
// disabled (config service) so this merge is a safe no-op.
+ import "local.jsonnet"
