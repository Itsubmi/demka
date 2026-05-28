from PyQt6 import QtCore, QtGui, QtWidgets
import sys


from categ import *
from card import *
from auto import *
from db import *
from add import *
from chng import *


CURRENT_ROLE = ""

db = Database()
proizvod = db.vivod("proizvod")
tovarrr = db.vivod("tovarrrr")
user = db.vivod("user")
roless = db.vivod("role")
zakazzz = db.vivod("zakazi")
print(proizvod)

class Autoriz(QtWidgets.QMainWindow, Ui_Auto):
    def __init__(self):
        super().__init__()
        self.setupUi(self)
        self.pushButton.clicked.connect(self.login)
        self.pushButton_2.clicked.connect(self.guest)
        

    def guest(self):
        self.g = Cat()
        self.g.pushButton.hide()
        self.g.lineEdit.hide()
        self.g.comboBox.hide()
        self.g.label_2.setText("Вы зашли как - Гость")
        self.g.comboBox_2.hide()
        self.g.tab_4.deleteLater()
        self.g.show()


    def login(self):
        global CURRENT_ROLE
        l = self.lineEdit.text()
        p = self.lineEdit_2.text()

        result = db.cur.execute("SELECT fio, login, password, role_id FROM user WHERE login=%s AND password=%s", (l, p))
        role = db.cur.fetchall()
        print(role)
        if result:
            QtWidgets.QMessageBox.information(self, "Успех", "Вы зарегистрировались!")
            CURRENT_ROLE = str(role[0][3])
            print(CURRENT_ROLE)
            
            self.catt = Cat()
            if CURRENT_ROLE != "":
                self.catt.label_2.setText(f"Вы зашли как {roless[int(CURRENT_ROLE)-1][1]} - {role[0][0]}")
            self.catt.show()

            if CURRENT_ROLE == "3":
                self.catt.tab_4.deleteLater()
                self.catt.pushButton.hide()
        
            self.close()
        else:
            QtWidgets.QMessageBox.warning(self, "Ошибка", "Вы не зарегистрировались.\n\nПроверьте логин или пароль")


class Cardd(QtWidgets.QWidget, Ui_Card):
    def __init__(self, is_ord=False):
        super().__init__()
        self.setupUi(self)
        global CURRENT_ROLE      

        self.chang = QtWidgets.QPushButton("Изменить")
        self.dell = QtWidgets.QPushButton("Удалить")
        self.gridLayout.addWidget(self.chang)
        self.gridLayout.addWidget(self.dell)
        self.chang.hide()
        self.dell.hide()
        self.chang.clicked.connect(self.changee)    
        self.dell.clicked.connect(self.dellette)
        

        if str(CURRENT_ROLE) in ["1", "2"]:
            if CURRENT_ROLE == "2" and is_ord:
                pass
            else:
                self.chang.show()
                self.dell.show()

    def changee(self):
        self.cn = Chng_UI()
        self.cn.show()

    def dellette(self):
        article = str(self.label_5.text())
        sql = "DELETE FROM tovar WHERE (id = %s)"
        db.cur.execute("SELECT id FROM tovar WHERE article=%s", article)
        res = db.cur.fetchone()
        db.cur.execute(sql, str(*res))


class Chng_UI(QtWidgets.QWidget, Ui_Chang):
    def __init__(self):
        super().__init__()
        self.setupUi(self)
        self.pushButton.clicked.connect(self.chngfg)

    def chngfg(self):
        art = self.articleLineEdit.text()
        name_brand = self.LineEdit.text()
        price = self.LineEdit_2.text()
        postav = self.LineEdit_3.text()
        proizvod = self.LineEdit_4.text()
        category = self.LineEdit_5.text()
        disct = self.LineEdit_6.text()
        amount = self.LineEdit_7.text()
        desc = self.LineEdit_8.text()   

        db.cur.execute("SELECT id FROM tovar WHERE article=%s", art)
        res = db.cur.fetchone()

        try:
            sql = "UPDATE tovar SET article = %s, name_brand = %s, price = %s, postav = %s, proizvod = %s, category = %s, distinct = %s, amount = %s, description = %s WHERE id = %s"
            db.cur.execute(sql, (art, name_brand, price, postav, proizvod, category, disct, amount, desc, str(*res)))
            db.conn.commit()
        except pymysql.MySQLError as e:
            print(f"Ошибка БД: {e}")
            db.conn.rollback()


