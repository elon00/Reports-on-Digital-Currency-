import LeanVerify.Security
namespace LeanVerify
theorem reports_on_digital_currency_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : reports_on_digital_currencyMint st amt val = some st') :
    st'.totalSupply <= reports_on_digital_currencyMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold reports_on_digital_currencyMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem reports_on_digital_currency_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : reports_on_digital_currencyMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold reports_on_digital_currencyMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
