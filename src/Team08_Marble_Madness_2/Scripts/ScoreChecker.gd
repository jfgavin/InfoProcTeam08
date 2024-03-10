extends Label

var client_id: int
# Called when the node enters the scene tree for the first time.
func _ready():
	client_id = GDSync.get_client_id()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	set_text(str(GDSync.get_player_data(client_id, "Score", 0)))
