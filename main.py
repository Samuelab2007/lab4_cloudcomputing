from fastapi import FastAPI

app = FastAPI()

@app.get("/")
async def root():
    return {"message": "Hello World!"}

@app.post("/sum")
async def sum(a:int, b:int):
    return {"result": sum_service(a, b)}


def sum_service(a:int, b:int):
    return a+b