import { useEffect, useState } from "react";

export default function useAutorizarProfesional() {
  const [profesional, setProfesional] = useState({});
  const [isLoading, setIsLoading] = useState(true);
  const [isAuthorized, setIsAuthorized] = useState(false);

  useEffect(() => {
    fetch("http://localhost:5000/profesional/perfil", {
      method: "GET",
      credentials: "include",
    })
      .then(res => {
        if (!res.ok) throw new Error("No autorizado");
        setIsAuthorized(true);
        return res.json();
      })
      .then(data => setProfesional(data))
      .catch(err => {
        console.error("Error al obtener el perfil:", err);
        setIsAuthorized(false);
      })
      .finally(() => setIsLoading(false));
  }, []);

  return { profesional, isLoading, isAuthorized };
}
