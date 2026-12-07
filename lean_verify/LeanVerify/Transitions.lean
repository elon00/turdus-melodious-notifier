import LeanVerify.State
namespace LeanVerify
def turdus_melodious_notifierMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * turdus_melodious_notifierUnitCostWei then none
  else if st.totalSupply + amount > turdus_melodious_notifierMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def turdus_melodious_notifierAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
