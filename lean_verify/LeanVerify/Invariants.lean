import LeanVerify.Transitions
namespace LeanVerify
def voxelx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= voxelx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
