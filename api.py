from fastapi import FastAPI
import psutil

# just new commit to check the Gitops,Helm,IaC flow
app = FastAPI(title="health check api")

@app.get("/")
def health():
    return {"name": "health check api using fastapi"}

@app.get("/health")
def health():
    return {"health": "api is healthy"}

@app.get("/metrics")
def metrics():
    cpu = psutil.cpu_percent(interval=1)
    memory = psutil.virtual_memory().percent
    disk = psutil.disk_usage("/").percent

    return { "cpu_usage" : cpu, "memory_usage" : memory, "disk_usage" : disk }


