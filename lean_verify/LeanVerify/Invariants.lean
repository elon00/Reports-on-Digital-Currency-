import LeanVerify.Transitions
namespace LeanVerify
def reports_on_digital_currencySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= reports_on_digital_currencyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
