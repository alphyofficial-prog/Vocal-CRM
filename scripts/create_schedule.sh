
TOKEN=REPLACE_WITH_NOCODB_API_TOKEN

BASE="pgqxbx0f2x4t15y"
docker run --rm --network vocal-crm_crm_net curlimages/curl:latest -s -X POST \

  -H "xc-token: $TOKEN" -H "Content-Type: application/json" \

  http://nocodb:8080/api/v2/meta/bases/$BASE/tables \

  -d '{

    "title": "Schedule_config",

    "columns": [

      {"title": "day_of_week", "uidt": "Number"},

      {"title": "day_label", "uidt": "SingleLineText"},

      {"title": "is_bookable", "uidt": "Checkbox"},

      {"title": "work_start", "uidt": "SingleLineText"},

      {"title": "work_end", "uidt": "SingleLineText"},

      {"title": "lunch_start", "uidt": "SingleLineText"},

      {"title": "lunch_end", "uidt": "SingleLineText"}

    ]

  }'

