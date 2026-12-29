def list_orders(db, user):
    return db.query("SELECT id, total, state FROM orders WHERE user_id = %s", user)


def set_state(db, order, state):
    db.execute("UPDATE orders SET state = %s WHERE id = %s", state, order)
