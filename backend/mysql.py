import pymysql
import pymysql.cursors

class MySQL():
    def __init__(self, host, user, password, database):
        self.host = host
        self.user = user
        self.password = password
        self.database = database
        self.connection = None

    def connect(self):
        self.connection = pymysql.connect(
            host = self.host,
            user = self.user,
            password = self.password,
            database = self.database,
            cursorclass = pymysql.cursors.DictCursor
        )

    def disconnect(self):
        if(self.connection):
            self.connection.close()
            self.connection = None

    def execute_query(self, query):
        with self.connection.cursor() as cursor:
            try:
                cursor.execute(query)
                if cursor.description:
                    return cursor.fetchall()
                else:
                    self.connection.commit()
                    return cursor.lastrowid or cursor.rowcount
            except Exception as e:
                print("Falha ao executar a query: ", e)
                return {"error": str(e)}