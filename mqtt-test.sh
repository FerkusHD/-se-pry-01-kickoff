BROKER="localhost"
TOPIC="test/topic"
MESSAGE="Prueba 1"

echo "=== Suscribiendo al tópico: $TOPIC ==="
mosquitto_sub -h $BROKER -t $TOPIC -v &
SUB_PID=$!

sleep 2

echo "=== Publicando mensaje ==="
mosquitto_pub -h $BROKER -t $TOPIC -m "$MESSAGE"

sleep 2

echo "=== Terminando proceso de suscripción ==="
kill $SUB_PID
