extends Node


@export var tasks: Dictionary[String, Task]
@export var projects: Dictionary[String, Project]
@export var schedule: Schedule
@export var user_preferences: UserPreferences


func _ready() -> void:
	tasks = SaveSystem.get_saved_value("tasks", tasks)
	projects = SaveSystem.get_saved_value("projects", projects)
	user_preferences = SaveSystem.get_saved_value("user_preferences", user_preferences)
	schedule = SaveSystem.get_saved_value("schedule", schedule)


func get_task(id: String) -> Task:
	if tasks.has(id):
		return tasks[id]
	else:
		return null


func get_project(id: String) -> Project:
	if projects.has(id):
		return projects[id]
	else:
		return null


func get_schedule() -> Schedule:
	return schedule


func get_user_preferences() -> UserPreferences:
	return user_preferences


func save_data() -> void:
	SaveSystem.queue_save("tasks", tasks)
	SaveSystem.queue_save("projects", projects)
	SaveSystem.queue_save("user_preferences", user_preferences)
	SaveSystem.queue_save("schedule", schedule)
	await get_tree().process_frame
	SaveSystem.save()
