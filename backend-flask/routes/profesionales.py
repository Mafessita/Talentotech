from flask import Blueprint, request, jsonify, make_response
from models import Profesional, Cita
from db import db
from werkzeug.security import generate_password_hash
from flask_jwt_extended import (
    create_access_token, set_access_cookies, unset_jwt_cookies,
    jwt_required, get_jwt_identity
)
from flask_cors import cross_origin, CORS
import logging

logging.basicConfig(level=logging.DEBUG)

profesional_bp = Blueprint('profesional_bp', __name__)
CORS(profesional_bp, origins="http://localhost:5173")


# ------------------ CRUD PROFESIONALES ------------------ #

@profesional_bp.route('/profesionales', methods=['GET'])
def listar_profesionales():
    return jsonify([s.to_dict() for s in Profesional.query.all()])


@profesional_bp.route('/profesionales', methods=['POST'])
def create_profesional():
    data = request.json
    nuevo = Profesional(
        nombre=data['nombre'],
        apellido=data['apellido'],
        correo=data['correo'],
        cedula=data['cedula'],
        telefono=data['telefono'],
        especialidad=data['especialidad'],
        contraseña=generate_password_hash(data['contraseña']),
        estado=data['estado'],
        sede_id=data['sede_id']
    )
    db.session.add(nuevo)
    db.session.commit()
    return jsonify({"message": "Profesional creado correctamente", "id": nuevo.id}), 201


@profesional_bp.route('/profesionales/<int:id>', methods=['PUT'])
def actualizar_profesional(id):
    data = request.json
    profesional = Profesional.query.get_or_404(id)

    profesional.nombre = data.get('nombre', profesional.nombre)
    profesional.apellido = data.get('apellido', profesional.apellido)
    profesional.correo = data.get('correo', profesional.correo)
    profesional.cedula = data.get('cedula', profesional.cedula)
    profesional.telefono = data.get('telefono', profesional.telefono)
    profesional.especialidad = data.get('especialidad', profesional.especialidad)
    if data.get("contraseña"):
        profesional.contraseña = generate_password_hash(data["contraseña"])
    profesional.estado = data.get('estado', profesional.estado)
    profesional.sede_id = data.get('sede_id', profesional.sede_id)

    db.session.commit()
    return jsonify({"message": "Profesional actualizado correctamente"})


@profesional_bp.route('/profesionales/<int:id>', methods=['DELETE'])
def eliminar_profesional(id):
    profesional = Profesional.query.get_or_404(id)
    db.session.delete(profesional)
    db.session.commit()
    return jsonify({"message": "Profesional eliminado correctamente"})


# ------------------ LOGIN PROFESIONAL ------------------ #

@profesional_bp.route("/login/profesional", methods=["POST"])
@cross_origin(supports_credentials=True, origins="http://localhost:5173")
def login_profesional():
    try:
        if not request.is_json:
            return jsonify({"error": "Content-Type debe ser application/json"}), 400

        data = request.get_json()
        email = data.get("email")
        contrasena = data.get("contrasena")

        if not email or not contrasena:
            return jsonify({"error": "Email y contraseña requeridos"}), 400

        profesional = Profesional.query.filter_by(correo=email).first()

        if not profesional or not profesional.verificar_contrasena(contrasena):
            return jsonify({"error": "Credenciales incorrectas"}), 401

        if profesional.estado != 1:
            return jsonify({"error": "Profesional inactivo"}), 403

        access_token = create_access_token(identity=profesional.id)

        response = make_response(jsonify({
            "mensaje": "Inicio de sesión exitoso",
            "profesional": {
                "id": profesional.id,
                "nombre": profesional.nombre,
                "apellido": profesional.apellido,
                "correo": profesional.correo,
                "cedula": profesional.cedula
            }
        }))
        set_access_cookies(response, access_token)
        return response, 200

    except Exception:
        logging.error("Error en login_profesional", exc_info=True)
        return jsonify({"error": "Error interno del servidor"}), 500


@profesional_bp.route("/profesional/logout", methods=["POST"])
def logout_profesional():
    response = make_response(jsonify({"message": "Sesión cerrada correctamente"}))
    unset_jwt_cookies(response)
    return response, 200


# ------------------ CITAS PROFESIONAL ------------------ #

@profesional_bp.route("/citas/profesional", methods=["GET"])
@cross_origin(supports_credentials=True, origins="http://localhost:5173")
@jwt_required()
def get_citas_por_profesional():
    profesional_id = get_jwt_identity()
    profesional = Profesional.query.get(profesional_id)
    if not profesional:
        return jsonify({"error": "Profesional no encontrado"}), 404

    citas = [cita.to_dict() for cita in profesional.citas if cita.estado == "pendiente"]
    return jsonify(citas), 200


@profesional_bp.route("/profesional/citas/<int:cita_id>/completar", methods=["PUT"])
@cross_origin(supports_credentials=True, origins="http://localhost:5173")
@jwt_required()
def completar_cita(cita_id):
    profesional_id = get_jwt_identity()
    cita = Cita.query.filter_by(id=cita_id, profesionales_id=profesional_id).first()
    if not cita:
        return jsonify({"error": "Cita no encontrada o no te corresponde"}), 404

    cita.estado = "completado"
    db.session.commit()
    return jsonify({"message": "Cita completada correctamente"}), 200
