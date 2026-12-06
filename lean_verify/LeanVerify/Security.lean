import LeanVerify.Invariants
namespace LeanVerify
theorem turdus_melodious_notifier_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : turdus_melodious_notifierMint st amt val = none := by
  simp [turdus_melodious_notifierMint, hLock]

theorem turdus_melodious_notifier_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * turdus_melodious_notifierUnitCostWei) : turdus_melodious_notifierMint st amt val = none := by
  unfold turdus_melodious_notifierMint
  simp [Nat.not_le_of_lt hUnder]

theorem turdus_melodious_notifier_zero_owner_rejected (st : ContractState) :
    turdus_melodious_notifierAcceptOwner st 0 = none := by
  simp [turdus_melodious_notifierAcceptOwner]
end LeanVerify
