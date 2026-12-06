import LeanVerify.Transitions
namespace LeanVerify
def feynman_path_integral_routerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= feynman_path_integral_routerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
