# AUDIT_BM2000 — 全番号付き主張の地位監査

**対象論文**: R. H. Buchholz & J. A. MacDougall, *"When Newton met Diophantus: A study
of rational-derived polynomials and their extension to quadratic fields"*,
J. Number Theory **81** (2000), 210–233.
**監査した本文**: 著者版（Revision June 24, 2001, 全22頁）。
**ジョブ**: cc_bmaudit（BCW 型決定版化の素材, leg 三）／単一スレッド・オーケストレーション無し。
**日付**: 2026-07-17。

---

## 0. 素材の来歴（provenance, 正直報告）

- 監査プロンプト指定の PDF ディレクトリ
  `.../bmcite_sweep_20260716/pdf/` には **BM 2000 論文そのものは無い**（同ディレクトリの
  11 本はすべて BM を *引用する* 後続論文）。qderived ツリー全体を検索し、正典 PDF を
  別ディレクトリに発見:
  `/Users/hiroki/Library/CloudStorage/Dropbox/Scripts/claude/fetch_pdf/BM2000_rdp_when_newton_met_diophantus.pdf`
  **md5 = 4af74b24eb7fd707a713ce631b1459b4**（22頁）。これは既存の来歴記録
  `BM2000_Theorem7_verbatim.txt §Source` が記録する md5 と**一致**。
- 手順1（本ジョブで自前実行）: `pdftotext -layout` で `/tmp/cc_bmaudit/BM2000_mylayout.txt`
  を生成。既存抽出 `session_2026-07-13a_wave9/thm7lean/txt/BM2000_full_layout.txt` と
  **空白正規化後 byte-identical**（diff 空）。以下の行番号はこの 985 行レイアウトを指す。
- 手順2（本ジョブで自前実行）: 全計算可能な主張を Sage 10.8
  (`/var/tmp/sage-10.8-current`) で独立検証。ログは `/tmp/cc_bmaudit/*.log`。
- 手順3（Theorem 7）: 当該 GAP は既に確定済み（repo/evidence/ADJUDICATION.md, Lean kernel 裏付け）。
  本ジョブでは **FICHE_carrillo.md との整合確認のみ**（再証明はしない）。

**判定カテゴリ**: [SOUND]=証明を自力追跡・確認 / [SOUND-MC]=Sage 機械検算で主張が裏付く /
[GAP]=証明に欠落・誤り / [CITES-GAP]=他の GAP に依存 / [CONJ]=予想（証明なしが正状態）/
[UNCHECKED]=本ジョブ判定不能。

**Sage ログ一覧**: `id_check.log`（多項式恒等式 S1–S12）, `resolve.log`（T6 符号 & ΔF 規約）,
`curves.log`（E・a写像・E1/E2・D・J(F_p)・2-isogeny・Q(√3)例・表4/5標本）,
`finish.log`（表5全16行＋表1/2）, `rank_unruly.log`（BMが「手強い」とした4体）,
`m33.log`（表5 m=33 誤りの二重確認）, `d6nonneg.log`（D6≥0）, `misc.log`（T1曲線・T4・T6探査）.

---

## 1. 監査表（番号付き主張）

論文には **Lemma / Proposition は存在しない**。Theorem 1–7, Conjecture 1–2, Table 1–5,
および §1 の番号付き「初等的観察 1–8」が番号付き主張。加えて proof 内容を持つ無番号の
主要結果（D*(3), §2.3, §3）も末尾に収録。

### 初等的観察 1–8（§1, 行 94–102）

