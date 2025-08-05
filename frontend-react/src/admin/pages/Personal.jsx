import { useState } from 'react';
import Sidebar from '../components/Sidebar';
import Navbar from '../components/Navbar';

function Personal() {
  const [formulario, setFormulario] = useState({
    nombre: '',
    apellido: '',
    cedula: '',
    especialidad: '',
    contraseña: '',
    correo: '',
    telefono: '',
    estado: 1,
    sede_id: 1 // puedes cambiar este valor según tu lógica
  });

  const [mensaje, setMensaje] = useState('');

  const sidebarLinks = [
    { to: '/personal/listado', label: 'Listado' },
    { to: '/personal/crear', label: 'Crear' },
  ];

  const handleChange = (e) => {
    setFormulario({
      ...formulario,
      [e.target.name]: e.target.value,
    });
  };

  const handleSubmit = async (e) => {
    e.preventDefault();

    try {
      const res = await fetch('http://localhost:5000/profesionales', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(formulario),
      });

      const data = await res.json();

      if (res.ok) {
        setMensaje('Profesional registrado correctamente');
        setFormulario({
          nombre: '',
          apellido: '',
          cedula: '',
          especialidad: '',
          contraseña: '',
          correo: '',
          telefono: '',
          estado: 1,
          sede_id: 1
        });
      } else {
        setMensaje(data.error || 'Error al registrar');
      }
    } catch (err) {
      console.error(err);
      setMensaje('Error de red al registrar.');
    }
  };

  return (
    <div className="min-h-screen flex flex-col">
      <Navbar />

      <div className="flex-1 px-8 py-6">
        <div className="flex bg-white rounded-lg shadow-md overflow-hidden">
          <Sidebar links={sidebarLinks} />

          <div className="flex-1 p-8">
            <h2 className="text-xl font-bold text-blue-600 mb-4 text-center">
              Registrar Personal
            </h2>

            {mensaje && (
              <div className="mb-4 text-center text-sm text-green-600">
                {mensaje}
              </div>
            )}

            <form className="max-w-md mx-auto" onSubmit={handleSubmit}>
              <div className="mb-4">
                <label className="block mb-1">Nombre:</label>
                <input
                  type="text"
                  name="nombre"
                  value={formulario.nombre}
                  onChange={handleChange}
                  className="w-full border px-3 py-2 rounded"
                  required
                />
              </div>

              <div className="mb-4">
                <label className="block mb-1">Apellidos:</label>
                <input
                  type="text"
                  name="apellido"
                  value={formulario.apellido}
                  onChange={handleChange}
                  className="w-full border px-3 py-2 rounded"
                  required
                />
              </div>

              <div className="mb-4">
                <label className="block mb-1">Número de identificación:</label>
                <input
                  type="text"
                  name="cedula"
                  value={formulario.cedula}
                  onChange={handleChange}
                  className="w-full border px-3 py-2 rounded"
                  required
                />
              </div>

              <div className="mb-4">
                <label className="block mb-1">Correo:</label>
                <input
                  type="email"
                  name="correo"
                  value={formulario.correo}
                  onChange={handleChange}
                  className="w-full border px-3 py-2 rounded"
                  required
                />
              </div>

              <div className="mb-4">
                <label className="block mb-1">Teléfono:</label>
                <input
                  type="text"
                  name="telefono"
                  value={formulario.telefono}
                  onChange={handleChange}
                  className="w-full border px-3 py-2 rounded"
                  required
                />
              </div>

              <div className="mb-4">
                <label className="block mb-1">Especialidad:</label>
                <input
                  type="text"
                  name="especialidad"
                  value={formulario.especialidad}
                  onChange={handleChange}
                  className="w-full border px-3 py-2 rounded"
                  required
                />
              </div>

              <div className="mb-4">
                <label className="block mb-1">Contraseña:</label>
                <input
                  type="password"
                  name="contraseña"
                  value={formulario.contraseña}
                  onChange={handleChange}
                  className="w-full border px-3 py-2 rounded"
                  required
                />
              </div>

              <button
                type="submit"
                className="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 w-full"
              >
                Registrar Personal
              </button>
            </form>
          </div>
        </div>
      </div>
    </div>
  );
}

export default Personal;
