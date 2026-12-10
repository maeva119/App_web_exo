# 1. Image de base demandée
FROM python:3.10-bookworm

# 2. Dossier de travail dans le conteneur
WORKDIR /app

# 3. Copie de la liste des dépendances
COPY requirements.txt .

# 4. Installation de Flask
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copie du code source
COPY app.py .

# 6. Documentation du port
EXPOSE 5000

COPY templates ./templates

# 7. Commande de démarrage
CMD ["python", "app.py"]