| # | ステートメント（短縮） | 判定 | 根拠 |
|---|---|---|---|
| Obs 1 | 「Z[x] の全多項式は Q-derived」 | **[GAP]** | **文字通りには偽**。反例 x²+1∈Z[x] は自身の根が Q に無い。存在動機づけの非形式的注記（行104-109 が趣旨を「存在の例示」と明言）で結果に無害だが、記述として過大。 |
| Obs 2 | xⁿ は任意の数体 k で k-derived | [SOUND] | 全導関数が c·x^j、根 0∈k。追跡自明。 |
| Obs 3 | 任意 y に ∃数体 k: y∈D(n,l,k) | [SOUND] | y と全導関数の分解体をとる。次数上界 1!2!…n! も妥当。 |
| Obs 4 | l≥n-1 で D(n,l,k)=D(n,n-1,k) | [SOUND] | 第 n 導関数は定数、第(n-1)は線形で常に分解。定義的。 |
| Obs 5 | k が体なら D(n,n-2,k)=D(n,n-1,k) | [SOUND] | 第(n-1)導関数は線形→体上分解。 |
| Obs 6 | n>l≥1 で #D(n,l,Z)≥2 | [SOUND] | xⁿ, xⁿ⁻¹(x-1) 等で存在。 |
| Obs 7 | k⊆K で D(n,l,k)⊆D(n,l,K) | [SOUND] | k の根は K の根。自明。 |
| Obs 8 | 数体 k で D(n,l,Z_k)=D(n,l,k) | [SOUND] | 軸変形 S^x スケーリングによる Zagier 型再スケール一般化。 |

### Theorem / Conjecture / Table

