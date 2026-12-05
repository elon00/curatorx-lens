import LeanVerify.Correctness
namespace LeanVerify
def curatorx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (curatorx_lensMint curatorx_lensInit 2 (2 * curatorx_lensUnitCostWei)).isSome = true := by decide
example : curatorx_lensMint { curatorx_lensInit with locked := 2 } 1 curatorx_lensUnitCostWei = none := by decide
example : curatorx_lensAcceptOwner curatorx_lensInit 0 = none := by decide
end LeanVerify
