# AWS Server

server on port 8080

# HTTP Endpoints

---

### POST: /add_user

request body:

```json
{
	"username": <string>
	"hash_password": <string>
}
```

response body:

```json
{
	"created": <boolean>
	"message": "success" or <error message>
}
```

---

### POST: /auth

request body:

```json
{
	"username": <string>
	"hash_password": <string>
}
```

response body:

```json
{
	"auth": <boolean>
	(on if am error occured)"message": <error message>
}
```

---

### GET: /get_user_data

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
	"high_score": <int>,
	"kills": <int>,
  "deaths": <int>
}
```

---

### PATCH: /update_user_data

request body:

```json
{
	"username": <string>
	"highscore": <int>
	"kills": <int>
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

### GET: /get_marble_types

no request body

response body:

```json
{
	"status": "success" or "failed",
	"items": [
		{
			"marble_type": <string>,
	    "speed": <int>,
	    "power": <int>,
	    "size": <int>,
	    "boost_recharge": <int>
    }
	]
}
```

---

### PATCH: /chng_marble_type

request body:

```json
{
	"username": <string>
  "marble_type": <string>
}
```

response body:

```json
{
	"status": "success" or "failed"
}
```

---

### GET: /

health check - sends status code 200 if running