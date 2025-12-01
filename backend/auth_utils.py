import bcrypt

def hash_password(plain_text_password: str) -> str:
    password_bytes = plain_text_password.encode("utf-8")
    salt = bcrypt.gensalt()
    hashed_bytes = bcrypt.hashpw(password_bytes, salt)
    hashed_string = hashed_bytes.decode("utf-8")

    return hashed_string


def verify_password(plain_text_password: str, hashed_password: str) -> bool:
    password_bytes = plain_text_password.encode("utf-8")
    hashed_password_bytes = hashed_password.encode("utf-8")

    return bcrypt.checkpw(password_bytes, hashed_password_bytes)