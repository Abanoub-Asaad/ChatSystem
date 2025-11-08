## Commands for learning 

### Rebuild docker After Code Changes

```bash
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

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
