# Chat System
A scalable chat backend built with **Ruby on Rails**, **MySQL**, **Redis**, **Elasticsearch**, **Sidekiq**, and **Docker**.

## Architecture
![alt text](architecture.png)


## 🚀 Getting Started

### Prerequisites
- Docker
- Docker Compose

### Instructions of running the application: 
1. Clone the repository
```bash
git clone 
cd chat-system
```
2. Start all services
```bash
docker-compose up -d
```
3. Wait for services to initialize (about 30 seconds)

4. **First time setup only** - Create the database tables
```bash
docker exec -it rails_app rails db:setup
```
> **Note:** Run this command only once when setting up the database for the first time.

5. Verify services are running
```bash
docker-compose ps
```
6. The API will be available at `http://localhost:3000/api/v1`

### 📸 Screenshots of the app can be found [here](images/)

## 📝 Example Usage

### Create an Application
```bash
curl -X POST http://localhost:3000/api/v1/applications \
  -H "Content-Type: application/json" \
  -d '{"name": "My Chat App"}'
```

### Create a Chat
```bash
curl -X POST http://localhost:3000/api/v1/applications/{token}/chats \
  -H "Content-Type: application/json"
```

### Send a Message
```bash
curl -X POST http://localhost:3000/api/v1/applications/{token}/chats/1/messages \
  -H "Content-Type: application/json" \
  -d '{"message": {"body": "Hello World!"}}'
```

### Search Messages
```bash
curl "http://localhost:3000/api/v1/applications/{token}/chats/1/messages/search?q=Hello"
```


## ⚙️ API Endpoints
Base Path: `http://localhost:3000/api/v1`

### Application Endpoints
| Method | Endpoint | Description |
|---------|-----------|-------------|
| `POST` | `/applications` | Create a new application |
| `GET`  | `/applications/{token}` | Get a specific application by token |

### Chat Endpoints
| Method | Endpoint | Description |
|---------|-----------|-------------|
| `POST` | `/applications/{token}/chats` | Create a new chat |
| `GET`  | `/applications/{token}/chats` | List all chats for an application |
| `GET`  | `/applications/{token}/chats/{number}` | Show specific chat details |

### Message Endpoints
| Method | Endpoint | Description |
|---------|-----------|-------------|
| `POST` | `/applications/{token}/chats/{number}/messages` | Create a new message |
| `GET`  | `/applications/{token}/chats/{number}/messages` | List all messages in a chat |
| `GET`  | `/applications/{token}/chats/{number}/messages/{number}` | Show specific message details |
| `GET`  | `/applications/{token}/chats/{number}/messages/search?q={word}` | Search messages in a chat (via Elasticsearch) |