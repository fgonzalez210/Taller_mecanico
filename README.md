# Proyecto: Base de Datos - Taller Mecánico

Este proyecto contiene una base de datos de ejemplo para la gestión de un taller mecánico, desarrollada en **PostgreSQL**.  
Incluye tres tablas principales:

1. **empleados**  
   - Contiene información del personal del taller (nombre, cargo, salario, fecha de contratación, etc.).

2. **clientes**  
   - Contiene información de los clientes (nombre, ciudad, contacto).

3. **ordenes_trabajo**  
   - Registra los servicios realizados, con relación a empleados y clientes (fecha inicio, fecha fin, estado, costo, etc.).

---

## Estructura del Proyecto

```
Taller_Mecanico/
├── scripts/
│   ├── taller_mecanico.sql      # Estructura + datos de las tablas
│   └── consultas_ejemplo.sql    # Consultas JOIN, GROUP BY, filtros, etc.
└── README.md
```

---

## Requisitos

- **PostgreSQL** 14 o superior
- **pgAdmin** (opcional, para manejo visual de la base)

---

## Cómo importar la base

1. Abre **pgAdmin** o tu cliente favorito.
2. Crea una base vacía llamada `Taller_Mecanico`:
   ```sql
   CREATE DATABASE "Taller_Mecanico";
   ```
3. Ejecuta el script `taller_mecanico.sql`:

   **En pgAdmin:** clic derecho en la base → Query Tool → abrir el archivo → Run.

   **O en consola:**
   ```bash
   psql -U postgres -d Taller_Mecanico -f scripts/taller_mecanico.sql
   ```

---

## Propósito
   
Este conjunto de datos es de uso educativo y está diseñado para practicar:

- Creación de tablas  
- Inserción y actualización de datos  
- Consultas con SELECT, JOIN, GROUP BY, HAVING  
- Funciones de agregación  
- Exportación e importación de bases  
- Manejo de versiones con Git y GitHub  

---

## Autor

Fabián González  
Proyecto educativo de análisis de datos con SQL + GitHub.
