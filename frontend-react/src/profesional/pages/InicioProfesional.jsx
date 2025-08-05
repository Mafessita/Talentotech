import { useEffect, useState } from 'react';

export default function InicioProfesional() {
  const [citas, setCitas] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const profesional = JSON.parse(localStorage.getItem('profesional'));

  useEffect(() => {
    if (!profesional) {
      window.location.href = '/profesional/login';
      return;
    }

    const fetchCitas = async () => {
      try {
        const res = await fetch('http://localhost:5000/profesionales/citas/profesional', {
          method: 'GET',
          credentials: 'include'
        });

        if (!res.ok) throw new Error('Error al obtener citas');

        const data = await res.json();
        const citasPendientes = data.filter(c => c.estado === 'pendiente');
        setCitas(citasPendientes);
      } catch (err) {
        console.error(err);
        setError('Error al cargar las citas');
      } finally {
        setLoading(false);
      }
    };

    fetchCitas();
  }, [profesional]);

  const handleLogout = async () => {
    try {
      await fetch('http://localhost:5000/profesional/logout', {
        method: 'POST',
        credentials: 'include',
      });
    } catch (err) {
      console.warn('Error cerrando sesión:', err);
    } finally {
      localStorage.removeItem('profesional');
      window.location.href = '/profesional/login';
    }
  };

  const completarCita = async (idCita) => {
    try {
      const res = await fetch(`http://localhost:5000/profesionales/profesional/citas/${idCita}/completar`, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        credentials: 'include',
      });

      if (!res.ok) throw new Error('Error al completar cita');
      setCitas(prev => prev.filter(c => c.id !== idCita));
    } catch (error) {
      console.error(error);
      setError('No se pudo completar la cita.');
    }
  };

  return (
    <div className="min-h-screen bg-gradient-to-tr from-blue-50 via-white to-blue-100">
      {/* Navbar */}
      <nav className="bg-white border-b shadow-md p-5 flex justify-between items-center sticky top-0 z-50">
        <h1 className="text-2xl font-bold text-blue-800">👨‍⚕️ Portal Profesional</h1>
        <div className="flex items-center gap-4">
          <span className="text-gray-700 font-medium">
            {profesional?.nombre} {profesional?.apellido}
          </span>
          <button
            onClick={handleLogout}
            className="bg-red-500 hover:bg-red-600 text-white px-4 py-1.5 rounded-md transition"
            title="Cerrar sesión"
          >
            🔒 Cerrar sesión
          </button>
        </div>
      </nav>

      {/* Contenido */}
      <div className="p-6 max-w-6xl mx-auto">
        <h2 className="text-3xl font-semibold text-gray-800 mb-6">📋 Citas Pendientes</h2>

        {loading ? (
          <p className="text-gray-600">Cargando citas...</p>
        ) : error ? (
          <p className="text-red-500">{error}</p>
        ) : citas.length === 0 ? (
          <p className="text-gray-500">No tienes citas pendientes.</p>
        ) : (
          <div className="bg-white rounded-lg shadow-lg overflow-x-auto border border-gray-200">
            <table className="min-w-full divide-y divide-gray-200">
              <thead className="bg-blue-100 text-gray-800 text-sm uppercase">
                <tr>
                  <th className="px-4 py-3 text-left">Cliente</th>
                  <th className="px-4 py-3 text-left">Servicio</th>
                  <th className="px-4 py-3 text-left">Fecha</th>
                  <th className="px-4 py-3 text-left">Hora Inicio</th>
                  <th className="px-4 py-3 text-left">Hora Fin</th>
                  <th className="px-4 py-3 text-left">Sede</th>
                  <th className="px-4 py-3 text-center">Acción</th>
                </tr>
              </thead>
              <tbody className="bg-white divide-y divide-gray-100 text-sm">
                {citas.map((cita) => (
                  <tr key={cita.id} className="hover:bg-blue-50">
                    <td className="px-4 py-2">{cita.cliente}</td>
                    <td className="px-4 py-2">{cita.servicio}</td>
                    <td className="px-4 py-2">{cita.fecha}</td>
                    <td className="px-4 py-2">{cita.hora_inicio}</td>
                    <td className="px-4 py-2">{cita.hora_fin}</td>
                    <td className="px-4 py-2">{cita.sede}</td>
                    <td className="px-4 py-2 text-center">
                      <button
                        onClick={() => completarCita(cita.id)}
                        className="bg-green-500 hover:bg-green-600 text-white px-4 py-1.5 rounded-md transition"
                        title="Marcar como completada"
                      >
                        ✅ Completar
                      </button>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        )}
      </div>
    </div>
  );
}
