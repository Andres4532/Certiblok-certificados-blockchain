# Certiblock

**Plataforma multi-tenant para emitir y verificar certificados académicos con blockchain.**

Las instituciones emiten certificados desde la app; el hash de cada certificado se registra en un contrato inteligente en **Polygon**, de modo que cualquier persona puede comprobar su autenticidad escaneando un código QR, sin depender de la institución ni de una base de datos que pueda alterarse.

Proyecto de grado desarrollado con **Flutter** (web y móvil), **Supabase**, **Firebase** y **Solidity**.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![Solidity](https://img.shields.io/badge/Solidity-363636?logo=solidity&logoColor=white)
![Polygon](https://img.shields.io/badge/Polygon-7B3FE4?logo=polygon&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-3FCF8E?logo=supabase&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?logo=firebase&logoColor=black)
![Docker](https://img.shields.io/badge/Docker-2496ED?logo=docker&logoColor=white)

<!--
## Capturas

Coloca las imágenes en docs/capturas/ y descomenta este bloque.

| Validación pública | Panel de la institución |
|---|---|
| ![Validación](docs/capturas/validacion.png) | ![Panel](docs/capturas/panel-institucion.png) |

| Emisión de certificados | Certificado del estudiante |
|---|---|
| ![Emisión](docs/capturas/emision.png) | ![Certificado](docs/capturas/certificado.png) |
-->

## El problema

La falsificación de títulos y certificados es difícil de detectar: verificar un documento suele requerir contactar a la institución que lo emitió. Certiblock registra una huella criptográfica (hash) de cada certificado en una blockchain pública, donde no puede modificarse ni borrarse, y permite verificarlo en segundos.

## Funcionalidades

- **Multi-tenant:** varias instituciones conviven en la misma plataforma con sus datos aislados, su marca y su página pública personalizable.
- **Roles:** Super Admin, Administrador de institución, Emisor y Estudiante, cada uno con su propio panel.
- **Emisión de certificados:** individual o masiva, con importación de estudiantes desde CSV.
- **Plantillas PDF:** editor de plantillas (básico y avanzado) para el diseño de los certificados.
- **Registro en blockchain:** el hash SHA-256 del certificado se guarda en Polygon, también por lotes para abaratar costos.
- **Verificación pública con QR:** cualquiera puede validar un certificado sin iniciar sesión.
- **Revocación:** un certificado puede revocarse en la cadena, y la verificación lo refleja.
- **Reportes y estadísticas** por institución y a nivel de sistema.
- **Seguridad:** contraseñas con bcrypt, contraseñas temporales con cambio obligatorio y recuperación por código.

## Arquitectura

```mermaid
flowchart LR
    U[Usuarios<br/>web · Android · iOS] --> APP[App Flutter<br/>presentación · lógica · persistencia]
    APP --> SB[(Supabase<br/>PostgreSQL + Storage)]
    APP --> FB[(Firebase<br/>Firestore)]
    APP -- web3dart --> SC[Contrato CertificateRegistry<br/>Polygon]
    V[Verificador externo] -- escanea QR --> APP
```

La app sigue una arquitectura en capas (presentación, lógica de negocio y persistencia). Los datos de usuarios, instituciones y certificados viven en Supabase (con algunos módulos aún en Firestore), y solo el hash de cada certificado va a la blockchain.

### Contrato inteligente

[`contracts/CertificateRegistry.sol`](contracts/CertificateRegistry.sol) expone:

| Función | Descripción |
|---|---|
| `issueCertificate` | Registra el hash de un certificado |
| `issueCertificatesBatch` | Registra varios certificados en una sola transacción |
| `verifyCertificate` | Indica si un hash existe y si sigue vigente |
| `revokeCertificate` | Revoca un certificado (solo administradores) |
| `getCertificate` / `getTotalCertificates` | Consultas de lectura |

## Stack

| Capa | Tecnología |
|---|---|
| Frontend | Flutter / Dart (web, Android, iOS, escritorio) |
| Backend y datos | Supabase (PostgreSQL, Storage), Firebase (Firestore, Auth, Storage) |
| Blockchain | Solidity 0.8, Polygon, web3dart, Hardhat |
| Documentos | `pdf`, `qr_flutter`, `csv` |
| Despliegue | Docker + Nginx |

## Cómo ejecutarlo

**Requisitos:** Flutter SDK 3.1+, Node.js 16+ (solo para los contratos), cuentas de Supabase y Firebase.

```bash
git clone https://github.com/Andres4532/Certiblok-certificados-blockchain.git
cd Certiblok-certificados-blockchain

flutter pub get
npm install          # dependencias de Hardhat (contratos)

flutter run -d chrome
```

Con Docker:

```bash
docker compose up --build
```

La configuración completa (Supabase, Firebase, wallet y despliegue del contrato) está en la [guía de instalación](docs/instalacion/GUIA_INSTALACION_COMPLETA.md).

## Estructura del repositorio

```
lib/
├── screens/        # Pantallas por rol: admin, emisor, student, institution, public...
├── services/       # Supabase, blockchain (web3dart) y adaptadores
├── models/         # Modelos de datos
└── widgets/        # Componentes reutilizables
contracts/          # Contrato Solidity (CertificateRegistry)
database/           # Scripts SQL de Supabase (migraciones, políticas de Storage, consultas)
docs/
├── instalacion/    # Instalación y configuración
├── blockchain/     # Wallet, red Polygon y despliegue del contrato
├── docker/         # Despliegue con Docker
├── proyecto/       # Documentación del proyecto de grado
└── diagramas/      # Modelo de base de datos
scripts/            # Scripts de Docker, pruebas de estrés y desarrollo
```

## Autor

[@Andres4532](https://github.com/Andres4532)
