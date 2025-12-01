from mysql import MySQL
from auth_utils import hash_password
import random
import string

def generate_ticket_code(db):
    while True:
        code = ''.join(random.choices(string.ascii_uppercase + string.digits, k=6))
        
        check = db.execute_query(f"SELECT id_tickets FROM tickets WHERE code_tickets = '{code}' LIMIT 1")
        
        if not check:
            return code

def get_entity(url):
    entities = ["users", "events", "sectors", "clients", "tickets"]
    url = url.split("/")
    if url[0] in entities:
        return url[0]
    
def select(db = MySQL, entity = ""):
    query = f"""
        SELECT
            *
        FROM
            {entity}
        WHERE
            DELETED = 0
    """
    return db.execute_query(query)

def insert(db = MySQL, entity = "", info = {}):
    if entity == "tickets":
        info["code_tickets"] = generate_ticket_code(db)
    if entity == "users" and "password_users" in info:
        info["password_users"] = hash_password(info["password_users"])
    columns = ", ".join(f"{key}" for key in info.keys())
    values = ", ".join(f'"{value}"' for value in info.values())
    query = f"""
        INSERT INTO
            {entity} ({columns})
        VALUES
            ({values})
    """
    print(query)
    return db.execute_query(query)

def update(db = MySQL, entity = "", info = {}):
    if entity == "users" and "password_users" in info:
        info["password_users"] = hash_password(info["password_users"])
    values = ", ".join(f'{key} = "{value}"' for key, value in info.items())
    query = f"""
        UPDATE
            {entity}
        SET
            {values}
        WHERE
            id_{entity} = {info[f'id_{entity}']}
        AND
            DELETED = 0
    """
    return db.execute_query(query)

def delete(db = MySQL, entity = "", info = {}):
    query = f"""
        UPDATE
            {entity}
        SET
            DELETED = 1
        WHERE
            id_{entity} = {info[f'id_{entity}']}
        AND
            DELETED = 0
    """
    return db.execute_query(query)

def search(db = MySQL, entity = "", info = {}):
    values = " AND ".join(f'{key} = "{value}"' for key, value in info.items())
    query = f"""
        SELECT
            *
        FROM
            {entity}
        WHERE
            {values}
        AND
            DELETED = 0
    """
    return db.execute_query(query)

def change(db = MySQL, entity = "", info = {}):
    entity = "tickets"
    query = f"""
        UPDATE
            {entity}
        SET
            status_tickets = "validated"
        WHERE
            code_{entity} = {info[f'code_{entity}']}
        AND
            status_tickets = "available"
        AND
            DELETED = 0
    """
    return db.execute_query(query)

def sectorsCapacity(db = MySQL, info = {}):
    query = f"""
        SELECT 
            s.name_sectors AS sector,
            s.capacity_sectors AS capacity,
            COUNT(t.id_tickets) AS sold
        FROM
            sectors s
        LEFT JOIN 
            tickets t 
        ON 
            t.sectors_id = s.id_sectors 
        AND 
            t.deleted = 0
        WHERE 
            s.deleted = 0 
        AND 
            s.events_id = {info['id_events']}
        GROUP BY s.id_sectors;
    """
    return db.execute_query(query)


def ticketsStatus(db = MySQL, info = {}):
    query = f"""
        SELECT 
            t.status_tickets AS status,
            COUNT(*) AS total
        FROM 
            tickets t
        WHERE 
            t.deleted = 0 
        AND 
            t.events_id = {info['id_events']}
        GROUP BY 
            t.status_tickets;
    """
    return db.execute_query(query)

def ticketsPerSeller(db = MySQL, info = {}):
    query = f"""
        SELECT 
            u.name_users AS seller,
            COUNT(t.id_tickets) AS total_sold
        FROM 
            users u
        LEFT JOIN 
            tickets t 
        ON 
            t.users_id = u.id_users 
        AND 
            t.deleted = 0 
        AND 
            t.events_id = {info['id_events']}
        WHERE 
            u.type_users = 'seller' 
        AND 
            u.deleted = 0
        GROUP BY 
            u.id_users;
    """
    return db.execute_query(query)

def ticketsPerValidator(db = MySQL, info = {}):
    query = f"""
        SELECT 
            u.name_users AS validator,
            COUNT(t.id_tickets) AS total_validated
        FROM 
            users u
        LEFT JOIN 
            tickets t 
        ON 
            t.validator_id = u.id_users 
        AND 
            t.deleted = 0 
        AND 
            t.events_id = {info['id_events']}
        AND 
            t.status_tickets = 'validated'
        WHERE 
            u.type_users = 'validator' 
        AND 
            u.deleted = 0
        GROUP BY 
            u.id_users;
    """
    return db.execute_query(query)
