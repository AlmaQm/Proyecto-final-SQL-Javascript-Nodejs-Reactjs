import { NavLink } from "react-router-dom";

export default function Navbar() {
  return (
    <nav className="navbar navbar-expand-lg navbar-dark bg-dark">
      <div className="container-fluid">
        <NavLink className="navbar-brand" to="/">LIBROS</NavLink>
        <div className="collapse navbar-collapse">
          <ul className="navbar-nav me-auto mb-2 mb-lg-0">
            <li className="nav-item"><NavLink className="nav-link" to="/peliculas">LIBROS</NavLink></li>
            <li className="nav-item"><NavLink className="nav-link" to="/peliculas/stats">AUTORES</NavLink></li>
            <li className="nav-item"><NavLink className="nav-link" to="/types">GRÁFICOS</NavLink></li>
          </ul>
        </div>
      </div>
    </nav>
  );
}
