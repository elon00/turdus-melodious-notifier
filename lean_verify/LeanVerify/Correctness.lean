import LeanVerify.Security
namespace LeanVerify
theorem turdus_melodious_notifier_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : turdus_melodious_notifierMint st amt val = some st') :
    st'.totalSupply <= turdus_melodious_notifierMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold turdus_melodious_notifierMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem turdus_melodious_notifier_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : turdus_melodious_notifierMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold turdus_melodious_notifierMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
