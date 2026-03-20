from fastapi import FastAPI, File, UploadFile, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
import torch
import torch.nn as nn
from PIL import Image
import io
import cv2
import numpy as np
from routers import dental_analysis

app = FastAPI(title="DentalAI API", version="1.0.0")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(dental_analysis.router, prefix="/api/v1")

class HealthResponse(BaseModel):
    caries_score: float
    plaque_score: float
    gum_score: float
    overall_score: float
    risk_level: str
    recommendations: dict

@app.get("/")
async def root():
    return {"message": "DentalAI API is running!"}

@app.get("/health")
async def health_check():
    return {"status": "healthy"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)