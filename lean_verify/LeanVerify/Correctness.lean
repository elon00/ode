import LeanVerify.Security
namespace LeanVerify
theorem ode_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : odeMint st amt val = some st') :
    st'.totalSupply <= odeMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold odeMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem ode_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : odeMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold odeMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
