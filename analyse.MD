## ERD

![ERD](stermodel.png)

## Bronanalyse

| Column           | Source                                                             | SCD Type |
|------------------|--------------------------------------------------------------------|----------|
| rain_type        | WeatherHistoriek                                                   | 1        |
| season_name      | treasure_log.log_time, treasure.city_id -> city.latitude/longitude | 1        |
| day              | treasure_log.log_time                                              | 1        |
| week             | treasure_log.log_time                                              | 1        |
| month            | treasure_log.log_time                                              | 1        |
| year             | treasure_log.log_time                                              | 1        |
| quarter          | treasure_log.log_time                                              | 1        |
| stage_amount     | treasure.id -> treasure_stages.treasure_id -> COUNT(stages_id)     | 1        |
| difficulty       | treasure.difficulty                                                | 1        |
| terrain          | treasure.terrain                                                   | 1        |
| first_name       | user_table.first_name                                              | 1        |
| last_name        | user_table.last_name                                               | 1        |
| street           | user_table.street                                                  | 2        |
| city             | user_table.city_city_id -> city.city_name                          | 2        |
| country          | user_table.city_city_id -> city.city_id -> city.country_code       | 2        |
| dedicator        | treasure.owner_id                                                  | 2        |
| user_id          | user_table.id                                                      | 1        |
| experience_level | treasure_log.hunter_id -> COUNT(hunter_id)                         | 2        |
| eff_date         |                                                                    | 2        |
| end_date         |                                                                    | 2        |
| cur_flag         |                                                                    | 2        |
| treasure_id      | treasure.id                                                        | 1        |
| duration         | treasure_log.session_start, treasure_log.log_time                  | 1        |
| creation_date    | treasure_log.log_time                                              | 1        |

## Extra analyse vragen S1

## Extra analyse vragen S2

## vragen
struct voor nested voor mongo db?