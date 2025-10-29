import json
import random
import time
import datetime
from kafka import KafkaProducer

broker_address = "localhost:9092"
topic = "catchem-events"

measurement_types = ['HARTSLAG', 'ZWEETNIVEAU', 'GELUID']

speed_ms = 500

def random_location():
    x = round(random.uniform(0, 100), 2)
    y = round(random.uniform(0, 100), 2)
    return {"x": x, "y": y}


class Event:
    def __init__(self, quest_id, stage_id, timestamp, location, measurement_type, value):
        self.quest_id = quest_id
        self.stage_id = stage_id
        self.timestamp = timestamp
        self.location = location
        self.measurement_type = measurement_type
        self.value = value


# Functie om een event te genereren
def generate_event():
    quest_id = random.randint(1, 10)
    stage_id = random.randint(1, 5)
    timestamp = str(datetime.datetime.now())
    location = random_location()
    measurement_type = random.choice(measurement_types)

    # Meetwaarde afhankelijk van type
    if measurement_type == 'HARTSLAG':
        value = int(random.gauss(80, 10))  # gemiddelde hartslag 80 bpm
    elif measurement_type == 'ZWEETNIVEAU':
        value = round(random.uniform(0, 1), 2)  # 0.0 - 1.0
    else:  # GELUID
        value = round(random.gauss(50, 10), 1)  # decibel

    return Event(quest_id, stage_id, timestamp, location, measurement_type, value)


# KafkaProducer aanmaken
producer = KafkaProducer(
    bootstrap_servers=broker_address,
    key_serializer=str.encode,
    value_serializer=lambda x: json.dumps(x).encode('utf-8')
)

# Oneindige loop om events te genereren
while True:
    event = generate_event()
    producer.send(topic, key=str(event.quest_id), value=event.__dict__)
    producer.flush()
    print(f"Event verzonden: {event.__dict__}")
    time.sleep(speed_ms / 1000)