class Add_UI(QtWidgets.QWidget, Add):
    def __init__(self):
        super().__init__()
        self.setupUi(self)
        self.pushButton.clicked.connect(self.add_new_tovar)

    def add_new_tovar(self):
        art = self.articleLineEdit.text()
        name_brand = self.LineEdit.text()
        price = self.LineEdit_2.text()
        postav = self.LineEdit_3.text()
        proizvod = self.LineEdit_4.text()
        category = self.LineEdit_5.text()
        disct = self.LineEdit_6.text()
        amount = self.LineEdit_7.text()
        desc = self.LineEdit_8.text()   

        try:
            sql = "INSERT INTO tovar (article, name_brand, price, postav, proizvod, category, distinct, amount, description)" \
            "VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)"
            db.cur.execute(sql, (art, name_brand, price, postav, proizvod, category, disct, amount, desc))
            db.conn.commit()
        except pymysql.MySQLError as e:
            print(f"Ошибка БД: {e}")
            db.conn.rollback()


class Cat(QtWidgets.QMainWindow, Ui_Categ):
    def __init__(self):
        super().__init__()
        self.setupUi(self)
        global CURRENT_ROLE 
        self.add_card_1(tovarrr)
        self.comboBox.addItem("Все производители")
        self.comboBox_2.addItem("По умолчанию")
        self.comboBox_2.addItem("Дешевле")
        self.comboBox_2.addItem("Дороже")
        self.comboBox.currentTextChanged.connect(self.filter_ap)
        self.lineEdit.textChanged.connect(self.filter_ap)
        self.comboBox_2.currentTextChanged.connect(self.filter_ap)
        self.add_card_2(zakazzz)

        for i in proizvod:
            self.comboBox.addItem(i[1])

        
    def filter_ap(self):
        indx = self.comboBox_2.currentIndex()
        text_proiz = self.comboBox.currentText()
        text_search = self.lineEdit.text()
        result = db.get_info(text_proiz, text_search)

        if indx == 2:
            result = db.get_info_asc(text_proiz, text_search)
        if indx == 1:
            result = db.get_info_desc(text_proiz, text_search)

        self.clear_layout(self.verticalLayout_4)
        self.add_card_1(result)
        
    def clear_layout(self, layout):
       while layout.count():
            item = layout.takeAt(0)
            widget = item.widget()
            widget.deleteLater()  

    def add_card_2(self, result): 
        for i in result:
            card = Cardd(is_ord=True)            
            card.label.setText(str(i[0]))
            card.label_2.setText(str(i[1]))
            card.label_3.setText(str(i[2]))
            card.label_4.setText(str(i[3]))
            card.label_5.setText("")
            card.label_6.setText(str(i[5]))
            
            self.verticalLayout_6.addWidget(card)

    def add_card_1(self, result):
        for i in result:
            card = Cardd()
            if i[0] != "":    
                pix = QtGui.QPixmap(str(i[0])).scaled(150, 150)
                card.label.setPixmap(pix)
            else:
                pix = QtGui.QPixmap("da.jpg").scaled(150, 150)
                card.label.setPixmap(pix)
            
            card.label_2.setText(str(i[1]))
            card.label_3.setText(str(i[3]))
            card.label_4.setText(str(i[4]))
            card.label_5.setText(str(i[8]))
            card.label_6.setText(str(i[5]))
            
            self.verticalLayout_4.addWidget(card)
        

if __name__ == "__main__":
    app = QtWidgets.QApplication(sys.argv)
    ui = Autoriz()
    ui.show()
    sys.exit(app.exec())