| 主張 | ステートメント（短縮） | 判定 | 根拠・依存 |
|---|---|---|---|
| **Table 1**（行147-155） | 四次の型別分類（p(4),p(3,1),p(2,1,1)=yes; p(2,2)=no √3∉Q; p(1,1,1,1)=no-Conj1） | **[SOUND-MC]**（p(1,1,1,1)行は[CONJ]） | `finish.log`: x⁴,x³(x-1),x²(x-1)(x-90/77) は全導関数分解を確認=Q-derived; x²(x-1)² は y''=12x²-12x+2 の disc=48=16·3 で不分解=非Q-derived。p(1,1,1,1)行は Conjecture 1 に依存し未決。 |
| **Theorem 1**（行169-185） | p(2,2,1) 五次は rational-derived 不可 | **[SOUND-MC]** | `id_check.log`(S4): y',y'',y''' の因子分解を逐語一致で確認; disc 積条件 (16a²-16a+9)(4a²-4a+6)=□。`misc.log`: この四次モデルの Jacobian は **rank 0, analytic rank 0, tors(2,2)**→有理点有限、BM の唯一解 a=1/2 は退化（x²(x-1)²(x-1/2) は全導関数分解せず=新しい rational-derived 五次を与えない）を確認。 |
| **Conjecture 1**（行193） | p(1,1,1,1) 型は rational-derived 不可 | **[CONJ]** | 予想として正しく提示（証明なしが正状態）。本チームの全プロジェクトの標的であり未解決。FICHE ADDENDUM 8 も「Conjecture 1 の完全証明 = (RES) の even-orbit 一様証明ただ一点」と整合。 |
| **Conjecture 2**（行195） | p(3,1,1) 型は rational-derived 不可 | **[CONJ]** | 予想として提示（証明なしが正状態）。Note Added in Proof（行892）で Flynn 1999 手稿が証明主張→後に Flynn 2001（金庫 `01_flynn2001.pdf`）として公表。論文内の地位は予想で正しい。 |
| **Theorem 2**（行228-245） | Conj 1&2 が真なら n≥5 で D(n)={xⁿ,xⁿ⁻¹(x-1)} | **[SOUND]**（条件付き、明示的） | 帰納法の proof を追跡: 基底 n=5 は Thm1・Conj2・二次導が p(1,1,1,1) 型を持つ→Conj1、で処理; 帰納段は正当。条件「if Conj1&2」は本文で明示され誠実。含意そのものは健全。 |
| **Theorem 3**（行353-362） | 2階・3階導が Z 分解する整数四次の径数付け | **[SOUND-MC]** | `id_check.log`(S6): 3·dx²=dA²+dB²+dC² と da=u(u-v-w)-2vw 等の恒等式を厳密確認。conic 3x²=A²+B²+C² の弦法が全解を与えるのは標準。 |
| **Theorem 4**（Schulz, 行374-378） | x³+Px+Q が 3 有理根 ⟺ 有理根1つ ∧ -3((P/3)³+(Q/2)²)=□ | **[SOUND-MC]**（外部引用, 再定式化を検算） | 外部（Schulz 1991）。`misc.log`: Res(f,f')=108((P/3)³+(Q/2)²) を厳密確認→BM の「Δ(f)=-□」への言い換え(-3(...)=-Res/36)も確認。 |
| **Theorem 5**（Mordell, 行388-398） | X²+27Y²=Z³ の全解 (½G,⅓f,H) | **[SOUND-MC]**（外部, 恒等式検算） | 外部（Mordell）。`id_check.log`(S7): (G/2)²+27(f/3)²=H³ を多項式恒等式として厳密確認。 |
| **Theorem 6**（行402-441） | x³-px+q が 3 相異・互素・整数根 ⟺ 4p³-27q²=r²,(p,q)=1,2\|q (r≠0) | **[SOUND-MC]**（主等式検算; 逆向き排除の帳簿に軽微な不備） | `id_check.log`/`resolve.log`: 順向き 4p³-27q²=[(a0-b0)(a0-c0)(b0-c0)]² を確認（**BM 行417 の p=-(a0²+a0b0+b0²) は符号誤植**; 次行の gcd 計算では正の形を使用—自己矛盾で誤植確定; 正号なら恒等式成立）。逆向き因子分解 x³-Hx+(2/3)f=[x-(2u+10v)][x-(u+6v)][x+(3u+16v)] を厳密確認。**軽微な不備**: BM の排除条件「u/v=-4,-5,-6 が各々(p,Q)=1に矛盾」を再現できず—u/v=-4,-6 は gcd(p,Q)=4 で確かに矛盾するが **u/v=-5 は (p,Q)=(1,0), gcd=1 で矛盾せず**（退化 x³-x=x(x-1)(x+1) を与える）。定理の真偽には影響しない（p∈{1,4}の退化小ケース）が排除論法の記述は不正確 `misc.log`＋インライン検算。 |
| **Table 3**（行584-589） | z=D6(a,b) の停留点3個と型 | **[SOUND-MC]** | `id_check.log`(S9): (0,0),(1,1)=極小(値0), (1/2,1/2)=鞍点(値1/2); Hessian (18,-9,18)/(9/8,-39/8,9/8)/(18,-9,18) と grad=0 を全て厳密確認。 |
| **Theorem 7**（行624-630） | 全 rational-derived 四次は ⟨X*⟩ を法として D*(4)={x⁴}∪{x²(x-1)(x-a)\|a=a(P),P∈E(Q)} に同値 | **[GAP]** | 当方確定済み・本ジョブは整合確認のみ。§2.2.4 の proof は **「四次相異根の rational-derived 四次を垂直平行移動すると残り2根 r,s が有理になる」の橋が仮定されており導出されていない**（ADJUDICATION P1: 穴は T2=結論そのもの; P2: kernel は T9 で停止、橋は def のまま [OPEN]、有理witness (13/34,-39/17,13/17) で反証; P7: 主張レベルの K-類似が Stroeker の四次上 K=Q(√3441) で偽 `not_T0_claim_K` std-3）。**構成部品は健全**: 平行移動設定・T4・Δ(f')=-16 D6・ΔF 因子分解は厳密（下記 S9 参照）。地位は Conjecture 1 と絡む条件付き。**FICHE 整合**: FICHE は reduction を [P-lit] 扱いし下流で Conjecture 1 を標的化—矛盾なし。 |
| **Table 4**（行821-832） | E:z²=w(w-6)(w+18) の類数1虚二次体上 rank | **[SOUND-MC]**（全9行一致） | `curves.log`+`rank_unruly.log`: Birch 捻れ恒等式 rk[E/Q(√m)]=rk[E_m/Q]+1 で全9行を再現。m=-1,-2,-3,-7,-11,-19,-43 は厳密 twist rank; **BM が「手強い」と明記した m=-67,-163** は 2-descent が Sha[2] で bound (0,2) に留まるが analytic rank 0→pred 1 で一致（BM 自身の困難と符合）。 |
| **Table 5**（行845-861） | E の実 euclidean 二次体上 rank | **[GAP]（1行に真の誤り）／他15行[SOUND-MC]** | `finish.log`+`m33.log`: 16行中15行が一致。**m=33 は BM の値 rank 1 が誤り、真値は 2**（二重確認: (i) 捻れ E_33 は厳密 rank 1・bound(1,1)・analytic 1・生成元(-35:240:1); (ii) K=Q(√33) 上で直接 EK.rank()=**2**・独立生成元2個明示）。従って rk[E/Q(√33)]=1+1=2≠BMの1。1999年 apecs 計算での生成元見落としと推測。m=57 は「手強い」体で analytic rank 0→pred 1 で一致。 |

### 無番号だが proof 内容を持つ主要結果

| 主張 | ステートメント（短縮） | 判定 | 根拠 |
|---|---|---|---|
| §2.1 の D*(3) 結果（行291-301） | 3相異根の rational-derived 立方は全て x²(x-1) に同値; D*(3)={x³,x²(x-1)} | **[SOUND-MC]** | `id_check.log`(S2): a=w(w-2)/(w²-1) で a²-a+1=((w²-w+1)/(w²-1))² を厳密確認（∆(∆F)=16(a²-a+1)³ が恒等的に平方）; Δ(F) 立方公式も一致。 |
| §2.2.4 の判別式解析（行561-611） | ∆F=-2¹²(a-b-1)²(a-b+1)²(a+b-1)²D6³, Δ(f')=-16D6, D6≥0 | **[SOUND-MC]**（部品）＋**印字誤植1件** | `id_check.log`/`resolve.log`(S9): ∆F の主係数256, Δ(f')=-16D6, ∆F(resultant規約)=-2¹² sym D6³（行568）を厳密確認。**行611 の 2⁸ は誤植**（正しくは前因子1: ∆F=sym·Δ(f')³; Δ(f')=-16D6 を代入すると行568に一致）—チーム P6 と独立に確認。**D6≥0** は真（`d6nonneg.log`: [-3,3]²格子 min=0・大値標本全正・対角 D6(t,t)=4t²(t-1)²(t²-t+9/4)≥0）だが **BM の Table3 停留点論法だけでは大域非負を示せない**（チームの kernel SOS 証明書 [P] で厳密補完）。 |
| §2.3 五次(triple root) 解析（行633-756） | C:z²=9w⁶+195w⁴+975w²+1125 の Jacobian J(Q)≅(Z/2)²×Z²; 有限個の p(3,1,1) | **[SOUND-MC]** | `id_check.log`(S11)+`curves.log`: 判別式条件(5) の3因子 disc; 変換で C を厳密確認; E1:z²=w(w+30)(w+120), E2:z²=w(w-150)(w+450) は **各 rank 1・tors Klein4**、元の立方 9w³+195w²+975w+1125 等と Q-同型; D:y²=(x²+15)(x²+45)(x²+135) の **disc=±2²⁶·3²²·5¹⁵**、点(3,432)、**#J(F_7)=64・#J(F_41)=1296**(gcd 16); Cassels写像8元が誰も (Q*)²×(Q*)² に入らず A∉ker(µ)。Faltings/Chabauty 不適用(rank2>1)の記述も誠実。 |
| §2.3 の Bombieri 有効上界 #D(Q)<4·7²(1+log₂γ(D))（行753-756） | 有理点数の有効上界 | **[UNCHECKED]** | Bombieri [2] の有効境界に依存、本ジョブでは γ(D) 未計算。 |
| §3 の a写像対応（行792-880） | E(k) ↔ k-derived 四次の対応; 2-isogeny; Q(√3)例 | **[SOUND-MC]** | `curves.log`(S12): a写像で 9a²-6a+9・9a²-14a+9 が n·P(n=±1,±2,3)で共に平方(n=2で a=90/77); E は Z²=W(W²-24W+576) と 2-isogenous; **P=(18-12√3,144-72√3)∈E(Q(√3)), a(P)=1, a(-P)=(37-20√3)/13** で x²(x-1)(x-a(-P)) が Q(√3)-derived(1・2階導 K 上分解)を厳密確認; §3 の chord 解・81q⁴-…=□ 恒等式も確認(S12)。 |
| Note Added in Proof（行892） | Flynn 手稿が Conjecture 2 を証明主張 | [N/A]（書誌注） | 後の Flynn 2001 として公表（金庫内 01_flynn2001.pdf）。 |

---

## 2. 誤植・誤り一覧（正直報告）

1. **行94 Obs 1**: 「Z[x]の全多項式は Q-derived」は文字通り偽（反例 x²+1）。非形式的注記。[GAP]
2. **行417 Theorem 6 proof**: `p = −(a0²+a0b0+b0²)` の**符号誤植**（次行の gcd 計算は正号を使用、
   自己矛盾）。正号で恒等式成立。定理は健全。
3. **行611 Theorem 7 proof**: `∆F = 2⁸(…)²Δ(f')³` の**前因子誤植**（正しくは 1;
   行568 と整合させると Δ(f')=-16D6 経由で -2¹² 形になる）。チーム P6 と一致。
4. **Table 5, m=33**: **真の数値誤り**。BM は rk[E/Q(√33)]=1 と記載するが**真値は 2**
   （twist rank 1 + base rank 1; K 上直接計算 rank 2, 二重確認）。
5. **Theorem 6 proof の排除論法（行439-441）**: 「u/v=-4,-5,-6 が各々(p,Q)=1に矛盾」の
   **u/v=-5 は矛盾しない**（(p,Q)=(1,0), gcd=1; 退化 x³-x を与える）。定理の真偽に無影響だが
   排除記述は不正確。[軽微な proof gap]

## 3. Theorem 7 の GAP と FICHE の整合（手順3）

ADJUDICATION.md（repo/evidence, Lean kernel 裏付け, STEPS freeze 後の全判定）の結論:
Theorem 7 の printed proof は survey であって demolition ではない。健全に残るのは
平行移動設定・T4・Δ(f')=-16D6・T6結論(より強い解析不要形で再証)・T7a(自己完結再証)・
T7b の代数核。**残らないのは「r,s が有理」への橋—それは存在せず(P2)、仮定されていた(P1)。**
FICHE_carrillo.md は reduction を一貫して [P-lit]（BM Thm7）扱いとし、下流研究では
Conjecture 1 (=(RES) の even-orbit 一様性) を単一の残点として標的化。**両者は矛盾なく整合**
— Theorem 7 の穴は「橋の非存在」、その穴を埋める内容は Conjecture 1 と本質的に同一、という
描像で一致する。

## 4. 総括

- 計算可能な代数的主張（Theorem 1,3,4,5,6 の核恒等式, Table 1,2,3, §2.1/§2.2.4/§2.3/§3 の
  部品）は**全て Sage で独立に検算し健全**（machine-checked）。
- **予想 (Conj 1,2) は予想として正しい状態**。
- **Theorem 2 は明示的条件付き定理として健全**。
- **Theorem 7 は proof に GAP**（当方確定済み・FICHE と整合）。
- **新発見の誤り2件**: (a) Table 5 の m=33 rank は真に誤り（真値2, 二重確認）;
  (b) Obs 1 は文字通り偽。加えて誤植3件（行417符号・行611前因子・排除論法u/v=-5）。
- **[UNCHECKED]**: Bombieri 有効上界 (§2.3 末) のみ。
