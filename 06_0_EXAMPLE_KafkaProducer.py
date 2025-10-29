import json
import random
import time
import datetime

from kafka import KafkaProducer

# Broker en topic instellen
# Waar kafka draait
broker_address = "localhost:9092"

# Naam van topic waar je berichten naartoe stuurt
topic = "demo"

# Object dat één bericht vertegenwoordigt
class Event:
    def __init__(self, event_time, word, count ):
        self.event_time = event_time
        self.word = word
        self.count = count

# Functie om een bericht te genereren
def generate_event(event_time):
    count = int(random.gauss(16, 4))
    word = random.choice(['spark', 'hadoop', 'cassandra', 'kafka', 'python', 'scala'])
    return Event(event_time, word, count)

# KafkaProducer aanmaken
producer = KafkaProducer(
    bootstrap_servers=broker_address,
    key_serializer=str.encode,
    value_serializer=lambda x: json.dumps(x).encode('utf-8'))

# Berichten verzenden in een loop
while True:
    message = generate_event(str(datetime.datetime.now()))
    producer.send(topic, key=str(message.word), value=message.__dict__)
    producer.flush()
    time.sleep(1)
