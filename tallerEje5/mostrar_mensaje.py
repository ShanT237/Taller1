import sys
import tkinter as tk
from tkinter import ttk

class PastelMessageBox(tk.Toplevel):
    def __init__(self, master, title, message):
        super().__init__(master)
        self.title(title)
        self.configure(bg="#f6e7ff")  # fondo pastel suave
        self.geometry("400x200")
        self.resizable(False, False)
        self.grab_set()
        self.focus_set()

        # Centrar la ventana en la pantalla
        self.update_idletasks()
        w = 400
        h = 200
        x = (self.winfo_screenwidth() // 2) - (w // 2)
        y = (self.winfo_screenheight() // 2) - (h // 2)
        self.geometry(f"{w}x{h}+{x}+{y}")

        style = ttk.Style(self)
        style.theme_use('clam')
        style.configure('TLabel', background="#f6e7ff", foreground="#4caf50", font=("Helvetica", 14, "bold"))  # verde calmado
        style.configure('TButton', background="#e0c3fc", foreground="#4caf50", font=("Helvetica", 12))  # verde calmado en botón

        label = ttk.Label(self, text=message, anchor="center", style='TLabel', wraplength=350)
        label.pack(expand=True, fill="both", padx=20, pady=30)

        btn = ttk.Button(self, text="Aceptar", command=self.destroy, style='TButton')
        btn.pack(pady=10)

root = tk.Tk()
root.withdraw()
PastelMessageBox(root, "Información", sys.argv[1])
root.mainloop()
