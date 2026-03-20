import torch
import torch.nn as nn
import torchvision.transforms as transforms
from torchvision.models import resnet18
import numpy as np

class DentalModel(nn.Module):
    def __init__(self):
        super(DentalModel, self).__init__()
        self.model = resnet18(pretrained=True)
        self.model.fc = nn.Linear(self.model.fc.in_features, 3)  # 3 classes: caries, plaque, gum
    
    def load_model(self):
        # Load pre-trained weights (in production)
        self.model.load_state_dict(torch.load('models/dental_model.pth'))
        self.model.eval()
    
    def preprocess_image(self, image):
        transform = transforms.Compose([
            transforms.Resize((224, 224)),
            transforms.ToTensor(),
            transforms.Normalize(mean=[0.485, 0.456, 0.406], std=[0.229, 0.224, 0.225])
        ])
        return transform(image).unsqueeze(0)
    
    def predict(self, image_tensor):
        with torch.no_grad():
            output = self.model(image_tensor)
            probabilities = torch.softmax(output, dim=1)
        return probabilities[0].numpy()
    
    def generate_tips(self, caries, plaque, gum):
        tips = []
        if caries > 0.5:
            tips.append("Use fluoride toothpaste and consider professional cleaning")
        if plaque > 0.4:
            tips.append("Improve brushing technique - use electric toothbrush")
        if gum > 0.3:
            tips.append("Floss daily and use antibacterial mouthwash")
        return tips if tips else ["Continue your excellent oral hygiene routine!"]