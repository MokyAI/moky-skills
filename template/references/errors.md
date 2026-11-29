# Error codes for {{SKILL_TITLE}}

Every API error comes back as JSON with an `error` field. Look it up here and do what the last column says.

| `error` | What it means | What to do |
|---|---|---|
| `login_required` | No token, or it expired (HTTP 401) | Ask the user to run `python3 scripts/moky.py token` again |
| `too_many` | Daily limit reached (HTTP 429) | Stop and tell the user to try again tomorrow |
| `{{CODE}}` | {{MEANING}} | {{FIX}} |
