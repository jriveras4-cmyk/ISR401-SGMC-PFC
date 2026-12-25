# Manifiesto de Evidencias — Entrega 1 (SGMC)

En cumplimiento de la Ley Orgánica de Protección de Datos Personales del Ecuador (LOPDP) y de los lineamientos de la asignatura Ingeniería de Requerimientos (ISR-401), las evidencias de la Entrega 1 se gestionan con doble control de custodia y verificación de integridad mediante huellas digitales **SHA-256**.

## Ubicación y control de acceso

- **Repositorio público (GitHub — `PFC/E1/evidencias/`):** aloja únicamente la copia **censurada (enmascarada)** del formulario de consentimiento informado (`2026-11-21_RepresentanteLegal_ENTR-01_Consentimiento.pdf`), con cédula y firma ocultas y el código `ENTR-01` visible.
- **Carpeta institucional (Google Drive `@uteq.edu.ec` y SGA):** resguarda el ejemplar **original sin censurar** del consentimiento informado y la **grabación audiovisual original** de la entrevista. Por lineamiento del docente responsable (`Ing. Gleiston Cicerón Guerrero Ulloa, PhD`), el enlace de acceso al video (configurado en modo lectura mediante enlace) se comparte exclusivamente en el **SGA** y no se expone en este repositorio público.

## Registro de evidencias e integridad (SHA-256)

| ID | Evidencia | Nombre de archivo | Ubicación | Fecha | Duración | Hash SHA-256 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| EV-01a | Consentimiento informado original sin censurar (`ENTR-01`) | `2026-11-21_RepresentanteLegal_ENTR-01_Consentimiento.pdf` | Google Drive (`@uteq.edu.ec`) / SGA | 2026-11-21 | No aplica | `3fc47f0afc1ed4ac9a0db85bc835823abeaf517227818c6cb537773f9455ab03` |
| EV-01b | Consentimiento informado copia censurada (`ENTR-01`) | `2026-11-21_RepresentanteLegal_ENTR-01_Consentimiento.pdf` | GitHub (`PFC/E1/evidencias/`) | 2026-11-21 | No aplica | `3aff8b82445a95a50d1c385760a3040542819a9bcab8623a4dfbb4fa2c9893b1` |
| EV-02 | Grabación audiovisual de entrevista (`ENTR-01`) | `2026-11-22_RepresentanteLegal_ENTR-01_Entrevista.mp4` | Google Drive (`@uteq.edu.ec`, enlace compartido únicamente en el SGA) | 2026-11-22 | 00:56:17 | `78BD2BBFD287D006F2593A9411FEF80EC54E7DFC708A6E57617FBFC6C2DE3C23` |

## Verificación de integridad

Las huellas digitales SHA-256 permiten comprobar que cada archivo mantiene su integridad sin alteraciones posteriores a su recolección. Para verificar un archivo localmente en Windows (PowerShell), se ejecuta:

```powershell
Get-FileHash -Path "nombre_del_archivo" -Algorithm SHA256
```
