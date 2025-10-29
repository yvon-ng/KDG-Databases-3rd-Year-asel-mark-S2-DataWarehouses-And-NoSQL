echo ==================================================
echo Importing JSON files to MongoDB
echo ==================================================

:: Import JSON Files (--jsonArray)
echo Importing JSON files...
for %%f in (D:\MyFolder\iskool\DP\FS_02_asel-mark\output\dimTreasure\part-*.json) do (
    mongoimport --host localhost --port 27017 --db CatchEm --collection Treasures --file "%%f"
)

echo ==================================================
echo Done importing JSON files to MongoDB
echo ==================================================

pause
exit

:: todo shardkey tonen tonen, of shard werken en distributie