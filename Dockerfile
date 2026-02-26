# ============================================
# ÉTAPE 1 : Image de base
# On part d'une image officielle Python légère
# "slim" = version minimale sans outils inutiles
# ============================================
FROM python:3.11-slim

# ============================================
# ÉTAPE 2 : Dossier de travail dans le container
# Toutes les commandes suivantes s'exécutent ici
# ============================================
WORKDIR /app

# ============================================
# ÉTAPE 3 : Copier UNIQUEMENT les dépendances
# On copie requirements.txt EN PREMIER → cache Docker
# Si le code change mais pas les deps → pip install
# sera mis en cache = build 10x plus rapide
# ============================================
COPY requirements.txt .

# ============================================
# ÉTAPE 4 : Installer les librairies Data Science
# RUN = commande exécutée pendant le BUILD
# ============================================
RUN pip install --no-cache-dir -r requirements.txt

# ============================================
# ÉTAPE 5 : Copier le reste du projet
# (notebooks, scripts, etc.)
# ============================================
COPY . .

# ============================================
# ÉTAPE 6 : Exposer le port Jupyter
# EXPOSE = documentation, dit "ce container écoute sur 8888"
# Le vrai mapping se fait avec -p dans docker run
# ============================================
EXPOSE 8888

# ============================================
# ÉTAPE 7 : Commande au démarrage du container
# Lance Jupyter sur 0.0.0.0 pour être accessible
# depuis l'extérieur du container
# --no-browser = pas besoin d'ouvrir un browser
# --allow-root = permission dans le container
# ============================================
CMD ["jupyter", "notebook", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root", "--NotebookApp.token=''"]
