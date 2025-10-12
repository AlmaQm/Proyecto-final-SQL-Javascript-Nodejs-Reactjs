import React from 'react';
import { Bar } from 'react-chartjs-2';
import { Chart as ChartJS, CategoryScale, LinearScale, BarElement, Tooltip, Legend } from 'chart.js';
ChartJS.register(CategoryScale, LinearScale, BarElement, Tooltip, Legend);

const API = process.env.REACT_APP_API_URL || 'http://api:4000/api';

export default function TopBooks({ onOpenUser }){
  const [limit,setLimit] = React.useState(10);
  const [top, setTop] = React.useState([]);
  const [page,setPage] = React.useState(1);
  const [list,setList] = React.useState([]);
  const [loading,setLoading] = React.useState(false);

  React.useEffect(()=> { fetchTop(); fetchList(); }, [limit, page]);

  async function fetchTop(){
    setLoading(true);
    try{
      const res = await fetch(`${API}/books/top?limit=${limit}`);
      const data = await res.json();
      setTop(data);
    }catch(e){ console.error(e) }
    setLoading(false);
  }

  async function fetchList(){
    try{
      const res = await fetch(`${API}/books?page=${page}&limit=8`);
      const data = await res.json();
      setList(data);
    }catch(e){ console.error(e) }
  }

  const labels = top.map(b=>b.title);
  const avg = top.map(b=>Number(b.avg_rating));
  const counts = top.map(b=>Number(b.num_ratings));

  const data = {
    labels,
    datasets:[
      { label: 'Media', data: avg, yAxisID:'y' },
      { label: 'Nº votos', data: counts, yAxisID:'y1' }
    ]
  };
  const options = { responsive:true, scales:{ y:{position:'left', beginAtZero:true}, y1:{position:'right', beginAtZero:true, grid:{display:false}} } };

  return (
    <div>
      <div className="controls">
        <label className="small">Mostrar top: 
          <input style={{marginLeft:8,width:70}} type="number" min={1} value={limit} onChange={e=>setLimit(Number(e.target.value||1))} />
        </label>
      </div>

      {loading ? <div className="spinner">Cargando...</div> : (
        <>
          <div style={{background:'#fff',padding:12,borderRadius:8,marginBottom:12}}>
            <Bar data={data} options={options} />
          </div>

          <h3>Explorar libros</h3>
          <div className="grid">
            {list.map(b=>(
              <div className="card" key={b.isbn}>
                { (b.image_m || b.image_s) ? <img src={b.image_m || b.image_s} alt={b.title}/> : <div style={{height:180,background:'#f0f0f0'}} /> }
                <div className="card-body">
                  <div className="card-title">{b.title}</div>
                  <div className="card-sub">{b.author}</div>
                </div>
              </div>
            ))}
          </div>

          <div className="pagination">
            <button className="btn" onClick={()=>setPage(p=>Math.max(1,p-1))}>Anterior</button>
            <div className="small">Página {page}</div>
            <button className="btn" onClick={()=>setPage(p=>p+1)}>Siguiente</button>
          </div>
        </>
      )}
    </div>
  );
}
