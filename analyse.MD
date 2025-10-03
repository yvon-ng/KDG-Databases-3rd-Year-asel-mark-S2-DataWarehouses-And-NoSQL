## ERD

![ERD](Stermodel.png)

## Bronanalyse 

| Column       | Source                                                             | SCD Type |
|--------------|--------------------------------------------------------------------|----------|
| rain_type    | WeatherHistoriek                                                   | 1        |
| season_name  | treasure_log.log_time, treasure.city_id -> city.latitude/longitude | 1        |
| day          | treasure_log.log_time                                              | 1        |
| week         | treasure_log.log_time                                              | 1        |
| month        | treasure_log.log_time                                              | 1        |
| year         | treasure_log.log_time                                              | 1        |




