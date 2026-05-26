# Jamtaba - NINJAM Server

[**Español**](#español) | [**English**](#english) | [**Deutsch**](#deutsch)

---

## Español

### 📋 Descripción del Proyecto

Jamtaba es un servidor de colaboración musical basado en NINJAM que permite a múltiples músicos conectarse y tocar juntos en tiempo real a través de Internet. El servidor facilita la comunicación de audio entre clientes NINJAM distribuidos, sincronizando sesiones de jamming musical.

### 🚀 Características Principales

- **Colaboración en Tiempo Real**: Múltiples músicos tocando simultáneamente
- **Bajo Latencia**: Optimizado para sesiones de jamming musical
- **Multiplataforma**: Compatible con Linux, macOS y Windows
- **Basado en Docker**: Despliegue rápido y sencillo con Docker Compose
- **Configuración Flexible**: Fácil personalización mediante archivos de configuración

### 📦 Requerimientos

- Docker y Docker Compose
- Puerto 2049 disponible (protocolo NINJAM)
- Conexión a Internet estable

### 🔧 Instalación y Uso

#### 1. Preparación del Servidor

```bash
# Clonar o descargar el repositorio
git clone <repository-url>
cd jamtaba

# Verificar que Docker está instalado
docker --version
docker-compose --version
```

#### 2. Construcción de la Imagen Docker

```bash
# Construir la imagen del servidor
docker-compose build
```

#### 3. Configuración del Servidor

Editar el archivo de configuración `example.cfg` en `nimjam/ninjam/server/`:

```ini
# Ejemplo de configuración básica
[NINJAM]
port=2049
max_users=32
bpm=120
beatlen=4
server_name="Mi Servidor Jamtaba"
```

Parámetros principales:
- `port`: Puerto de escucha (default: 2049)
- `max_users`: Número máximo de usuarios simultáneos (default: 32)
- `bpm`: Tempo en bombas por minuto (default: 120)
- `beatlen`: Longitud del compás (default: 4)
- `server_name`: Nombre visible del servidor

#### 4. Iniciar el Servidor

```bash
# Iniciar el servidor con Docker Compose
docker-compose up -d

# Ver logs del servidor
docker-compose logs -f jamtaba

# Detener el servidor
docker-compose down
```

#### 5. Verificar Estado del Servidor

```bash
# Verificar que el puerto 2049 está escuchando
netstat -an | grep 2049
# o
ss -tuln | grep 2049

# Ver contenedores en ejecución
docker ps
```

### 🎵 Uso del Servidor

#### Conectarse como Cliente

1. **Descargar Cliente NINJAM**: Instalar un cliente NINJAM compatible (Reaper, Client NINJAM oficial, etc.)

2. **Configurar Conexión**:
   - Dirección del servidor: Dirección IP o hostname del servidor
   - Puerto: 2049
   - Nick de usuario: Tu nombre artístico
   - Contraseña (si es requerida)

3. **Conectarse**: Pulsar "Connect" o "Conectar" en el cliente

4. **Comenzar a Tocar**: 
   - Monitorear el tempo mostrado en el servidor
   - A través del audio capturado por tu interfaz
   - Escuchar a los demás músicos conectados

#### Configuración de Audio

- Configurar entrada de audio en tu interfaz
- Ajustar niveles de ganancia
- Seleccionar dispositivo de salida de audio
- Verificar latencia local (más baja es mejor)

### 📊 Monitoreo del Servidor

El servidor registra información de:
- Conexiones de clientes
- Sesiones de jamming activas
- Estadísticas de red
- Errores y eventos importantes

Ver logs en tiempo real:
```bash
docker-compose logs -f --tail 100
```

### 🔐 Seguridad

- Cambiar la contraseña del servidor en `example.cfg` si es necesario
- Usar firewall para restringir acceso al puerto 2049
- Mantener Docker y dependencias actualizadas

### 🆘 Solución de Problemas

| Problema | Solución |
|----------|----------|
| No puedo conectar | Verificar puerto 2049 abierto, firewall configurado |
| Audio entrecortado | Reducir número de usuarios, mejorar conexión de red |
| Servidor no inicia | Revisar logs, verificar configuración en `example.cfg` |
| Puerto ya en uso | Cambiar puerto en configuración o liberar puerto actual |

### 📚 Recursos Adicionales

- [NINJAM Oficial](https://www.ninjam.com)
- [Documentación NINJAM](https://www.ninjam.com/help.html)

---

## English

### 📋 Project Description

Jamtaba is a music collaboration server based on NINJAM that allows multiple musicians to connect and play together in real-time over the Internet. The server facilitates audio communication between distributed NINJAM clients, synchronizing musical jamming sessions.

### 🚀 Main Features

- **Real-Time Collaboration**: Multiple musicians playing simultaneously
- **Low Latency**: Optimized for musical jamming sessions
- **Cross-Platform**: Compatible with Linux, macOS, and Windows
- **Docker-Based**: Quick and easy deployment with Docker Compose
- **Flexible Configuration**: Easy customization through configuration files

### 📦 Requirements

- Docker and Docker Compose
- Port 2049 available (NINJAM protocol)
- Stable Internet connection

### 🔧 Installation and Usage

#### 1. Server Preparation

```bash
# Clone or download the repository
git clone <repository-url>
cd jamtaba

# Verify Docker is installed
docker --version
docker-compose --version
```

#### 2. Build Docker Image

```bash
# Build the server image
docker-compose build
```

#### 3. Server Configuration

Edit the configuration file `example.cfg` in `nimjam/ninjam/server/`:

```ini
# Basic configuration example
[NINJAM]
port=2049
max_users=32
bpm=120
beatlen=4
server_name="My Jamtaba Server"
```

Main parameters:
- `port`: Listening port (default: 2049)
- `max_users`: Maximum number of simultaneous users (default: 32)
- `bpm`: Tempo in beats per minute (default: 120)
- `beatlen`: Beat length (default: 4)
- `server_name`: Visible server name

#### 4. Start the Server

```bash
# Start the server with Docker Compose
docker-compose up -d

# View server logs
docker-compose logs -f jamtaba

# Stop the server
docker-compose down
```

#### 5. Verify Server Status

```bash
# Verify that port 2049 is listening
netstat -an | grep 2049
# or
ss -tuln | grep 2049

# View running containers
docker ps
```

### 🎵 Server Usage

#### Connecting as a Client

1. **Download NINJAM Client**: Install a compatible NINJAM client (Reaper, official NINJAM Client, etc.)

2. **Configure Connection**:
   - Server address: Server IP address or hostname
   - Port: 2049
   - Username: Your artist name
   - Password (if required)

3. **Connect**: Click "Connect" button in the client

4. **Start Playing**:
   - Monitor the tempo displayed on the server
   - Play audio through your interface
   - Listen to other connected musicians

#### Audio Configuration

- Configure audio input on your interface
- Adjust gain levels
- Select audio output device
- Check local latency (lower is better)

### 📊 Server Monitoring

The server logs information about:
- Client connections
- Active jamming sessions
- Network statistics
- Errors and important events

View logs in real-time:
```bash
docker-compose logs -f --tail 100
```

### 🔐 Security

- Change server password in `example.cfg` if necessary
- Use firewall to restrict access to port 2049
- Keep Docker and dependencies updated

### 🆘 Troubleshooting

| Problem | Solution |
|---------|----------|
| Cannot connect | Verify port 2049 is open, firewall configured |
| Choppy audio | Reduce number of users, improve network connection |
| Server won't start | Check logs, verify `example.cfg` configuration |
| Port already in use | Change port in configuration or free current port |

### 📚 Additional Resources

- [NINJAM Official](https://www.ninjam.com)
- [NINJAM Documentation](https://www.ninjam.com/help.html)

---

## Deutsch

### 📋 Projektbeschreibung

Jamtaba ist ein Musik-Kollaborationsserver basierend auf NINJAM, der es mehreren Musikern ermöglicht, sich in Echtzeit über das Internet zu verbinden und gemeinsam zu spielen. Der Server erleichtert die Audiokommunikation zwischen verteilten NINJAM-Clients und synchronisiert Musiksitzungen.

### 🚀 Hauptmerkmale

- **Echtzeitkolaboration**: Mehrere Musiker spielen gleichzeitig
- **Niedrige Latenz**: Optimiert für Musiksitzungen
- **Plattformübergreifend**: Kompatibel mit Linux, macOS und Windows
- **Docker-basiert**: Schnelle und einfache Bereitstellung mit Docker Compose
- **Flexible Konfiguration**: Einfache Anpassung durch Konfigurationsdateien

### 📦 Anforderungen

- Docker und Docker Compose
- Port 2049 verfügbar (NINJAM-Protokoll)
- Stabile Internetverbindung

### 🔧 Installation und Verwendung

#### 1. Servervorbereitung

```bash
# Repository klonen oder herunterladen
git clone <repository-url>
cd jamtaba

# Überprüfen Sie, dass Docker installiert ist
docker --version
docker-compose --version
```

#### 2. Docker-Image erstellen

```bash
# Server-Image erstellen
docker-compose build
```

#### 3. Serverkonfiguration

Bearbeiten Sie die Konfigurationsdatei `example.cfg` in `nimjam/ninjam/server/`:

```ini
# Grundlegende Konfigurationsbeispiel
[NINJAM]
port=2049
max_users=32
bpm=120
beatlen=4
server_name="Mein Jamtaba-Server"
```

Hauptparameter:
- `port`: Listening-Port (Standard: 2049)
- `max_users`: Maximale Anzahl gleichzeitiger Benutzer (Standard: 32)
- `bpm`: Tempo in Schlägen pro Minute (Standard: 120)
- `beatlen`: Schlaglänge (Standard: 4)
- `server_name`: Sichtbarer Servername

#### 4. Server starten

```bash
# Starten Sie den Server mit Docker Compose
docker-compose up -d

# Zeigen Sie Serverprotokolle an
docker-compose logs -f jamtaba

# Beenden Sie den Server
docker-compose down
```

#### 5. Serverstatus überprüfen

```bash
# Überprüfen Sie, dass Port 2049 abhört
netstat -an | grep 2049
# oder
ss -tuln | grep 2049

# Zeigen Sie laufende Container an
docker ps
```

### 🎵 Servernutzung

#### Als Client verbinden

1. **NINJAM-Client herunterladen**: Installieren Sie einen kompatiblen NINJAM-Client (Reaper, offizieller NINJAM-Client usw.)

2. **Verbindung konfigurieren**:
   - Serveradresse: Server-IP-Adresse oder Hostname
   - Port: 2049
   - Benutzername: Ihr Künstlername
   - Passwort (falls erforderlich)

3. **Verbinden**: Klicken Sie auf die Schaltfläche "Verbinden" im Client

4. **Anfangen zu spielen**:
   - Überwachen Sie das im Server angezeigten Tempo
   - Spielen Sie Audio über Ihre Schnittstelle
   - Hören Sie anderen verbundenen Musikern zu

#### Audiokonfiguration

- Konfigurieren Sie die Audioeingabe an Ihrer Schnittstelle
- Passen Sie die Verstärkungspegel an
- Wählen Sie das Audioausgabegerät
- Überprüfen Sie die lokale Latenz (je niedriger desto besser)

### 📊 Serverüberwachung

Der Server protokolliert Informationen zu:
- Client-Verbindungen
- Aktiven Musiksitzungen
- Netzwerkstatistiken
- Fehlern und wichtigen Ereignissen

Zeigen Sie Protokolle in Echtzeit an:
```bash
docker-compose logs -f --tail 100
```

### 🔐 Sicherheit

- Ändern Sie das Serverpasswort in `example.cfg` falls erforderlich
- Verwenden Sie eine Firewall, um den Zugriff auf Port 2049 zu beschränken
- Halten Sie Docker und Abhängigkeiten aktualisiert

### 🆘 Fehlerbehebung

| Problem | Lösung |
|---------|--------|
| Kann nicht verbinden | Überprüfen Sie, ob Port 2049 offen ist, Firewall konfiguriert |
| Unterbrochenes Audio | Reduzieren Sie die Anzahl der Benutzer, verbessern Sie Netzwerkverbindung |
| Server startet nicht | Überprüfen Sie Protokolle, überprüfen Sie die Konfiguration in `example.cfg` |
| Port wird bereits verwendet | Ändern Sie den Port in der Konfiguration oder geben Sie den aktuellen Port frei |

### 📚 Zusätzliche Ressourcen

- [NINJAM Offiziell](https://www.ninjam.com)
- [NINJAM-Dokumentation](https://www.ninjam.com/help.html)

---

## 📄 Licencia / License / Lizenz

See LICENSE file for NINJAM license information.

---

**Última actualización / Last updated / Zuletzt aktualisiert**: Mayo 2026 / May 2026 / Mai 2026

