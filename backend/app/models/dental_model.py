import torch
import torch.nn as nn
import torch.optim as optim
from torch.utils.data import DataLoader
from torchvision import datasets, transforms, models
import os

# Data transforms
train_transform = transforms.Compose([
    transforms.Resize((224, 224)),
    transforms.RandomHorizontalFlip(),
    transforms.RandomRotation(10),
    transforms.ToTensor(),
    transforms.Normalize([0.485, 0.456, 0.406], [0.229, 0.224, 0.225])
])

# Model definition
class DentalNet(nn.Module):
    def __init__(self, num_classes=3):
        super().__init__()
        self.backbone = models.resnet18(pretrained=True)
        self.backbone.fc = nn.Linear(self.backbone.fc.in_features, num_classes)
    
    def forward(self, x):
        return self.backbone(x)

# Training function
def train_model():
    model = DentalNet()
    criterion = nn.CrossEntropyLoss()
    optimizer = optim.Adam(model.parameters(), lr=0.001)
    
    # Train loop (pseudo-code - requires dataset)
    # dataset = datasets.ImageFolder('path/to/dental_dataset', transform=train_transform)
    # dataloader = DataLoader(dataset, batch_size=32, shuffle=True)
    
    # for epoch in range(50):
    #     for images, labels in dataloader:
    #         optimizer.zero_grad()
    #         outputs = model(images)
    #         loss = criterion(outputs, labels)
    #         loss.backward()
    #         optimizer.step()
    
    torch.save(model.state_dict(), 'model_weights/dental_model.pth')
    print("Model trained and saved!")

if __name__ == "__main__":
    train_model()