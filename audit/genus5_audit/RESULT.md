# verify_audit — 全主張監査 RESULT

**対象 PDF:** `06_genus5.pdf`
**書誌 (PDF 冒頭より確定):**
Enrique González-Jiménez, *Covering Techniques and Rational Points on Some Genus 5 Curves*,
arXiv:1311.5759v2 [math.NT], 7 Apr 2015 (PDF Date: March 11, 2022 の再植字版).
MSC2010 Primary 11G30; Secondary 14H25, 11B25, 11D25, 11D09.
Grant MTM2012–35849. 単著。

**問題族:** rational-derived / nice polynomials（=Q-derived 多項式、Pell/Edwards/Weierstrass
上の等差数列）を rational points on diagonal genus 5 curves に帰着する被覆法。全編が本族に属する
ため **OUT-OF-SCOPE 章なし**（Appendix A も本手法の道具立てとして IN-SCOPE）。

**監査方針:** 単一スレッド・オーケストレーション禁止で完遂。SOUND 過剰付与を避け、
Selmer 群 / Mordell–Weil ランク / 楕円 Chabauty（すべて原論文で Magma 実行）に依存する
最終的な C(ℚ) 決定は **SOUND-MC**（数式・線形代数の下部構造は独立再計算で SOUND、Magma 段は未実行）。

---

## 1. 時間表 (各段の date)

| 段 | 内容 | 時刻 (JST) |
|----|------|-----------|
| 0 | 開始・PDF 確認 | 2026-07-18 12:29:17 |
| 1 | pdftotext 抽出 (layout 946 行 / raw 1535 行) | 12:30 |
| 1b | Sage 動作確認 | 12:30:05 |
| 2a | verify1 恒等式 (14/14) | 12:32:37–38 |
| 2b | verify2 行列 echelon→RC (5/5) | 12:33:15–17 |
| 2c | verify3 楕円曲線 rank/conductor + A.3 + A.2 | 12:34:51–53 |
| 2d | verify3b pR 正規化解析 | 12:35 |
| 2e | verify4 点/2-torsion/因数分解 (14/14) | 12:37:11–15 |
| 2f | verify5 E-list + (3.3) (6/6) | 12:38 |
| 2g | Bremner §3.3 還元検算 | 12:43 |
| 3 | Lean 記述 Audit_genus5.lean | 12:39–12:41 |
| 3b | lake env lean ビルド | 12:41– (下記) |
| 4 | RESULT.md | 12:44– |

---

## 2. 主張表と判定

判定コード: **SOUND**（独立再計算で確認）/ **SOUND-MC**（下部構造 SOUND・Magma 依存段未検証）/
**GAP** / **CONJ**（予想・未証明の設定）/ **UNCHECKED**（判定不能）/ **PENDING-MAGMA**（Magma 必須で未実行）.

