from flask import Blueprint, jsonify
from flask_jwt_extended import jwt_required, get_jwt_identity
from models import Cita

citas_profesional_bp = Blueprint('citas_profesional', __name__)

@citas_profesional_bp.route('/citas', methods=['GET'])
@jwt_required()
def obtener_citas_profesional():
    identidad = get_jwt_identity()
    profesional_id = identidad.get('id')
    citas = Cita.query.filter_by(profesionales_id=profesional_id).all()
    return jsonify([cita.to_dict() for cita in citas]), 200
