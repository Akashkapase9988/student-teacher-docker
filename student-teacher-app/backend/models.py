# SQLAlchemy models (same as in app.py)
from sqlalchemy import create_engine, Column, Integer, String, ForeignKey, DateTime, Text, Date
from sqlalchemy.ext.declarative import declarative_base
from sqlalchemy.orm import relationship
from datetime import datetime
import os

Base = declarative_base()

DATABASE_URL = os.getenv("DATABASE_URL", "postgresql://admin:admin123@localhost:5432/school_management")
engine = create_engine(DATABASE_URL)

# Define all models here (same as in app.py)