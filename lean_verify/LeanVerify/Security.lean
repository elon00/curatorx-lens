import LeanVerify.Invariants
namespace LeanVerify
theorem curatorx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : curatorx_lensMint st amt val = none := by
  simp [curatorx_lensMint, hLock]

theorem curatorx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * curatorx_lensUnitCostWei) : curatorx_lensMint st amt val = none := by
  unfold curatorx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem curatorx_lens_zero_owner_rejected (st : ContractState) :
    curatorx_lensAcceptOwner st 0 = none := by
  simp [curatorx_lensAcceptOwner]
end LeanVerify
