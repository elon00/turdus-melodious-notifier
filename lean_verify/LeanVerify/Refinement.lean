import LeanVerify.Correctness
namespace LeanVerify
def turdus_melodious_notifierInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (turdus_melodious_notifierMint turdus_melodious_notifierInit 2 (2 * turdus_melodious_notifierUnitCostWei)).isSome = true := by decide
example : turdus_melodious_notifierMint { turdus_melodious_notifierInit with locked := 2 } 1 turdus_melodious_notifierUnitCostWei = none := by decide
example : turdus_melodious_notifierAcceptOwner turdus_melodious_notifierInit 0 = none := by decide
end LeanVerify
