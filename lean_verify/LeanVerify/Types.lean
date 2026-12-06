-- Grounded in voxelx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def voxelx_gateUnitCostWei : Nat := 100000
def voxelx_gateMaxCap : Nat := 10000
def voxelx_gateDecimals : Nat := 18
inductive VoxelxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
