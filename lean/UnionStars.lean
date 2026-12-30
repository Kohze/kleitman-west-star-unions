import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

namespace UnionStars

-- For a function indicating containment of one specified k-set.
theorem laplaceMember (k n r : ℤ) :
    k*(n-r) = k*(n+1-k) - (r-k+1)*k := by ring

theorem secondEigenvalue (k n : ℝ) (low : 2 ≤ k) (high : k+1 ≤ n) :
    2*(n-1) ≤ k*(n+1-k) := by
  have h := mul_nonneg (sub_nonneg.mpr low) (sub_nonneg.mpr high)
  linarith only [h]

theorem conditionalMean (n r q z : ℝ) :
    (n-1)*(q-z) + (r-1)*(z-q) = (n-r)*(q-z) := by ring

theorem linearMass (x y : ℝ) (h : x ≤ 1/16+1/2+1/128)
    (hn : 0 ≤ x) (ratio : y ≤ 21/20) : y*x ≤ 3/5 := by
  linarith only [mul_le_mul_of_nonneg_right ratio hn,h]

theorem spectralMargin (n μ : ℝ) (hn : 16 ≤ n) (hm : μ ≤ 1/64) :
    5*n/4 ≤ 2*(n-1)*(1-μ) - (n-2)*(3/5) := by
  have h := mul_le_mul_of_nonneg_left hm (show 0 ≤ n-1 by linarith)
  linarith only [h,hn]

theorem newStar (r n l : ℤ) :
    (r-1)*(n-l-r)+2*r*l = (r-1)*n-r*(r-1)+(r+1)*l := by ring

-- Coarse comparison after the four small numerical costs are bounded.
theorem coarse (M X U V p n r h y s : ℝ)
    (head : 2*X ≤ 2*U - 2*p*h + n*h/100 + (p-n/4)*(h+y) + n*y/100)
    (step : 2*U-2*V ≤ p*(h-y+s)+n*(h+y+s)/100)
    (lower : 2*M ≥ 2*V-2*r*n*s)
    (bound : p=(r-1)*n)
    (nh : 0 ≤ n*h) (ny : 0 ≤ n*y) (ns : 0 ≤ n*s) :
    2*(M-X) ≥ n*(h+y)/5-3*r*n*s := by
  rw [bound] at head step
  linarith only [head,step,lower,nh,ny,ns]

theorem far (n T r s D : ℝ) (hn : 0 ≤ n) (big : 32*r*s ≤ T)
    (h : 2*D ≥ n*T/5-3*r*n*s) (ns : 0 ≤ r*n*s) :
    D ≥ n*T/20 := by
  linarith only [mul_le_mul_of_nonneg_left big hn,h,ns]

theorem peeling (removed W Z r n ρ η : ℝ)
    (bound : removed*(ρ*n) ≤ (r*Z)*(η*ρ*n/(2*r)))
    (pos : 0 < ρ*n) (size : η*Z ≤ W) (hr : 0 < r) :
    2*removed ≤ W := by
  have eq : (r*Z)*(η*ρ*n/(2*r)) = η*Z*(ρ*n)/2 := by
    field_simp
  rw [eq] at bound
  apply le_of_mul_le_mul_right _ pos
  linarith only [bound,mul_le_mul_of_nonneg_right size pos.le]

theorem smallDegree (r l k : ℝ) (h : k = r-l-1) (hl : 0 ≤ l) :
    2*(k-1+1/32) ≤ 2*r-3-l+1/4 := by linarith

theorem groupCost (r l k : ℝ) (h : k = r-l-1) :
    (r-2+1/4)+k = 2*r-3-l+1/4 := by linarith

theorem exchange (r n t d A B : ℝ)
    (cost : 2*(A+B) ≤ (2*r-3+3/8+1/16)*n*t)
    (small : r*(r-1+d) ≤ n/64) (ht : 0 < t) (hn : 0 < n) :
    n*t/4 < ((r-1)*(n-r)-r*d)*t-A-B := by
  linarith only [cost,mul_le_mul_of_nonneg_right small ht.le,mul_pos hn ht]

def c (x : ℤ) := x*(x-1)
def second (b k : ℤ) := c b+c k+4*k
def third (b k : ℤ) := 2*b^2-2+c k+8*k

theorem shortSplit (b y : ℤ) :
    third b 2 - (third b (2-y)+c y+2*y) = 2*y*(5-y) := by
  unfold third c
  ring

theorem longSplit (b y : ℤ) :
    third b 2 - (second b (b+1-y)+c y+2*y) = 2*(6+(b-y)*(y-2)) := by
  unfold third second c
  ring

theorem doubleSplit (b y : ℤ) :
    2*(b^2+2*b)-(second b (b-y)+c y+2*y+2*b+2*y) = 2*y*(b-y) := by
  unfold second c
  ring

theorem finalGap (b : ℤ) :
    2*(b^2+2*b-(b-1))-third b 2 = 2*(b-7) := by
  unfold third c
  ring

#print axioms laplaceMember
#print axioms secondEigenvalue
#print axioms conditionalMean
#print axioms linearMass
#print axioms spectralMargin
#print axioms newStar
#print axioms coarse
#print axioms far
#print axioms peeling
#print axioms smallDegree
#print axioms groupCost
#print axioms exchange
#print axioms shortSplit
#print axioms longSplit
#print axioms doubleSplit
#print axioms finalGap
end UnionStars
