# 🐳 Projet Data Science avec Docker

## Structure du projet
```
mon-projet-ds/
├── Dockerfile              ← Recette pour construire l'image
├── requirements.txt        ← Dépendances Python (versions fixées)
├── docker-compose.yml      ← Architecture complète
├── notebooks/
│   └── analyse_iris.ipynb  ← Notebook d'analyse + ML
├── data/                   ← Mets tes CSV ici (monté en volume)
└── models/                 ← Modèles entraînés sauvegardés ici
```

## Comment lancer

### Option 1 — Docker Compose (recommandé)
```bash
# Lancer tout
docker-compose up

# Ouvrir dans le navigateur
http://localhost:8888
```

### Option 2 — Docker seul
```bash
# Build de l'image
docker build -t ds-jupyter .

# Lancer le container avec volumes
docker run -p 8888:8888 \
  -v $(pwd)/notebooks:/app/notebooks \
  -v $(pwd)/data:/app/data \
  -v $(pwd)/models:/app/models \
  ds-jupyter
```

## Ce que font les volumes
- `./notebooks` → tes notebooks sont sauvegardés sur ta machine
- `./data` → tes CSV sont accessibles dans le container  
- `./models` → les modèles .pkl générés restent sur ta machine
