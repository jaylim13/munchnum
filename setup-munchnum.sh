#!/bin/bash

# Munchnum Project Setup Script
# Run this from your projects directory (e.g., ~/projects/)

set -e  # Exit on any error

echo "🚀 Setting up Munchnum project..."


# Initialize git
echo "📦 Initializing git repository..."
git init

# Create backend structure
echo "🐍 Creating backend structure..."
mkdir -p backend/app/{models,schemas,crud,routers,services,utils,ml}
mkdir -p backend/alembic/versions
mkdir -p backend/tests

# Create backend files
touch backend/app/__init__.py
touch backend/app/main.py
touch backend/app/database.py
touch backend/app/config.py
touch backend/app/dependencies.py

touch backend/app/models/__init__.py
touch backend/app/schemas/__init__.py
touch backend/app/crud/__init__.py
touch backend/app/routers/__init__.py
touch backend/app/services/__init__.py
touch backend/app/utils/__init__.py
touch backend/app/ml/__init__.py

touch backend/tests/__init__.py
touch backend/tests/conftest.py

# Create requirements.txt
cat > backend/requirements.txt << 'EOF'
fastapi==0.109.0
uvicorn[standard]==0.27.0
sqlalchemy==2.0.25
psycopg2-binary==2.9.9
pydantic==2.5.3
pydantic-settings==2.1.0
python-dotenv==1.0.0
alembic==1.13.1
python-jose[cryptography]==3.3.0
passlib[bcrypt]==1.7.4
python-multipart==0.0.6
redis==5.0.1
httpx==0.26.0
EOF

# Create backend .env.example
cat > backend/.env.example << 'EOF'
DATABASE_URL=postgresql://postgres:postgres@localhost:5432/munchnum
REDIS_URL=redis://localhost:6379
SECRET_KEY=your-secret-key-change-this-in-production
SPOONACULAR_API_KEY=your-spoonacular-api-key
SUPABASE_URL=your-supabase-url
SUPABASE_KEY=your-supabase-anon-key
EOF

# Create backend .gitignore
cat > backend/.gitignore << 'EOF'
__pycache__/
*.py[cod]
*$py.class
*.so
.Python
venv/
env/
ENV/
.env
*.egg-info/
dist/
build/
*.db
*.sqlite3
.pytest_cache/
EOF

# Create frontend with Vite
echo "⚛️  Creating frontend with Vite..."
npm create vite@latest frontend -- --template react-ts

# Navigate to frontend and install dependencies
cd frontend
echo "📦 Installing frontend dependencies..."
npm install

# Install additional frontend dependencies
echo "📦 Installing additional packages..."
npm install react-router-dom axios @tanstack/react-query zustand lucide-react date-fns

# Install dev dependencies
npm install -D tailwindcss postcss autoprefixer
npx tailwindcss init -p

# Create frontend directory structure
mkdir -p src/{components/ui,components/inventory,pages,services,types,store,hooks,utils}
mkdir -p public/images

# Create .env.example for frontend
cat > .env.example << 'EOF'
VITE_API_URL=http://localhost:8000/api
VITE_SUPABASE_URL=your-supabase-url
VITE_SUPABASE_ANON_KEY=your-supabase-anon-key
EOF

# Update tailwind.config.js
cat > tailwind.config.js << 'EOF'
/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {},
  },
  plugins: [],
}
EOF

# Update src/index.css
cat > src/index.css << 'EOF'
@tailwind base;
@tailwind components;
@tailwind utilities;
EOF

# Go back to root
cd ..

# Create docker-compose.yml
echo "🐳 Creating docker-compose.yml..."
cat > docker-compose.yml << 'EOF'
version: '3.8'

services:
  postgres:
    image: postgres:15
    environment:
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: postgres
      POSTGRES_DB: munchnum
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data

  redis:
    image: redis:7-alpine
    ports:
      - "6379:6379"
    volumes:
      - redis_data:/data

volumes:
  postgres_data:
  redis_data:
EOF

# Create root .gitignore
cat > .gitignore << 'EOF'
# Environment variables
.env
.env.local
.env.*.local

# Python
__pycache__/
*.py[cod]
*$py.class
venv/
env/

# Node
node_modules/
dist/
.DS_Store

# IDE
.vscode/
.idea/
*.swp

# Logs
*.log

# OS
.DS_Store
Thumbs.db
EOF

# Create docs directory
mkdir -p docs
mkdir -p scripts

# Create README
cat > README.md << 'EOF'
# Munchnum

The all-in-one inventory, nutrition, and recipe optimizer app for home cooks.

## Features

- 📦 **Inventory Management**: Track all your kitchen ingredients
- 🔍 **Recipe Search**: Find recipes based on what you have
- 📊 **History & Favorites**: Track what you've cooked and loved
- 🥗 **Nutrition Tracking**: Monitor your nutritional intake

## Tech Stack

### Frontend
- React + TypeScript + Vite
- Tailwind CSS
- React Query + Zustand
- React Router

### Backend
- FastAPI (Python)
- PostgreSQL + SQLAlchemy
- Redis (caching)
- Qdrant (vector search)

## Getting Started

### Prerequisites
- Python 3.10+
- Node.js 18+
- Docker & Docker Compose

### Setup

1. **Clone and setup databases**
   ```bash
   docker-compose up -d
   ```

2. **Backend setup**
   ```bash
   cd backend
   python -m venv venv
   source venv/bin/activate  # Windows: venv\Scripts\activate
   pip install -r requirements.txt
   cp .env.example .env
   # Edit .env with your credentials
   uvicorn app.main:app --reload
   ```

3. **Frontend setup**
   ```bash
   cd frontend
   npm install
   cp .env.example .env
   # Edit .env with your API URL
   npm run dev
   ```

4. **Access the app**
   - Frontend: http://localhost:5173
   - Backend API: http://localhost:8000/docs

## Development

- Backend runs on port 8000
- Frontend runs on port 5173
- PostgreSQL on port 5432
- Redis on port 6379

## License

MIT
EOF

echo ""
echo "✅ Project setup complete!"
echo ""
echo "📋 Next steps:"
echo ""
echo "1. Start databases:"
echo "   docker-compose up -d"
echo ""
echo "2. Set up backend:"
echo "   cd backend"
echo "   python -m venv venv"
echo "   source venv/bin/activate  # Windows: venv\\Scripts\\activate"
echo "   pip install -r requirements.txt"
echo "   cp .env.example .env"
echo ""
echo "3. Set up frontend:"
echo "   cd frontend"
echo "   cp .env.example .env"
echo ""
echo "4. Open in VS Code:"
echo "   code ."
echo ""
echo "🎉 Happy coding!"