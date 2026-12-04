import LeanVerify.Correctness
namespace LeanVerify
def odeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (odeMint odeInit 2 (2 * odeUnitCostWei)).isSome = true := by decide
example : odeMint { odeInit with locked := 2 } 1 odeUnitCostWei = none := by decide
example : odeAcceptOwner odeInit 0 = none := by decide
end LeanVerify
