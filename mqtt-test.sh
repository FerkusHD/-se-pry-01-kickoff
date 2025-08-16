BROKER="localhost"
PORT="1883"
TOPIC1="casa/habitacion1"
TOPIC2="casa/habitacion2"
MESSAGE="TEMP: 20C"

echo "=== Suscribiendo al tópico: $TOPIC ==="
mosquitto_sub -h $BROKER -p $PORT -t $TOPIC1 -v &
SUB_PID=$!

sleep 2

echo "=== Publicando mensaje ==="
mosquitto_pub -h $BROKER -p $PORT  -t $TOPIC1 -m "$MESSAGE"

sleep 2

echo "=== Terminando proceso de suscripción ==="
kill $SUB_PID
