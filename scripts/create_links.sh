#!/bin/sh
TOKEN=REPLACE_WITH_NOCODB_API_TOKEN
CLIENTS="mkvchrut8qy96cx"
SLOTS="mvyg98tov1cc5xi"
PAYMENTS="m4wwfelhqpnovba"

link() {
  echo "=== Связь в таблице $1 -> поле '$2' ==="
  curl -s -X POST -H "xc-token: $TOKEN" -H "Content-Type: application/json" \
    "http://nocodb:8080/api/v2/meta/tables/$1/columns" \
    -d "{\"title\":\"$2\",\"uidt\":\"Links\",\"parentId\":\"$1\",\"childId\":\"$3\",\"type\":\"mm\"}"
  echo ""
  echo ""
}

# Slots -> Clients (кто записан на слот)
link "$SLOTS" "client" "$CLIENTS"

# Payments -> Clients (кто платит)
link "$PAYMENTS" "client" "$CLIENTS"

# Payments -> Slots (за какой слот платёж)
link "$PAYMENTS" "slot" "$SLOTS"

echo "=== ГОТОВО ==="
