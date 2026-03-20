from fastapi import APIRouter, File, UploadFile, HTTPException
from PIL import Image
import io
import torch
import numpy as np
from utils.dental_model import DentalModel
import cv2

router = APIRouter()
model = DentalModel()
model.load_model()

@router.post("/analyze")
async def analyze_teeth(file: UploadFile = File(...)):
    try:
        # Read image
        contents = await file.read()
        image = Image.open(io.BytesIO(contents))
        
        # Preprocess
        processed_image = model.preprocess_image(image)
        
        # Run inference
        with torch.no_grad():
            predictions = model.predict(processed_image)
        
        # Format response
        caries_score = float(predictions[0])
        plaque_score = float(predictions[1])
        gum_score = float(predictions[2])
        overall_score = 100 - ((caries_score + plaque_score + gum_score) * 100 / 3)
        
        risk_level = "Low" if overall_score > 80 else "Medium" if overall_score > 60 else "High"
        
        recommendations = {
            "brushing": "2 minutes, 2x daily" if plaque_score > 0.3 else "Continue good habits",
            "flossing": "Daily" if plaque_score > 0.4 or gum_score > 0.3 else "As needed",
            "dentist": "Schedule visit" if caries_score > 0.5 or gum_score > 0.6 else "Routine checkup",
            "tips": model.generate_tips(caries_score, plaque_score, gum_score)
        }
        
        return {
            "caries_score": caries_score,
            "plaque_score": plaque_score,
            "gum_score": gum_score,
            "overall_score": overall_score,
            "risk_level": risk_level,
            "recommendations": recommendations,
            "detections": [
                {"label": "Caries", "confidence": caries_score, "bbox": [0.2, 0.3, 0.6, 0.7]} if caries_score > 0.5 else None,
                {"label": "Plaque", "confidence": plaque_score, "bbox": [0.1, 0.1, 0.4, 0.4]} if plaque_score > 0.5 else None,
                {"label": "Gum Inflammation", "confidence": gum_score, "bbox": [0.6, 0.1, 0.9, 0.5]} if gum_score > 0.5 else None
            ]
        }
        
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))