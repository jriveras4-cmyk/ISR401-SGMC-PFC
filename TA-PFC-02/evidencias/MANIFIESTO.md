# Manifiesto de Evidencias — Entrega 2 (TA-PFC-02 / SGMC)

En cumplimiento de la Ley Orgánica de Protección de Datos Personales del Ecuador (LOPDP) y de los lineamientos de la asignatura Ingeniería de Requerimientos (ISR-401), este manifiesto registra las evidencias primarias que respaldan los requisitos funcionales de la Entrega 2, sus huellas digitales **SHA-256** y su trazabilidad directa hacia `RF-01` hasta `RF-24`.

## Ubicación y control de acceso

- **Repositorio público (GitHub):** únicamente la copia **censurada** del formulario de consentimiento informado (`PFC/E1/evidencias/2026-11-21_RepresentanteLegal_ENTR-01_Consentimiento.pdf`), con cédula y firma ocultas y el código `ENTR-01` visible.
- **Carpeta institucional (Google Drive `@uteq.edu.ec` y SGA):** el ejemplar **original sin censurar** del consentimiento informado y la **grabación audiovisual original** de la entrevista (`ENTR-01`). Por lineamiento del docente responsable (`Ing. Gleiston Cicerón Guerrero Ulloa, PhD`), el enlace al video (configurado en modo lectura mediante enlace) se comparte exclusivamente en el **SGA** y no se expone en este repositorio público.

## Registro de evidencias e integridad (SHA-256)

| ID | Evidencia | Nombre de archivo | Ubicación | Fecha | Duración | Hash SHA-256 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| EV-01a | Consentimiento informado original sin censurar (`ENTR-01`) | `2026-11-21_RepresentanteLegal_ENTR-01_Consentimiento.pdf` | Google Drive (`@uteq.edu.ec`) / SGA | 2026-11-21 | No aplica | `3fc47f0afc1ed4ac9a0db85bc835823abeaf517227818c6cb537773f9455ab03` |
| EV-01b | Consentimiento informado copia censurada (`ENTR-01`) | `2026-11-21_RepresentanteLegal_ENTR-01_Consentimiento.pdf` | GitHub (`PFC/E1/evidencias/`) | 2026-11-21 | No aplica | `3aff8b82445a95a50d1c385760a3040542819a9bcab8623a4dfbb4fa2c9893b1` |
| EV-02 | Grabación audiovisual de entrevista (`ENTR-01`) | `2026-11-22_RepresentanteLegal_ENTR-01_Entrevista.mp4` | Google Drive (`@uteq.edu.ec`, enlace compartido únicamente en el SGA) | 2026-11-22 | 00:56:17 | `78BD2BBFD287D006F2593A9411FEF80EC54E7DFC708A6E57617FBFC6C2DE3C23` |

## Trazabilidad de evidencias hacia requisitos funcionales (`RF-01` a `RF-24`)

La evidencia audiovisual `EV-02` (`ENTR-01`) respalda de forma directa la totalidad de los 24 requisitos funcionales candidatos definidos en `TA-PFC-02/secciones/12_requisitos_funcionales.tex`:

| Módulo | Requisitos respaldados | Evidencia | Marca de tiempo (`EV-02`) |
| :--- | :--- | :--- | :--- |
| Socios y solicitudes | `RF-01`, `RF-02`, `RF-03`, `RF-04` | `EV-02` (`ENTR-01`) | `08:00–11:00`, `19:00` |
| Evaluación y decisión | `RF-05`, `RF-06`, `RF-07`, `RF-08`, `RF-09` | `EV-02` (`ENTR-01`) | `12:00–18:00` |
| Condiciones del crédito y desembolso | `RF-10`, `RF-11`, `RF-12`, `RF-13` | `EV-02` (`ENTR-01`) | `21:00–24:00`, `26:00–27:00`, `54:00` |
| Pagos | `RF-14`, `RF-15`, `RF-16` | `EV-02` (`ENTR-01`) | `30:00–33:00` |
| Atraso y cobranza | `RF-17`, `RF-18`, `RF-19`, `RF-20`, `RF-21`, `RF-22` | `EV-02` (`ENTR-01`) | `28:00–30:00`, `35:00–40:00` |
| Consulta e informes | `RF-23`, `RF-24` | `EV-02` (`ENTR-01`) | `43:00`, `53:00` |

## Verificación de integridad

Para comprobar localmente que un archivo no ha sido alterado, en Windows (PowerShell) se ejecuta:

```powershell
Get-FileHash -Path "nombre_del_archivo" -Algorithm SHA256
```
