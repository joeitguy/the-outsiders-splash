# backend/config.py

import os

class Config:
    DEBUG = os.getenv("DEBUG", "False") == "True"
    DATABASE_URL = os.getenv("DATABASE_URL", "postgresql://localhost:5432/mydb")
    SECRET_KEY = os.getenv("SECRET_KEY", "default-secret")

# Usage in app.py
from config import Config
app.config.from_object(Config)
