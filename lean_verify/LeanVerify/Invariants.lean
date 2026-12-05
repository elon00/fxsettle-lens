import LeanVerify.Transitions
namespace LeanVerify
def fxsettle_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fxsettle_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
