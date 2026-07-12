///|
pub fn escape_json(value : String) -> String {
  value
  .replace(old="\\", new="\\\\")
  .replace(old="\"", new="\\\"")
  .replace(old="\n", new="\\n")
}

///|
pub fn CheckResult::to_json(self : CheckResult) -> String {
  "{\"name\":\"" +
  escape_json(self.name) +
  "\",\"passed\":" +
  self.passed.to_string() +
  ",\"severity\":\"" +
  self.severity.name() +
  "\",\"message\":\"" +
  escape_json(self.message) +
  "\",\"evidence\":\"" +
  escape_json(self.evidence) +
  "\"}"
}

///|
pub fn ContractReport::to_json(self : ContractReport) -> String {
  let mut text = "{\"subject\":\"" +
    escape_json(self.subject) +
    "\",\"passed\":" +
    self.passed().to_string() +
    ",\"failed_count\":" +
    self.failed_count().to_string() +
    ",\"checks\":["
  let mut first = true
  for check in self.checks {
    if first {
      first = false
    } else {
      text = text + ","
    }
    text = text + check.to_json()
  }
  text + "]}"
}

///|
pub fn ContractReport::to_markdown(self : ContractReport) -> String {
  let mut text = "## " + self.subject + "\n\n" + self.summary() + "\n"
  for check in self.checks {
    let mark = if check.passed { "PASS" } else { "FAIL" }
    text = text +
      "\n- " +
      mark +
      " `" +
      check.name +
      "` " +
      check.severity.name() +
      ": " +
      check.message
  }
  text
}
