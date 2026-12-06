import LeanVerify.Transitions
namespace LeanVerify
def rbacperm_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rbacperm_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
