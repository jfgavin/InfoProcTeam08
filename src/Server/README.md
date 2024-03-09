# API Schema

### POST: /add_user

request body:

```json
{
	"username": <string>,
	"password": <string>
}
```

response body:

```json
{
	"status": "success" or "failed"
}
```

---

## Logging in

### POST: /auth

request body:

```json
{
	"username": <string>,
	"password": <string>
}
```

response body:

```json
{
	"status": "success" or "failed"
}
```

---

## Create lobby

### POST: /game/create

request body:

```json
{
	"username": <string>,
}
```

response body:

```json
{
	"status": "success" or "failed",
	"game_id": <string>
}
```

---

## Adding user to a lobby

### POST: /game/add

request body:

```json
{
	"username": <string>,
	"game_id": <string>
}
```

response body:

```json
{
	"status": "success" or "failed",
}
```

---

## Changing score

### PATCH: /game/update

request body:

```json
{
	"username": <string>,
	"game_id": <string>,
	"score": <int>,
	"kills": <int>,
	"deaths": <int>
}
```

response body:

```json
{
	"status": "success" or "failed"
}
```

---

## Change Colour

### POST: /colour/update

request body:

```json
{
	"username": <string>,
	"colour": <string>
}
```

response body:

```json
{
	"status": "success" or "failed"
}
```

---

## Change Filter Taps

### POST: /filter/update

request body:

```json
{
	"username": <string>,
	"taps": <array of floats>
}
```

response body:

```json
{
	"status": "success" or "failed"
}
```

---

## Get Filter Taps

### POST: /filter/get

request body:

```json
{
	"username": <string>
}
```

response body:

```json
{
	"status": "success" or "failed",
	"taps": <array of ints>
}
```

---

## Get User Stats

### POST: /get_user_stats

request body:

```json
{
	"username": <string>
}
```

response body:

```json
{
	"status": "success" or "failed",
	"score": <int>,
	"kills": <int>,
	"deaths": <int>
}
```

---

# Get all scores for a game

### POST: /game/all_scores/<game_id>

request body: none

response body:

```json
{
	"status": "sucess" or "failed"
	"score1": <int>,
	"score2": <int>
}
```