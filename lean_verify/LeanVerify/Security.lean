import LeanVerify.Invariants
namespace LeanVerify
theorem reports_on_digital_currency_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : reports_on_digital_currencyMint st amt val = none := by
  simp [reports_on_digital_currencyMint, hLock]

theorem reports_on_digital_currency_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * reports_on_digital_currencyUnitCostWei) : reports_on_digital_currencyMint st amt val = none := by
  unfold reports_on_digital_currencyMint
  simp [Nat.not_le_of_lt hUnder]

theorem reports_on_digital_currency_zero_owner_rejected (st : ContractState) :
    reports_on_digital_currencyAcceptOwner st 0 = none := by
  simp [reports_on_digital_currencyAcceptOwner]
end LeanVerify
