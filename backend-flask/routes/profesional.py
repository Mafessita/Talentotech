from flask import Blueprint, jsonify
from flask_jwt_extended import jwt_required
from models import Cita
from db import db

profesional_ = Blueprint("profesional", __name__)

# En tu archivo profesional_routes.py o similar

@profesional_.route("/citas/<int:id_cita>/completar", methods=["PUT"])
def completar_cita(id_cita):
    cita = Cita.query.get(id_cita)
    if not cita:
        return jsonify({"error": "Cita no encontrada"}), 404

    cita.estado = "completado"
    db.session.commit()
    return jsonify({"message": "Cita completada correctamente"}), 200

@profesional_.route('/logout', methods=['POST'])
def logout_profesional():
    response = jsonify({"mensaje": "Sesión cerrada correctamente"})
    unset_jwt_cookies(response)
    return response, 200
