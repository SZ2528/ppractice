# 使用DeepSeek生成，呜呜
# 现在已经凌晨3点了，等有时间再写罢(不使用AI!)

import sys
from PySide6.QtWidgets import QApplication, QMainWindow, QPushButton, QLabel, QVBoxLayout, QWidget
from PySide6.QtCore import Qt
import random

class MainWindow(QMainWindow):
    def __init__(self):
        super().__init__()
        self.setWindowTitle("喵喵喵")
        self.setGeometry(100, 100, 400, 200)  # x, y, width, height

        # 创建中央部件和布局
        central_widget = QWidget()
        self.setCentralWidget(central_widget)
        layout = QVBoxLayout(central_widget)

        # 创建标签
        self.label = QLabel("点击按钮来生成一个随机数！")
        self.label.setAlignment(Qt.AlignmentFlag.AlignCenter)
        layout.addWidget(self.label)

        # 创建按钮
        self.button = QPushButton("生成随机数")
        self.button.clicked.connect(self.generate_random_number)
        layout.addWidget(self.button)

        # 退出按钮
        quit_button = QPushButton("退出")
        quit_button.clicked.connect(self.close)
        layout.addWidget(quit_button)

    def generate_random_number(self):
        random_num = random.randint(1, 100)
        self.label.setText(f"你的随机数是: {random_num}!")

if __name__ == "__main__":
    app = QApplication(sys.argv)
    window = MainWindow()
    window.show()
    sys.exit(app.exec())