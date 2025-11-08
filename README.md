# Chat System
A scalable chat backend built with **Ruby on Rails**, **MySQL**, **Redis**, **Elasticsearch**, **Sidekiq**, and **Docker**.

## Architecture
![alt text](architecture.png)

## ⚙️ API Endpoints
Base Path: `http://localhost:3000/api/v1`

### Aplication Endpoints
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
| `GET`  | `/applications/{token}/chats/{number}/messages/search?query={word}` | Search messages in a chat (via Elasticsearch) |


* Create a MY SQL container
`docker run -p 3316:3306 --name chat_system -e MYSQL_ROOT_PASSWORD=root -e MYSQL_DATABASE=chat_system_db -d mysql`

* Create an Elastic Search container
`docker run -d --name elasticsearch -p 9200:9200 -e "discovery.type=single-node" -e "xpack.security.enabled=false" docker.elastic.co/elasticsearch/elasticsearch:8.11.0`

* Create redis container
`docker run -d --name redis -p 6379:6379 redis`
---------------------

* Indexing current messages in the db to the Elastic Search manually
`rails elasticsearch:index_messages`

* Update chats_count and messages_count manually 
`rails counts:update`

* Starting the Workers to do their jobs 
`bundle exec sidekiq`

* To show the content of the elastic search (index is messages)
http://localhost:9200/messages/_search?pretty

* To delete all the conent of an Elastic Search Index (named messages) 
curl -X DELETE "http://localhost:9200/messages"
