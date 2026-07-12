///|
pub fn int_between(
  name : String,
  value : Int,
  min : Int,
  max : Int,
  severity : Severity,
) -> CheckResult {
  if value >= min && value <= max {
    pass(name, "value is inside range")
  } else {
    fail(
      name,
      severity,
      "value is outside range",
      value.to_string() +
      " not in [" +
      min.to_string() +
      "," +
      max.to_string() +
      "]",
    )
  }
}

///|
pub fn int_at_least(
  name : String,
  value : Int,
  min : Int,
  severity : Severity,
) -> CheckResult {
  if value >= min {
    pass(name, "value is high enough")
  } else {
    fail(
      name,
      severity,
      "value is too small",
      value.to_string() + " < " + min.to_string(),
    )
  }
}

///|
pub fn non_empty_string(
  name : String,
  value : String,
  severity : Severity,
) -> CheckResult {
  if value.length() > 0 {
    pass(name, "string is non-empty")
  } else {
    fail(name, severity, "string is empty", "length=0")
  }
}

///|
pub fn string_max_length(
  name : String,
  value : String,
  max : Int,
  severity : Severity,
) -> CheckResult {
  if value.length() <= max {
    pass(name, "string length is valid")
  } else {
    fail(
      name,
      severity,
      "string is too long",
      "length=" + value.length().to_string() + ", max=" + max.to_string(),
    )
  }
}
