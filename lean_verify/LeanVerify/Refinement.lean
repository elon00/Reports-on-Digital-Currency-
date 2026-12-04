import LeanVerify.Correctness
namespace LeanVerify
def reports_on_digital_currencyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (reports_on_digital_currencyMint reports_on_digital_currencyInit 2 (2 * reports_on_digital_currencyUnitCostWei)).isSome = true := by decide
example : reports_on_digital_currencyMint { reports_on_digital_currencyInit with locked := 2 } 1 reports_on_digital_currencyUnitCostWei = none := by decide
example : reports_on_digital_currencyAcceptOwner reports_on_digital_currencyInit 0 = none := by decide
end LeanVerify
