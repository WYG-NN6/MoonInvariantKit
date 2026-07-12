///|
pub fn non_empty_array(
  name : String,
  size : Int,
  severity : Severity,
) -> CheckResult {
  if size > 0 {
    pass(name, "array is non-empty")
  } else {
    fail(name, severity, "array is empty", "size=0")
  }
}

///|
pub fn unique_strings(
  name : String,
  values : Array[String],
  severity : Severity,
) -> CheckResult {
  let seen : Array[String] = []
  for value in values {
    if contains_string(seen, value) {
      return fail(name, severity, "duplicate string found", value)
    }
    seen.push(value)
  }
  pass(name, "all strings are unique")
}

///|
pub fn monotonic_non_decreasing(
  name : String,
  values : Array[Int],
  severity : Severity,
) -> CheckResult {
  let mut index = 1
  while index < values.length() {
    if values[index] < values[index - 1] {
      return fail(
        name,
        severity,
        "sequence is not monotonic",
        values[index - 1].to_string() + " > " + values[index].to_string(),
      )
    }
    index = index + 1
  }
  pass(name, "sequence is monotonic")
}

///|
pub fn contains_string(values : Array[String], target : String) -> Bool {
  for value in values {
    if value == target {
      return true
    }
  }
  false
}
