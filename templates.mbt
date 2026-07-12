///|
pub fn payment_machine() -> StateMachineSpec {
  StateMachineSpec::new(
    "payment",
    ["created", "authorized", "captured", "refunded", "failed"],
    "created",
    [
      Transition::new("created", "authorized", "authorize"),
      Transition::new("authorized", "captured", "capture"),
      Transition::new("captured", "refunded", "refund"),
      Transition::new("created", "failed", "fail"),
    ],
  )
}

///|
pub fn order_contract(
  id : String,
  amount : Int,
  tags : Array[String],
) -> ContractReport {
  InvariantSuite::with_checks("order", [
    non_empty_string("order_id", id, Error),
    int_between("amount", amount, 1, 1000000, Error),
    unique_strings("tags_unique", tags, Warn),
    string_max_length("order_id_length", id, 32, Warn),
  ]).report()
}
