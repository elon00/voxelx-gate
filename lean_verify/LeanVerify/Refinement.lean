import LeanVerify.Correctness
namespace LeanVerify
def voxelx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (voxelx_gateMint voxelx_gateInit 2 (2 * voxelx_gateUnitCostWei)).isSome = true := by decide
example : voxelx_gateMint { voxelx_gateInit with locked := 2 } 1 voxelx_gateUnitCostWei = none := by decide
example : voxelx_gateAcceptOwner voxelx_gateInit 0 = none := by decide
end LeanVerify
