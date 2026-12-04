import LeanVerify.Invariants
namespace LeanVerify
theorem ode_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : odeMint st amt val = none := by
  simp [odeMint, hLock]

theorem ode_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * odeUnitCostWei) : odeMint st amt val = none := by
  unfold odeMint
  simp [Nat.not_le_of_lt hUnder]

theorem ode_zero_owner_rejected (st : ContractState) :
    odeAcceptOwner st 0 = none := by
  simp [odeAcceptOwner]
end LeanVerify
