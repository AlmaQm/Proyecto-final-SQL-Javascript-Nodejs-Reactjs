API Node.js (Express)
- Rutas:
  GET /api/books?page=&limit=&author=&title=
  GET /api/books/top?limit=
  GET /api/books/:isbn
  GET /api/users/:id

- Configuración:
  Copia .env.example a .env y ajusta DATABASE_URL.
  npm install
  npm run dev
