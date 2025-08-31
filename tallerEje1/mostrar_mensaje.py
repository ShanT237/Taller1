import sys
import tkinter as tk
from tkinter import ttk


class PastelMessageBox(tk.Toplevel):
    def __init__(self, master, title, message):
        super().__init__(master)
        self.title(title)
        self.configure(bg="#f6e7ff")  # fondo pastel suave
        self.resizable(False, False)
        self.grab_set()
        self.focus_set()
        
        # Configurar estilos
        style = ttk.Style(self)
        style.theme_use('clam')
        style.configure('TLabel', background="#f6e7ff", foreground="#4caf50", font=("Helvetica", 12, "bold"))
        style.configure('TButton', background="#e0c3fc", foreground="#4caf50", font=("Helvetica", 11))
        
        # Crear el label para medir el texto
        temp_label = tk.Label(self, text=message, font=("Helvetica", 12, "bold"), wraplength=350)
        temp_label.update_idletasks()
        
        # Calcular dimensiones necesarias basadas en el contenido
        text_width = min(temp_label.winfo_reqwidth() + 40, 500)  # máximo 500px de ancho
        text_height = temp_label.winfo_reqheight()
        
        # Calcular altura total necesaria
        total_height = text_height + 120  # espacio para padding, botón y márgenes
        total_width = max(text_width, 300)  # mínimo 300px de ancho
        
        # Asegurar dimensiones mínimas y máximas
        total_height = max(total_height, 180)  # mínimo 180px de altura
        total_height = min(total_height, 600)  # máximo 600px de altura
        
        temp_label.destroy()  # eliminar el label temporal
        
        # Configurar geometría
        self.geometry(f"{total_width}x{total_height}")
        
        # Centrar la ventana en la pantalla
        self.update_idletasks()
        x = (self.winfo_screenwidth() // 2) - (total_width // 2)
        y = (self.winfo_screenheight() // 2) - (total_height // 2)
        self.geometry(f"{total_width}x{total_height}+{x}+{y}")
        
        # Crear el frame principal
        main_frame = tk.Frame(self, bg="#f6e7ff")
        main_frame.pack(fill="both", expand=True, padx=20, pady=20)
        
        # Crear el label del mensaje
        label = ttk.Label(main_frame, text=message, anchor="center", style='TLabel', 
                         wraplength=total_width-60, justify="center")
        label.pack(expand=True, fill="both")
        
        # Crear el botón
        btn = ttk.Button(main_frame, text="Aceptar", command=self.destroy, style='TButton')
        btn.pack(pady=(10, 0), anchor="center")

# Versión alternativa con scrollbar para textos muy largos
class ScrollablePastelMessageBox(tk.Toplevel):
    def __init__(self, master, title, message):
        super().__init__(master)
        self.title(title)
        self.configure(bg="#f6e7ff")
        self.geometry("450x300")
        self.resizable(True, True)
        self.grab_set()
        self.focus_set()
        
        # Centrar la ventana
        self.update_idletasks()
        w, h = 450, 300
        x = (self.winfo_screenwidth() // 2) - (w // 2)
        y = (self.winfo_screenheight() // 2) - (h // 2)
        self.geometry(f"{w}x{h}+{x}+{y}")
        
        # Configurar estilos
        style = ttk.Style(self)
        style.theme_use('clam')
        style.configure('TLabel', background="#f6e7ff", foreground="#4caf50", font=("Helvetica", 12, "bold"))
        style.configure('TButton', background="#e0c3fc", foreground="#4caf50", font=("Helvetica", 11))
        
        # Frame principal
        main_frame = tk.Frame(self, bg="#f6e7ff")
        main_frame.pack(fill="both", expand=True, padx=20, pady=20)
        
        # Frame para el texto con scrollbar
        text_frame = tk.Frame(main_frame, bg="#f6e7ff")
        text_frame.pack(fill="both", expand=True, pady=(0, 15))
        
        # Text widget con scrollbar
        text_widget = tk.Text(text_frame, wrap=tk.WORD, font=("Helvetica", 12, "bold"),
                             bg="#f6e7ff", fg="#4caf50", bd=0, relief="flat",
                             cursor="arrow", state="disabled")
        scrollbar = ttk.Scrollbar(text_frame, orient="vertical", command=text_widget.yview)
        text_widget.configure(yscrollcommand=scrollbar.set)
        
        # Insertar el mensaje
        text_widget.config(state="normal")
        text_widget.insert("1.0", message)
        text_widget.tag_add("center", "1.0", "end")
        text_widget.tag_configure("center", justify="center")
        text_widget.config(state="disabled")
        
        # Pack del text widget y scrollbar
        text_widget.pack(side="left", fill="both", expand=True)
        scrollbar.pack(side="right", fill="y")
        
        # Botón
        btn = ttk.Button(main_frame, text="Aceptar", command=self.destroy, style='TButton')
        btn.pack(anchor="center")

# Uso de ejemplo
if __name__ == "__main__":
    root = tk.Tk()
    root.withdraw()
    
    # Usar la versión mejorada (se ajusta automáticamente)
    message = sys.argv[1] if len(sys.argv) > 1 else "El libro III tiene un precio de $1.1\ny hay 12 unidades disponibles.\nEl valor total del inventario de este libro\nes $13.200000000000001"
    
    # Para textos normales, usa PastelMessageBox
    PastelMessageBox(root, "Información", message)
    
    # Para textos muy largos, descomenta la siguiente línea:
    # ScrollablePastelMessageBox(root, "Información", message)
    
    root.mainloop()
    


# Versión alternativa con scrollbar para textos muy largos
class ScrollablePastelMessageBox(tk.Toplevel):
    def __init__(self, master, title, message):
        super().__init__(master)
        self.title(title)
        self.configure(bg="#f6e7ff")
        self.geometry("450x300")
        self.resizable(True, True)
        self.grab_set()
        self.focus_set()
        
        # Centrar la ventana
        self.update_idletasks()
        w, h = 450, 300
        x = (self.winfo_screenwidth() // 2) - (w // 2)
        y = (self.winfo_screenheight() // 2) - (h // 2)
        self.geometry(f"{w}x{h}+{x}+{y}")
        
        # Configurar estilos
        style = ttk.Style(self)
        style.theme_use('clam')
        style.configure('TLabel', background="#f6e7ff", foreground="#4caf50", font=("Helvetica", 12, "bold"))
        style.configure('TButton', background="#e0c3fc", foreground="#4caf50", font=("Helvetica", 11))
        
        # Frame principal
        main_frame = tk.Frame(self, bg="#f6e7ff")
        main_frame.pack(fill="both", expand=True, padx=20, pady=20)
        
        # Frame para el texto con scrollbar
        text_frame = tk.Frame(main_frame, bg="#f6e7ff")
        text_frame.pack(fill="both", expand=True, pady=(0, 15))
        
        # Text widget con scrollbar
        text_widget = tk.Text(text_frame, wrap=tk.WORD, font=("Helvetica", 12, "bold"),
                             bg="#f6e7ff", fg="#4caf50", bd=0, relief="flat",
                             cursor="arrow", state="disabled")
        scrollbar = ttk.Scrollbar(text_frame, orient="vertical", command=text_widget.yview)
        text_widget.configure(yscrollcommand=scrollbar.set)
        
        # Insertar el mensaje
        text_widget.config(state="normal")
        text_widget.insert("1.0", message)
        text_widget.tag_add("center", "1.0", "end")
        text_widget.tag_configure("center", justify="center")
        text_widget.config(state="disabled")
        
        # Pack del text widget y scrollbar
        text_widget.pack(side="left", fill="both", expand=True)
        scrollbar.pack(side="right", fill="y")
        
        # Botón
        btn = ttk.Button(main_frame, text="Aceptar", command=self.destroy, style='TButton')
        btn.pack(anchor="center")

# Uso de ejemplo
if __name__ == "__main__":
    root = tk.Tk()
    root.withdraw()
    
    # Usar la versión mejorada (se ajusta automáticamente)
    message = sys.argv[1] if len(sys.argv) > 1 else "El libro III tiene un precio de $1.1\ny hay 12 unidades disponibles.\nEl valor total del inventario de este libro\nes $13.200000000000001"
    
    # Para textos normales, usa PastelMessageBox
    PastelMessageBox(root, "Información", message)
    
    # Para textos muy largos, descomenta la siguiente línea:
    # ScrollablePastelMessageBox(root, "Información", message)
    
    root.mainloop()