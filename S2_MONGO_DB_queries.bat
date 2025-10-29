mongosh --port 27017

use CatchEm

:: get all treasures in SM City (Philippines)
db["Treasures"].find({ "city.city_name": "SM City"})

:: get all treasures from London with difficulty 2
db["Treasures"].find({ "city.city_name": "London", "difficulty": 2})

:: get all treasures from USA
db["Treasures"].find({ "country": "United States of America"})

:: get all treasures from Thailand with more than 1 stage stages
db["Treasures"].find({ "country": "Thailand", "stages.1": { $exists: true } })
db["Treasures"].find({ "country": "Thailand", $where: "this.stages.length > 1"})

::get the city with the most treasures
db["Treasures"].aggregate( [{$group: { _id: "$city.city_name", count: { $sum: 1 } } }, { $sort: { count: -1 } }, { $limit: 1 } ])
