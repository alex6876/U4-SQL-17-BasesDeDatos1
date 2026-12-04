# Gestion de Clinica Veterinaria, Mascotas, Consultas y Vacunacion en SQL (3FN)

Este repositorio contiene el script **SQL (DDL y DML)** elaborado a partir del modelo relacional normalizado en **Tercera Forma Normal (3FN)** aplicado a un sistema de clinica veterinaria que administra tutores, mascotas con historia clinica, veterinarios, consultas veterinarias, vacunas y aplicaciones de vacunas.

## En Que Consiste el Trabajo

El trabajo consiste en implementar el esquema relacional en **3FN** en SQL para estructurar la base de datos y ejecutar operaciones de carga, consulta, actualizacion y eliminacion sobre los registros del sistema:

- **Definicion de estructura (DDL):** Creacion de la base de datos `clinica_veterinaria_3fn` y de sus 6 tablas (`Tutor`, `Mascota`, `Veterinario`, `Consulta_Veterinaria`, `Vacuna` y `Aplicacion_de_vacuna`), estableciendo claves primarias (`PK`), claves foraneas (`FK`), restricciones `NOT NULL` y reglas `ON UPDATE` y `ON DELETE` para resguardar la integridad referencial.
- **Carga de registros (INSERT):** Insercion de datos iniciales respetando el orden de dependencia entre tablas y las relaciones entre responsables de mascotas, pacientes registrados por historia clinica, profesionales matriculados, atenciones clinicas, vacunas disponibles y dosis aplicadas.
- **Consultas, filtros y ordenamientos (`SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`):** Recuperacion de registros con seleccion de columnas, alias (`AS`), valores unicos (`DISTINCT`), condiciones logicas (`AND`), busqueda por patrones (`LIKE`), comprobacion de nulos (`IS NOT NULL`) y ordenamiento ascendente (`ASC`) y descendente (`DESC`).
- **Actualizacion y eliminacion de datos (`UPDATE`, `DELETE`):** Modificacion controlada de pesos, diagnosticos y datos de mascotas, y eliminacion puntual de registros en `Aplicacion_de_vacuna` manteniendo la coherencia del modelo.

<img width="315" height="76" alt="Captura de pantalla 2026-12-04 131203" src="https://github.com/user-attachments/assets/5c1fc477-abb6-45f5-bf31-e791d551cd65" />
