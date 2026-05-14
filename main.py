import tkinter as tk

from src.ui_tkinter import UndoRedoApp


def main():
    root = tk.Tk()
    UndoRedoApp(root)
    root.mainloop()


if __name__ == "__main__":
    main()
