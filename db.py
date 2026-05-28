
import pymysql
class Database:
    def __init__(self):
        self.conn = pymysql.connect(
            host="localhost",
            user="root",
            password="root",
            database="lop"
        )

        self.cur = self.conn.cursor()

    def vivod(self, table):
        self.cur.execute(f"SELECT * FROM {table}")
        res = self.cur.fetchall()
        return res
    
    '''def get_info(self, prod, search):
        try:
            text = f"%{search}%"
            sql = "SELECT * FROM tovarrrr WHERE (proizv = %s OR %s = 'Все производители') AND name_t LIKE %s"
            self.cur.execute(sql, (prod, prod, text))
            return self.cur.fetchall()
        except pymysql.MySQLError as e:
            print(f"Ошибка: {e}")
            return None
        #self.display_info()'''


    def get_info(self, prod, search):
        try:
            text = f"%{search}%"
            
            if prod == "Все производители":
                # Если выбран "Все производители", не фильтруем по производителю
                sql = "SELECT * FROM tovarrrr WHERE name_t LIKE %s"
                self.cur.execute(sql, (text,))
            else:
                # Иначе фильтруем по конкретному производителю
                sql = "SELECT * FROM tovarrrr WHERE proizv = %s AND name_t LIKE %s"
                self.cur.execute(sql, (prod, text))
            
            return self.cur.fetchall()
        except pymysql.MySQLError as e:
            print(f"Ошибка: {e}")
            return None
        
    def get_info_asc(self, prod, search):
        try:
            text = f"%{search}%"
            
            if prod == "Все производители":
                # Если выбран "Все производители", не фильтруем по производителю
                sql = "SELECT * FROM tovarrrr WHERE name_t LIKE %s ORDER BY price-(price*distinc) ASC"
                self.cur.execute(sql, (text,))
            else:
                # Иначе фильтруем по конкретному производителю
                sql = "SELECT * FROM tovarrrr WHERE proizv = %s AND name_t LIKE %s ORDER BY price-(price*distinc) ASC"
                self.cur.execute(sql, (prod, text))
            
            return self.cur.fetchall()
        except pymysql.MySQLError as e:
            print(f"Ошибка: {e}")
            return None
        
    def get_info_desc(self, prod, search):
        try:
            text = f"%{search}%"
            
            if prod == "Все производители":
                # Если выбран "Все производители", не фильтруем по производителю
                sql = "SELECT * FROM tovarrrr WHERE name_t LIKE %s ORDER BY price-(price*distinc) DESC"
                self.cur.execute(sql, (text,))
            else:
                # Иначе фильтруем по конкретному производителю
                sql = "SELECT * FROM tovarrrr WHERE proizv = %s AND name_t LIKE %s ORDER BY price-(price*distinc) DESC"
                self.cur.execute(sql, (prod, text))
            
            return self.cur.fetchall()
        except pymysql.MySQLError as e:
            print(f"Ошибка: {e}")
            return None