import LeanVerify.Invariants
namespace LeanVerify
theorem rtgsclear_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rtgsclear_gateMint st amt val = none := by
  simp [rtgsclear_gateMint, hLock]

theorem rtgsclear_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rtgsclear_gateUnitCostWei) : rtgsclear_gateMint st amt val = none := by
  unfold rtgsclear_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem rtgsclear_gate_zero_owner_rejected (st : ContractState) :
    rtgsclear_gateAcceptOwner st 0 = none := by
  simp [rtgsclear_gateAcceptOwner]
end LeanVerify