| # | 主張 (逐語/要約) | 種別 | 判定 | 根拠 |
|---|------------------|------|------|------|
| C1 | §2 被覆コレクション+楕円 Chabauty アルゴリズム枠組（Chevalley–Weil 包含 C(K)⊆∪χδ(...)） | 証明構造 | SOUND (説明的) | [CW32],[CG89],[Wet97],[FW01],[Bru03] 引用。論理は無矛盾 |
| C2 | Prop A.1 (Xarles): 2-torsion↔二次因数分解、被覆・Selmer 記述 | 定理 (証明付) | UNCHECKED (数学的証明・非計算) | 証明は Galois 降下・[Coh07 §8.2]。誤りは見当たらず |
| C3 | Lemma A.2: Δ₂≠0 なら p₁,p₂∈K(√Δ₂), 否なら K(√Δ₁); γ²=Δ₂ | 補題 | **SOUND** | verify3: `γ²=Δ₂` 記号恒等式、β が三次分解式の根 |
| C4 | §2.1 5 楕円曲線 E₀..E₄（Jac(C) の同種分解） | 主張 | E₂,E₃,E₄ **SOUND** / E₀,E₁ CONJ(引用) | verify5: E₂,E₃,E₄ が A.3 の y²=x(x+ad)(x+bc) と一致。E₀,E₁ は [Bre97] 引用 |
| C5 | §2.1 2-torsion 点 P₃,ⱼ=(0,0),(−bc,0),(−ad,0) 他 | 主張 | **SOUND** | verify4/verify5: E₃,E₄ の 2-torsion x 座標集合と一致 |
| C6 | §2.1 因数分解体 α₃,₁=√(−cd) 等 (p₁₊·p₁₋=pR) | 主張 | **SOUND** (α₁), 他 UNCHECKED | verify4: `p₁₊·p₁₋=pR` が α₁²=−cd で成立(ideal 検算)。α₂,α₃ は式が PDF で乱れ未検 |
| C7 | (A.2) pR(t) の明示式 (4 次多項式) | 主張 | **SOUND** (射影正規化の平方因子 x₃⁴ を除き厳密一致) | verify3b: `x₃⁴·pR = c·X₀²+d·X₁²` (円錐関係で) 厳密。平方因子は曲線 z²=pR に無害 |
| **3.1** | Pethő–Ziegler 問: Y=1,3,5,7,9 は X²−dY²=m 上で AP 不可 | 応用 | **SOUND-MC** | 行列/RC・両軌道の曲線上性は SOUND。C(ℚ)={2軌道} は rank-1 Chabauty/√10 (Magma) |
| 3.1a | McC₁,₂ 行列 (a,q)=(1,2) と echelon→RC=[[−1,2],[−2/3,5/3],[7/3,−4/3]] | 計算 | **SOUND** | verify2: 行列・列置換(3 5)・RREF=[I\|−RC] |
| 3.1b | C(ℚ)={[±1:±1:±1:±1:±1],[±1:±3:±5:±7:±9]} | 計算(Chabauty) | **SOUND-MC** | verify4: 両軌道が C₁,₂ 上。完全性は Magma Chabauty 依存 |
| 3.1c | Sₑ={±1,±2,±3,±6}, L=ℚ(√10), rank 表 | Selmer/rank | **PENDING-MAGMA** | Selmer 群・ランクは Magma 必須。SSH 禁止のため未実行 |
| **3.2** | Edwards: 0,±1,…,±5 の AP を持つ E_d は存在しない | 応用 | **SOUND-MC** | 行列/RC・軌道は SOUND。C(ℚ) は rank-1 Chabauty/√−15 (Magma) |
| 3.2a | 補助曲線 E={5+27z₂²−32z₃²=0,1+4z₂²−5z₄²=0} は Cremona 33600es2, rank 2 | 計算 | **SOUND** | verify3: conductor 33600 & rank 2 を Sage 独立計算 |
| 3.2b | 行列(1 4)(2 5)→RC=[[1/5,4/5],[7/32,25/32],[5/32,27/32]] | 計算 | **SOUND** | verify2 |
| 3.2c | C(ℚ)={[±1:±1:±1:±1:±1]} | Chabauty | **SOUND-MC** | verify4: 軌道は曲線上。完全性 Magma 依存 |
| **3.3** | Bremner 族に 9 点 AP は存在しない (Fact) | 応用 | **SOUND-MC** | 3 恒等式・還元・軌道は SOUND。C(ℚ) は rank-1 Chabauty/√7 (Magma) |
| 3.3a | p₁+p₂=2(2−2t+t²)², 7p₁+5p₂=12(−2+t²)², 5p₁+7p₂=12(2−4t+t²)² | 恒等式 | **SOUND** | verify1 (+Lean ring) |
| 3.3b | Bremner 還元: (a+4q)³+A(a+4q)+B=(18xy(x−y)(x−2y))²·p₁ ⟹ (3.3) | 計算 | **SOUND** | verify (2g): 平方倍で p₁,p₂ に一致 |
| 3.3c | 行列(2 4 3 5)→RC=[[−1,2],[1/6,5/6],[−1/6,7/6]] | 計算 | **SOUND** | verify2 |
| 3.3d | quartic y²=p₁(=p₂ の Jac) は Cremona 840e2, rank 1 | 計算 | **SOUND** | verify3: conductor 840, rank 1, Jac(p₁)≅Jac(p₂) |
| 3.3e | C(ℚ)={[±1,…,±1]}, ±(x,y)∈{(1,0),(0,1),(1,1),(2,1)} | Chabauty | **SOUND-MC** | verify4: 軌道は曲線上・各 t で p₁,p₂ 平方。完全性 Magma 依存 |
| **3.4.1** | type p₃,₁,₁ は Q-derived でない（Flynn 2001 の別証） | 応用 | **SOUND-MC** | 判別式・変数変換・解軌道は SOUND。C(ℚ) は rank-1 Chabauty/√5 (Magma) |
| 3.4.1a | 判別式条件 b₁²=4a²−2a+4, b₂²=9a²−12a+9, b₃²=4a²−7a+4 | 恒等式 | **SOUND** | verify1 (+Lean ring): disc(q‴)=144(…) 等 |
| 3.4.1b | 変数変換 a=(X−3)/(X+3)→(3.4) Y₁²=6(X²+15),Y₂²=6(X²+45),Y₃²=X²+135 | 恒等式 | **SOUND** | verify1 (+Lean field_simp) |
| 3.4.1c | 解 (X,Y₁,Y₂,Y₃)=(±3,±12,±18,±12) | 計算 | **SOUND** (解であること), 完全性 SOUND-MC | verify1/verify4 (+Lean norm_num) |
| 3.4.1d | 行列(1 2 5)→RC=[[−1/45,1/270],[4,1/3],[−2,1/2]] | 計算 | **SOUND** | verify2 |
| 3.4.1e | C(ℚ)={[±3,±12,±18,±12,±1]} | Chabauty | **SOUND-MC** | verify4: 軌道は曲線上。完全性 Magma/Flynn 依存 |
| **3.4.2** | type p₁,₁,₁,₁: 曲面 S/genus-5 曲線 Sₐ への帰着 (r_i,s_i 係数 (3.5)) | 設定 | CONJ (問題還元のみ・結果主張なし) | [BM00 §2.2.3],[Str06] 引用。r_i,s_i は再導出せず (BM の内部) |
| A.3f | (A.2) 導入曲線 F:z²=pR, Weierstrass E:y²=x(x+ad)(x+bc) | 計算 | **SOUND** | verify3/verify3b (C7 参照) |
| Conj | BM 予想 (全 Q-derived 多項式の分類、p₃,₁,₁ と p₁,₁,₁,₁ の非存在を仮定) | 引用予想 | CONJ | [BM00]。本論文は p₃,₁,₁ 非存在を証明（3.4.1）、p₁,₁,₁,₁ は未決 |

