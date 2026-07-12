///|
pub(all) struct InvariantSuite {
  name : String
  checks : Array[CheckResult]
} derive(Eq, Debug)

///|
pub fn InvariantSuite::new(name : String) -> InvariantSuite {
  { name, checks: [] }
}

///|
pub fn InvariantSuite::with_checks(
  name : String,
  checks : Array[CheckResult],
) -> InvariantSuite {
  { name, checks }
}

///|
pub fn InvariantSuite::add(
  self : InvariantSuite,
  check : CheckResult,
) -> InvariantSuite {
  let checks = self.checks.copy()
  checks.push(check)
  { name: self.name, checks }
}

///|
pub fn InvariantSuite::report(self : InvariantSuite) -> ContractReport {
  ContractReport::new(self.name, self.checks)
}

///|
pub fn merge_reports(
  subject : String,
  reports : Array[ContractReport],
) -> ContractReport {
  let checks : Array[CheckResult] = []
  for report in reports {
    for check in report.checks {
      checks.push(check)
    }
  }
  ContractReport::new(subject, checks)
}
