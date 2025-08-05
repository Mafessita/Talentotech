// useCitasProfesional.js
import { useEffect, useState } from 'react';

export default function useCitasProfesional() {
  const [citas, setCitas] = useState([]);

  const cargarCitas = () => {
    fetch('http://localhost:5000/profesional/citas', {
      method: 'GET',
      credentials: 'include',
    })
      .then(res => {
        if (!res.ok) {
          throw new Error('Failed to fetch appointments');
        }
        return res.json();
      })
      .then(data => setCitas(data))
      .catch(err => console.error('Error fetching appointments:', err));
  };

  useEffect(() => {
    cargarCitas();
  }, []);

  return { citas, cargarCitas };
}