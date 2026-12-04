import LeanVerify.Correctness
namespace LeanVerify
def sparkxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sparkxMint sparkxInit 2 (2 * sparkxUnitCostWei)).isSome = true := by decide
example : sparkxMint { sparkxInit with locked := 2 } 1 sparkxUnitCostWei = none := by decide
example : sparkxAcceptOwner sparkxInit 0 = none := by decide
end LeanVerify
