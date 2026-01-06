# 📝 Step : Documentation (README.md)
Create a file named README.md inside the folder. This ensures you know exactly how to recreate this setup in the future.

Markdown

# scMalaria App (Version 0.27.1 Stable)

A cross-platform GUI application for Single-Cell Malaria Analysis using Flet and Scanpy.

## 🚀 Quick Start

### 1. Environment Setup
The application requires a Python environment with **Flet v0.27.1**.  (https://pypi.org/project/flet/0.27.1/)

```bash
# 0. Create a project folder (here we used SCMALARIA_APP_V27)
mkdir SCMALARIA_APP_V27

# 1. Create a virtual environment within project folder (remember check python version because based on python version pof previosu either system or conda some flet app will not install )
python3 -m venv .venv

# 2. Activate it (Mac/Linux)
source .venv/bin/activate

# 3. Install dependencies
pip install -r requirements.txt
2. Running the App
Once the environment is active:

Bash

# Run locally (Desktop window)
flet run main.py

# Run as Web App (in Browser)
flet run main.py --web
⚠️ Notes on Versioning
This application is strictly pinned to Flet 0.27.1. Do not upgrade flet to 0.80+ or 1.0+ as those versions contain breaking changes to:

ft.Icons / ft.Colors enums.

FilePicker handling.

Tab content structures.

📦 Features
Upload: Load .h5ad files locally or via Google Drive.

Explore: Generate UMAPs for Metadata and Gene Expression.

Functional: Perform pathway analysis (if data is pre-computed).

Export: High-resolution image export (PNG/PDF/SVG).


---

## 🚀 Step 6: Initialize GitHub Repository

Now you can push this clean folder to GitHub.

```bash
# 1. Initialize Git
git init

# 2. Add files
git add .

# 3. Commit
git commit -m "Initial commit - Stable scMalaria App V1 (Flet 0.27.1)"

# 4. Link to GitHub (Replace URL with your actual repo)
git remote add origin https://github.com/MJBioInfo/scMalaria_App_Fly.git

# 5. Push
git push -u origin main



#..... Github Action : CI test .....#

Step 3: Set up CI/CD (The Missing Part)
Now we will add the "GitHub Action" that tests your code automatically every time you push, without downloading the massive data file.

Create the directory structure: In your terminal (inside scMalaria_App_v27), run:

Bash

mkdir -p .github/workflows
Create the Workflow file: Create a new file named .github/workflows/ci_test.yml (you can use touch or just open VSCode).

Paste this configuration into ci_test.yml:

YAML

name: CI Test Pipeline

on:
  push:
    branches: [ "main" ]
  pull_request:
    branches: [ "main" ]

jobs:
  build-and-test:
    runs-on: ubuntu-latest

    steps:
    # 1. Check out your code
    - name: Checkout code
      uses: actions/checkout@v4

    # 2. Install Python 3.10 (Standard for Flet)
    - name: Set up Python 3.10
      uses: actions/setup-python@v5
      with:
        python-version: "3.10"

    # 3. Install your specific dependencies
    - name: Install Dependencies
      run: |
        python -m pip install --upgrade pip
        pip install -r requirements.txt
        pip install flake8

    # 4. Check for Syntax Errors (Linting)
    - name: Lint with flake8
      run: |
        # Stop if there are major syntax errors
        flake8 . --count --select=E9,F63,F7,F82 --show-source --statistics

    # 5. Smoke Test (Verify Imports)
    # This checks if main.py can load without crashing, 
    # BUT it does not run the 'main()' function, so it won't download the 2.5GB file.
    - name: Verify Imports
      run: |
        python -c "import main; print('Successfully imported main module')"
Step 4: Push the CI/CD Pipeline
Now you need to send this new file to GitHub.

Bash

# 1. Add the new folder and file
git add .github

# 2. Commit the change
git commit -m "Add CI/CD pipeline configuration"

# 3. Push to GitHub
git push



# -- Deploy to Fly .... #

1. Prerequisites (What you need before starting)
Your Project Folder: scMalaria_App_v27 (or whatever version you are on).

3 Essential Files: You must have exactly these three files inside that folder:

main.py (Your app code)

requirements.txt (List of libraries)

Dockerfile (Instructions for the server)

#---------------------------------------------------#

2. File Setup (Copy & Paste these specific contents)
Ensure these files have exactly this content to avoid version conflicts or crashes.

File A: requirements.txt
Create/Edit this file in your folder.


flet==0.27.1
scanpy>=1.11.0
gdown>=5.2.0
pandas>=2.2.0
numpy>=1.26.0
matplotlib>=3.8.0
scipy>=1.11.0
leidenalg
anndata>=0.10.0


File B: Dockerfile
Create/Edit this file (no extension, just Dockerfile).


FROM python:3.11-slim

# Install system dependencies for Scanpy
RUN apt-get update && apt-get install -y \
    build-essential \
    libhdf5-dev \
    gcc \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 8080

# CRITICAL: Use python directly
CMD ["python", "main.py"]



File C: main.py


#----------------------------------------------------#

fly auth login  # asks for login on website


fly launch  # it asks for some server settings go for editing 