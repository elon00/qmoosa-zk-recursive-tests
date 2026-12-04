import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_zk_recursive_testsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_zk_recursive_testsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
