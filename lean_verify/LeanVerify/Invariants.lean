import LeanVerify.Transitions
namespace LeanVerify
def rtgsclear_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rtgsclear_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
