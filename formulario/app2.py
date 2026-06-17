import os
from flask import Flask, render_template, request, redirect
import mysql.connector

app = Flask(__name__)


def get_db_connection():
    return mysql.connector.connect(
        host=os.environ.get('DB_HOST', 'mysql_maestro'),
        user=os.environ.get('DB_USER', 'root'),
        password=os.environ.get('DB_PASSWORD', 'root'),
        database=os.environ.get('DB_NAME', 'informacion')
    )


@app.route("/")
def index():
    title = os.environ.get('APP_TITLE', 'Formulario de Currículum 2')
    app_name = os.environ.get('APP_NAME', 'app2')
    return render_template("index.html", title=title, app_name=app_name)


@app.route("/agregar", methods=["POST"])
def agregar():
    nombre = request.form["nombre"]
    correo = request.form["correo"]
    formacion = request.form["formacion"]
    experiencia = request.form["experiencia"]

    conexion = get_db_connection()
    cursor = conexion.cursor()
    cursor.execute(
        "INSERT INTO informacion (nombre, correo, formacion, experiencia) VALUES (%s, %s, %s, %s)",
        (nombre, correo, formacion, experiencia)
    )
    conexion.commit()
    cursor.close()
    conexion.close()

    return redirect("/")


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)


 