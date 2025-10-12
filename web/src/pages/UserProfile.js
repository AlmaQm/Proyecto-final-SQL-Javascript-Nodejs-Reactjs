import React from 'react';
const API = process.env.REACT_APP_API_URL || 'http://localhost:4000/api';

export default function UserProfile({ userId:initial }){
  const [id, setId] = React.useState(initial || '');
  const [data, setData] = React.useState(null);
  const [loading, setLoading] = React.useState(false);

  async function loadProfile(uid){
    if(!uid) return;
    setLoading(true);
    try{
      const res = await fetch(`${API}/users/${encodeURIComponent(uid)}`);
      if(!res.ok) throw new Error('Usuario no encontrado');
      const js = await res.json();
      setData(js);
    }catch(e){ setData(null); console.error(e) }
    setLoading(false);
  }

  React.useEffect(()=> { if(initial) loadProfile(initial); }, [initial]);

  return (
    <div>
      <div style={{marginBottom:12}}>
        <input style={{padding:8,borderRadius:8}} value={id} onChange={e=>setId(e.target.value)} placeholder="Introduce user_id"/>
        <button className="btn" style={{marginLeft:8}} onClick={()=>loadProfile(id)}>Ver perfil</button>
      </div>

      {loading && <div className="spinner">Cargando...</div>}

      {data && (
        <div className="profile">
          <h2>{data.user.user_id}</h2>
          <p className="small">{data.user.location} • Edad: {data.user.age ?? '—'}</p>
          <p>Valoraciones: <strong>{data.stats?.ratings_count ?? 0}</strong> • Media: <strong>{data.stats?.avg_user_rating ? Number(data.stats.avg_user_rating).toFixed(2) : '—' }</strong></p>
          <h4>Últimas valoraciones</h4>
          <ul>
            {data.recent.map(r=>(
              <li key={r.isbn}>{r.title} — {r.book_rating}</li>
            ))}
          </ul>
        </div>
      )}
    </div>
  );
}
