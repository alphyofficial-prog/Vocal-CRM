#!/bin/sh
TOKEN=REPLACE_WITH_NOCODB_API_TOKEN
BASE="pgqxbx0f2x4t15y"
API="http://nocodb:8080/api/v2/meta/bases/$BASE/tables"

post() {
  echo "=== Создаю таблицу: $1 ==="
  curl -s -X POST -H "xc-token: $TOKEN" -H "Content-Type: application/json" "$API" -d "$2"
  echo ""
  echo ""
}

# 1. Clients
post "Clients" '{
  "table_name":"Clients","title":"Clients","columns":[
    {"title":"name","uidt":"SingleLineText"},
    {"title":"tg_id","uidt":"SingleLineText"},
    {"title":"tg_username","uidt":"SingleLineText"},
    {"title":"status","uidt":"SingleSelect","colOptions":{"options":[{"title":"waitlist"},{"title":"active"},{"title":"paused"},{"title":"churned"}]}},
    {"title":"segment","uidt":"SingleSelect","colOptions":{"options":[{"title":"new"},{"title":"old"}]}},
    {"title":"source","uidt":"SingleSelect","colOptions":{"options":[{"title":"referral"},{"title":"instagram"},{"title":"other"}]}},
    {"title":"current_rate","uidt":"Number"},
    {"title":"created_at","uidt":"DateTime"},
    {"title":"took_course","uidt":"Checkbox"},
    {"title":"boosty_sub","uidt":"Checkbox"},
    {"title":"cancel_count","uidt":"Number"},
    {"title":"flexible","uidt":"Checkbox"},
    {"title":"priority_score","uidt":"Number"},
    {"title":"notes","uidt":"LongText"}
  ]}'

# 2. Products
post "Products" '{
  "table_name":"Products","title":"Products","columns":[
    {"title":"title","uidt":"SingleLineText"},
    {"title":"type","uidt":"SingleSelect","colOptions":{"options":[{"title":"course"},{"title":"boosty"},{"title":"masterclass"}]}},
    {"title":"price","uidt":"Number"},
    {"title":"active","uidt":"Checkbox"}
  ]}'

# 3. Waitlist
post "Waitlist" '{
  "table_name":"Waitlist","title":"Waitlist","columns":[
    {"title":"joined_at","uidt":"DateTime"},
    {"title":"desired_slots","uidt":"LongText"},
    {"title":"offer_status","uidt":"SingleSelect","colOptions":{"options":[{"title":"none"},{"title":"sent"},{"title":"accepted"},{"title":"declined"},{"title":"expired"}]}},
    {"title":"offer_deadline","uidt":"DateTime"}
  ]}'

# 4. Payments
post "Payments" '{
  "table_name":"Payments","title":"Payments","columns":[
    {"title":"amount","uidt":"Number"},
    {"title":"type","uidt":"SingleSelect","colOptions":{"options":[{"title":"prepayment"},{"title":"full"}]}},
    {"title":"status","uidt":"SingleSelect","colOptions":{"options":[{"title":"pending"},{"title":"paid"},{"title":"refunded"}]}},
    {"title":"paid_at","uidt":"DateTime"}
  ]}'

# 5. Pricing_config
post "Pricing_config" '{
  "table_name":"Pricing_config","title":"Pricing_config","columns":[
    {"title":"base_price_new","uidt":"Number"},
    {"title":"target_price_new","uidt":"Number"},
    {"title":"inflation_rate","uidt":"Decimal"},
    {"title":"load_threshold_high","uidt":"Decimal"},
    {"title":"load_threshold_full","uidt":"Decimal"},
    {"title":"max_index_step","uidt":"Decimal"}
  ]}'

echo "=== ГОТОВО ==="
