from fastapi import FastAPI
import os
from dotenv import load_dotenv

load_dotenv()

app = FastAPI(title="Clinical Intelligence API")


@app.get("/")
def read_root():
    return {
        "status": "Online",
        "message": "Clinical RAG Environment Active",
        "api_version": "2026.1.0",
    }


@app.get("/health")
def health_check():
    # Verify environment variables are loading
    token_exists = "HUGGINGFACEHUB_API_TOKEN" in os.environ
    return {"hf_token_configured": token_exists}
