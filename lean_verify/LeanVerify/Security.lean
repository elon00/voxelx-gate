import LeanVerify.Invariants
namespace LeanVerify
theorem voxelx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : voxelx_gateMint st amt val = none := by
  simp [voxelx_gateMint, hLock]

theorem voxelx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * voxelx_gateUnitCostWei) : voxelx_gateMint st amt val = none := by
  unfold voxelx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem voxelx_gate_zero_owner_rejected (st : ContractState) :
    voxelx_gateAcceptOwner st 0 = none := by
  simp [voxelx_gateAcceptOwner]
end LeanVerify
