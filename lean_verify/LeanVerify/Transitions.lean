import LeanVerify.State
namespace LeanVerify
def reports_on_digital_currencyMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * reports_on_digital_currencyUnitCostWei then none
  else if st.totalSupply + amount > reports_on_digital_currencyMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def reports_on_digital_currencyAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