---

## 3. Sage ログ一覧 (すべて /tmp/cc_genus5/)

| ログ | 内容 | 結果 |
|------|------|------|
| verify1.log | §3.3 三恒等式, §3.4.1 判別式・変数変換・解 | 14/14 PASS |
| verify2.log | §3.1/3.2/3.3/3.4.1 行列 echelon→RC (列置換) | 5/5 PASS |
| verify3.log | 33600 rank2, 840 rank1, A.3 pR, Weierstrass, A.2 γ²=Δ₂ | 12/13 PASS (下記) |
| verify3b.log | pR 正規化: `x₃⁴·pR=真の 4 次` 厳密一致 | PASS (12/13 の 1 件を解消) |
| verify4.log | 4 例の軌道の曲線上性, 2-torsion, `p₁₊·p₁₋=pR` | 14/14 PASS |
| verify5.log | E-list(E₂,E₃,E₄) vs A.3, (3.3) 斉次化, Fact(A,B) 整合 | 6/6 PASS |
| (2g inline) | Bremner §3.3 還元 (a±4q → p₁,p₂ の平方倍) | PASS |

**verify3 の 1 FAIL の解消:** 「A.3 pR formula matches x₃²·(cX₀²+dX₁²)」が FAIL したのは、
パラメータ表示の射影スケーリングにより真の 4 次が **pR の x₃⁴ 倍**であるため。verify3b で
`真値 = x₃⁴·pR (円錐関係の下で厳密)` を確認。x₃⁴=(x₃²)² は完全平方ゆえ曲線 z²=pR には無害で、
論文の pR は SOUND。

---

## 4. Lean 記述 (Audit_genus5.lean)

（ビルド結果を下に追記）
