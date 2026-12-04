import LeanVerify.Transitions
namespace LeanVerify
def odeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= odeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
