import tornado
import tornado.ioloop
import json
import queries
import os
import jwt
import datetime
from dotenv import load_dotenv
from mysql import MySQL
from auth_utils import verify_password

class Api(tornado.web.RequestHandler):
    def set_default_headers(self):
        self.set_status(200)
        self.set_header("Content-Type", "application/json")
        self.set_header("Access-Control-Allow-Origin", "*")
        self.set_header("Access-Control-Allow-Methods", "GET, POST, PUT, DELETE, OPTIONS")
        self.set_header("Access-Control-Allow-Headers", "Content-Type, Origin, Accept, Authorization")

    def options(self, *args, **kwargs):
        self.set_status(204)
        self.finish()

class ApiHandler(Api):
    def get(self, url = None):
        entity = queries.get_entity(url)
        data = queries.select(db, entity)
        self.write(json.dumps(data, default = str))

    def post(self, url = None):
        entity = queries.get_entity(url)
        try:
            info = json.loads(self.request.body)
        except Exception as e:
            print(f'JSON inválido: {e}')
        for item in info:
            data = queries.insert(db, entity, item)
        self.write(json.dumps(data, default = str))

    def put(self, url = None):
        entity = queries.get_entity(url)
        try:
            info = json.loads(self.request.body)
        except Exception as e:
            print(f'JSON inválido: {e}')
        for item in info:
            data = queries.update(db, entity, item)
        self.write(json.dumps(data, default = str))

    def delete(self, url = None):
        entity = queries.get_entity(url)
        try:
            info = json.loads(self.request.body)
        except Exception as e:
            print(f'JSON inválido: {e}')
        for item in info:
            data = queries.delete(db, entity, item)
        self.write(json.dumps(data, default = str))

class SearchHandler(Api):
    def post(self, url = None):
        entity = queries.get_entity(url)
        try:
            info = json.loads(self.request.body)
        except Exception as e:
            print(f'JSON inválido: {e}')
        data = queries.search(db, entity, info)
        self.write(json.dumps(data, default = str))

    def put(self, url = None):
        entity = queries.get_entity(url)
        try:
            info = json.loads(self.request.body)
        except Exception as e:
            print(f'JSON inválido: {e}')
        data = queries.change(db, entity, info)
        self.write(json.dumps(data, default = str))

class ChartsHandler(Api):
    def get(self, event_id):
        try:
            info = {"id_events": event_id}
            sectors_capacity = queries.sectorsCapacity(db, info)
            tickets_status = queries.ticketsStatus(db, info)
            tickets_per_seller = queries.ticketsPerSeller(db, info)
            tickets_per_validator = queries.ticketsPerValidator(db, info)

            stats = {
                "lotacao_setores": sectors_capacity,
                "status_ingressos": tickets_status,
                "vendas_vendedores": tickets_per_seller,
                "validacoes_validadores": tickets_per_validator
            }
            self.write(json.dumps(stats, default=str))

        except Exception as e:
            print(f"Erro ao gerar estatísticas do evento {event_id}: {e}")
            self.set_status(500)
            self.write(json.dumps({"error": "Erro ao gerar estatísticas"}))



class LoginHandler(Api):
    def post(self):
        try:
            credentials = json.loads(self.request.body)
            email = credentials.get("email")
            password = credentials.get("password")

            if not email or not password:
                self.set_status(400)
                self.write(json.dumps({"error": "Email e senha são obrigatórios"}))
                return

            users = queries.search(db, "users", {"email_users": email})
            if not users:
                self.set_status(401)
                self.write(json.dumps({"error": "Usuário não encontrado"}))
                return

            user = users[0]
            hashed_password = user["password_users"]

            if not verify_password(password, hashed_password):
                self.set_status(401)
                self.write(json.dumps({"error": "Senha incorreta"}))
                return

            secret_key = os.getenv("JWT_SECRET", "chave_padrao_trocar_depois")
            payload = {
                "user_id": user["id_users"],
                "email": user["email_users"],
                "type": user["type_users"],
                "exp": datetime.datetime.now(datetime.timezone.utc) + datetime.timedelta(hours=1)
            }
            token = jwt.encode(payload, secret_key, algorithm="HS256")

            self.write(json.dumps({
                "token": token,
                "user": {
                    "id_users": user["id_users"],
                    "name_users": user["name_users"],
                    "cpf_users": user["cpf_users"],
                    "email_users": user["email_users"],
                    "type_users": user["type_users"]
                }
            }))

        except Exception as e:
            print(f"Erro no login: {e}")
            self.set_status(500)
            self.write(json.dumps({"error": "Erro interno no servidor"}))

def make_app():
    return tornado.web.Application([
        (r"/api/(?:(.*)?)", ApiHandler),
        (r"/search/(?:(.*)?)", SearchHandler),
        (r"/login", LoginHandler),
        (r"/charts/(?:(.*)?)", ChartsHandler),
        (r"/(?:(.*)?)", tornado.web.StaticFileHandler, {"path": "frontend", "default_filename": "index.html"})
    ])

if __name__ == "__main__":
    load_dotenv()
    db = MySQL(os.getenv("DB_HOST"), os.getenv("DB_USER"), os.getenv("DB_PASSWORD"), os.getenv("DB_DATABASE"))
    db.connect()

    app = make_app()
    app.listen(5501)
    print("Servidor rodando em: 'http://localhost:5501/'")

    try:
        tornado.ioloop.IOLoop.current().start()
    except KeyboardInterrupt:
        db.disconnect()
