mongod --dbpath D:\MyFolder\iskool\DP\FS_02_asel-mark\mongodb
mongosh

use CatchEm
db.createCollection("Treasures")

:: mongoimport --db CatchEm --collection Treasures --file "C:\data\treasures.json" --jsonArray

for %f in (D:\MyFolder\iskool\DP\FS_02_asel-mark\output\dimTreasure\part-*.json) do mongoimport ^ --db CatchEm ^ --collection Treasures ^ --file "%f"

mongod --configsvr --replSet configReplSet --port 27019 --dbpath D:\MyFolder\iskool\DP\FS_02_asel-mark\mongodb\config

rs.initiate({
  _id: "configReplSet",
  configsvr: true,
  members: [
    {_id: 0, host: "localhost:27019"}
  ]
})

mongod --shardsvr --replSet shard1ReplSet --port 27018 --dbpath D:\MyFolder\iskool\DP\FS_02_asel-mark\mongodb\shard1

rs.initiate({
  _id: "shard1ReplSet",
  members: [
    {_id: 0, host: "localhost:27018"}
  ]
})

mongod --shardsvr --replSet shard2ReplSet --port 27020 --dbpath D:\MyFolder\iskool\DP\FS_02_asel-mark\mongodb\shard2

rs.initiate({
  _id: "shard2ReplSet",
  members: [
    {_id: 0, host: "localhost:27020"}
  ]
})

mongos --configdb configReplSet/localhost:27019 --port 27017
mongosh --port 27017

:: sh.addShard("shard1ReplSet/shard1a:27018",shard1b:27018)
sh.addShard("shard1ReplSet/localhost:27018")
sh.addShard("shard2ReplSet/localhost:27020")


sh.enableSharding("CatchEm")
sh.shardCollection("CatchEm.Treasures", {id: 1})