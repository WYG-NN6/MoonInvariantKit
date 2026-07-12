///|
pub(all) enum Severity {
  Info
  Warn
  Error
} derive(Eq, Debug)

///|
pub fn Severity::name(self : Severity) -> String {
  match self {
    Info => "info"
    Warn => "warn"
    Error => "error"
  }
}

///|
pub fn Severity::rank(self : Severity) -> Int {
  match self {
    Info => 0
    Warn => 1
    Error => 2
  }
}

///|
pub(all) struct CheckResult {
  name : String
  passed : Bool
  severity : Severity
  message : String
  evidence : String
} derive(Eq, Debug)

///|
pub fn CheckResult::new(
  name : String,
  passed : Bool,
  severity : Severity,
  message : String,
  evidence : String,
) -> CheckResult {
  { name, passed, severity, message, evidence }
}

///|
pub fn pass(name : String, message : String) -> CheckResult {
  CheckResult::new(name, true, Info, message, "")
}

///|
pub fn fail(
  name : String,
  severity : Severity,
  message : String,
  evidence : String,
) -> CheckResult {
  CheckResult::new(name, false, severity, message, evidence)
}

///|
pub(all) struct ContractReport {
  subject : String
  checks : Array[CheckResult]
} derive(Eq, Debug)

///|
pub fn ContractReport::new(
  subject : String,
  checks : Array[CheckResult],
) -> ContractReport {
  { subject, checks }
}

///|
pub fn ContractReport::passed(self : ContractReport) -> Bool {
  for check in self.checks {
    if !check.passed && check.severity == Error {
      return false
    }
  }
  true
}

///|
pub fn ContractReport::failed_count(self : ContractReport) -> Int {
  let mut total = 0
  for check in self.checks {
    if !check.passed {
      total = total + 1
    }
  }
  total
}

///|
pub fn ContractReport::highest_severity(self : ContractReport) -> Severity {
  let mut highest = Info
  for check in self.checks {
    if !check.passed && check.severity.rank() > highest.rank() {
      highest = check.severity
    }
  }
  highest
}

///|
pub fn ContractReport::summary(self : ContractReport) -> String {
  self.subject +
  ": checks=" +
  self.checks.length().to_string() +
  ", failed=" +
  self.failed_count().to_string() +
  ", severity=" +
  self.highest_severity().name()
}
