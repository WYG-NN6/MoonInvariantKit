///|
pub(all) struct Transition {
  from_state : String
  to_state : String
  event : String
} derive(Eq, Debug)

///|
pub fn Transition::new(
  from_state : String,
  to_state : String,
  event : String,
) -> Transition {
  { from_state, to_state, event }
}

///|
pub(all) struct StateMachineSpec {
  name : String
  states : Array[String]
  initial : String
  transitions : Array[Transition]
} derive(Eq, Debug)

///|
pub fn StateMachineSpec::new(
  name : String,
  states : Array[String],
  initial : String,
  transitions : Array[Transition],
) -> StateMachineSpec {
  { name, states, initial, transitions }
}

///|
pub fn validate_machine(spec : StateMachineSpec) -> ContractReport {
  let checks : Array[CheckResult] = [
    non_empty_array("states_present", spec.states.length(), Error),
    unique_strings("states_unique", spec.states, Error),
    state_exists("initial_exists", spec.states, spec.initial, Error),
  ]
  for transition in spec.transitions {
    checks.push(
      state_exists(
        "transition_from:" + transition.event,
        spec.states,
        transition.from_state,
        Error,
      ),
    )
    checks.push(
      state_exists(
        "transition_to:" + transition.event,
        spec.states,
        transition.to_state,
        Error,
      ),
    )
  }
  checks.push(deterministic_events(spec))
  ContractReport::new(spec.name, checks)
}

///|
pub fn state_exists(
  name : String,
  states : Array[String],
  state : String,
  severity : Severity,
) -> CheckResult {
  if contains_string(states, state) {
    pass(name, "state exists")
  } else {
    fail(name, severity, "state does not exist", state)
  }
}

///|
pub fn deterministic_events(spec : StateMachineSpec) -> CheckResult {
  let keys : Array[String] = []
  for transition in spec.transitions {
    let key = transition.from_state + ":" + transition.event
    if contains_string(keys, key) {
      return fail(
        "deterministic_events",
        Error,
        "duplicate event from state",
        key,
      )
    }
    keys.push(key)
  }
  pass("deterministic_events", "events are deterministic per state")
}
