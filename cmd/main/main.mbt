///|
fn main {
  let order = @inv.order_contract("order-1001", 2480, ["paid", "new"])
  let machine = @inv.validate_machine(@inv.payment_machine())
  let merged = @inv.merge_reports("checkout", [order, machine])
  println("MoonInvariantKit demo")
  println(merged.summary())
  println(merged.to_markdown())
  println(merged.to_json())
}
