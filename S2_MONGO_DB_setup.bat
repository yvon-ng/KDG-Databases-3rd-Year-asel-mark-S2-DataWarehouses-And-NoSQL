@echo off
:: MongoDB Sharded Cluster Setup: 3 Shards, 2 Nodes Each, 1 Config Server, No Arbiters

:: Start Config Server (1 node)
start "Config Server" mongod --configsvr --replSet configReplSet --port 27019 --dbpath "D:\MyFolder\iskool\DP\FS_02_asel-mark\mongodb\config"

timeout /t 30

:: Init Config Server RS
mongosh --port 27019 --eval "rs.initiate({ _id: 'configReplSet', configsvr: true, members: [{_id:0, host:'localhost:27019'}] })"

:: Start Shard1 (2 nodes)
start "Shard1 Node1" mongod --shardsvr --replSet shard1ReplSet --port 27101 --dbpath "D:\MyFolder\iskool\DP\FS_02_asel-mark\mongodb\shard1\node1"
start "Shard1 Node2" mongod --shardsvr --replSet shard1ReplSet --port 27102 --dbpath "D:\MyFolder\iskool\DP\FS_02_asel-mark\mongodb\shard1\node2"

timeout /t 30

mongosh --port 27101 --eval "rs.initiate({ _id:'shard1ReplSet', members:[ {_id:0, host:'localhost:27101'}, {_id:1, host:'localhost:27102'} ] })"

:: Start Shard2 (2 nodes)
start "Shard2 Node1" mongod --shardsvr --replSet shard2ReplSet --port 27201 --dbpath "D:\MyFolder\iskool\DP\FS_02_asel-mark\mongodb\shard2\node1"
start "Shard2 Node2" mongod --shardsvr --replSet shard2ReplSet --port 27202 --dbpath "D:\MyFolder\iskool\DP\FS_02_asel-mark\mongodb\shard2\node2"

timeout /t 30

mongosh --port 27201 --eval "rs.initiate({ _id:'shard2ReplSet', members:[ {_id:0, host:'localhost:27201'}, {_id:1, host:'localhost:27202'} ] })"

:: Start Shard3 (2 nodes)
start "Shard3 Node1" mongod --shardsvr --replSet shard3ReplSet --port 27301 --dbpath "D:\MyFolder\iskool\DP\FS_02_asel-mark\mongodb\shard3\node1"
start "Shard3 Node2" mongod --shardsvr --replSet shard3ReplSet --port 27302 --dbpath "D:\MyFolder\iskool\DP\FS_02_asel-mark\mongodb\shard3\node2"

timeout /t 30

mongosh --port 27301 --eval "rs.initiate({ _id:'shard3ReplSet', members:[ {_id:0, host:'localhost:27301'}, {_id:1, host:'localhost:27302'} ] })"

:: Start Mongos Router
start "Mongos Router" mongos --configdb configReplSet/localhost:27019 --port 27017

timeout /t 30

:: Set smaller chunk size (8 MB) via mongos
mongosh --port 27017 --eval "use config; db.settings.update({ _id: 'chunksize' }, { $set: { value: 2 } }, { upsert: true }); print('Chunk size set to 8 MB');"


:: Connect to Mongos and Add Shards
mongosh --port 27017 --eval "sh.addShard('shard1ReplSet/localhost:27101,localhost:27102'); sh.addShard('shard2ReplSet/localhost:27201,localhost:27202'); sh.addShard('shard3ReplSet/localhost:27301,localhost:27302'); sh.enableSharding('CatchEm'); sh.shardCollection('CatchEm.Treasures', {'city.city_name': 1, 'id': 1})"


:: Pre-split chunks
mongosh --port 27017 --eval "sh.splitAt('CatchEm.Treasures', {'city.city_name':'A','id':0}); sh.splitAt('CatchEm.Treasures', {'city.city_name':'D','id':0}); sh.splitAt('CatchEm.Treasures', {'city.city_name':'H','id':0}); sh.splitAt('CatchEm.Treasures', {'city.city_name':'M','id':0}); sh.splitAt('CatchEm.Treasures', {'city.city_name':'S','id':0}); print('Chunks pre-split');"

:: Show shard and chunk distribution
mongosh --port 27017 --eval "db.Treasures.getShardDistribution(); print('Shard distribution displayed');"


echo ==================================================
echo MongoDB 3-Shard Cluster Setup And Import Complete
echo ==================================================

:: wait for keypress (then shutdown)
echo Shut Down MongoDB Processes?
pause

:: shut down all MongoDB instances

echo ==================================================
echo Shutting down MongoDB processes...
echo ==================================================

:: Kill mongosh and mongoimport if still running (optional cleanup)
taskkill /IM mongosh.exe /F >nul 2>&1
taskkill /IM mongoimport.exe /F >nul 2>&1

:: Shutdown mongod and mongos servers gracefully
mongosh --port 27017 --eval "db.adminCommand({shutdown: 1})" >nul 2>&1
mongosh --port 27019 --eval "db.adminCommand({shutdown: 1})" >nul 2>&1
mongosh --port 27101 --eval "db.adminCommand({shutdown: 1})" >nul 2>&1
mongosh --port 27102 --eval "db.adminCommand({shutdown: 1})" >nul 2>&1
mongosh --port 27201 --eval "db.adminCommand({shutdown: 1})" >nul 2>&1
mongosh --port 27202 --eval "db.adminCommand({shutdown: 1})" >nul 2>&1
mongosh --port 27301 --eval "db.adminCommand({shutdown: 1})" >nul 2>&1
mongosh --port 27302 --eval "db.adminCommand({shutdown: 1})" >nul 2>&1

timeout /t 3 >nul

:: Close any remaining command windows forcefully (as a fallback)
taskkill /FI "WINDOWTITLE eq Config Server*" /F >nul 2>&1
taskkill /FI "WINDOWTITLE eq Shard1 Node1*" /F >nul 2>&1
taskkill /FI "WINDOWTITLE eq Shard1 Node2*" /F >nul 2>&1
taskkill /FI "WINDOWTITLE eq Shard2 Node1*" /F >nul 2>&1
taskkill /FI "WINDOWTITLE eq Shard2 Node2*" /F >nul 2>&1
taskkill /FI "WINDOWTITLE eq Shard3 Node1*" /F >nul 2>&1
taskkill /FI "WINDOWTITLE eq Shard3 Node2*" /F >nul 2>&1
taskkill /FI "WINDOWTITLE eq Mongos Router*" /F >nul 2>&1

echo All MongoDB nodes have been closed.
exit

:: sh.status()
:: db.Treasures.getShardDistribution()