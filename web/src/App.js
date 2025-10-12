import React from 'react';
import TopBooks from './pages/TopBooks';
import UserProfile from './pages/UserProfile';
import './index.css';

export default function App(){
  const [page,setPage] = React.useState('top');
  const [selectedUser,setSelectedUser] = React.useState(null);

  return (
    <div className="app">
      <div className="header">
        <div className="title">Books Explorer</div>
        <div className="nav">
          <button onClick={()=>setPage('top')}>Top libros</button>
          <button onClick={()=>setPage('profile')}>Perfil usuario</button>
        </div>
      </div>

      <div className="container">
        {page==='top' && <TopBooks onOpenUser={id=>{ setSelectedUser(id); setPage('profile'); }} />}
        {page==='profile' && <UserProfile userId={selectedUser} />}
      </div>
    </div>
  );
}