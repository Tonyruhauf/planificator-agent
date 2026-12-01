class_name Task extends Resource


@export var id: String = UUID.v4()
@export var name: String
@export_multiline() var description: String

## Notes that the LLM can see and edit, they are erased on task reset.
@export var temporary_notes: String
## Notes that the LLM can see and edit, they never get erased automatically.
@export var permanent_notes: String

@export var estimated_duration: DateTime
@export var estimated_effort: EffortScale

## When will this task completion state be reset (useful for recurrent tasks)
@export var next_reset_time: DateTime = null
@export var hard_deadline: DateTime = null
@export var preferred_deadline: DateTime = null

@export var prerequired_tasks: Array[String]

@export_group("Rules")
@export var recurrence_rule: String
@export var deadline_rule: String

enum EffortScale {
	IDLE,      ## Baseline recovery; minimal cognitive or physical demand
	LIGHT,     ## Low strain; routine execution (e.g., light walking, sorting emails)
	MODERATE,  ## Steady-state focus; sustainable endurance (e.g., jogging, standard coding)
	INTENSE,   ## High strain; deep focus or anaerobic threshold (e.g., debugging complex systems, writing dense prose, sprinting)
	MAXIMAL    ## Peak output; rapid depletion and high error risk (e.g., crisis debugging, architectural emergency, all-out sprint)
}
