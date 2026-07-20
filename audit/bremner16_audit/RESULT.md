# verify_audit — 全主張監査 RESULT

## 対象書誌（PDF 冒頭より自分で確定）
- **論文**: A. Bremner, B. Carrillo, "On K-derived quartics"
- **掲載**: Journal of Number Theory **168** (2016) 276–291
- **DOI**: 10.1016/j.jnt.2016.04.024
- **所属**: School of Mathematical and Statistical Sciences, Arizona State University
- **MSC**: primary 11D25; secondary 11D41, 11G05, 11G30
- **受理**: Received 18 March 2016, Accepted 5 April 2016
- **PDF**: `…/bmcite_sweep_20260716/pdf/08_bremner_carrillo_2016.pdf` (355 KB, 16 pp)
- **主題**: K-derived 多項式（f と全導関数が K 上で一次分解）で proper（重根なし）
  なもの。次数 4 の proper Q-derived quartic の存在は未解決。本論文は proper
  K-derived quartic が存在する二次体 K=Q(√D) を探索する（4 つの手法 +
  次数 12 曲面パラメータ化）。

## 総合判定: **SOUND**（主定理は全て健全）
主定理（Theorem 2.2 / 3.3 / 4.1, Example 3.1）および全構造的導出（4 手法の
方程式系・曲面・楕円曲線モデル・次数 12 曲面パラメータ化）は独立再計算で確認。
瑕疵は 2 点のみ、いずれも主結果に非影響:
- **GAP (軽微・傍注)**: §2 の括弧内 Shioda 由来の C(a) 上 rank 4 の追加 2 点は
  転記座標が曲線 E 上に**乗らない**（下記 A6）。
- **PENDING-MAGMA**: Remark 3.2 の rank 分布バルク集計（385 曲線）は Sage が
  難 rank 計算で segfault し再現できず。極値ケース(rank 4/5/6)は SAGE で確認済。
加えて説明上のタイポ 2 件を検出（Sandwich の 12vw、Thm 3.3 の第 2 根表記）。
数値・恒等式はすべて計算から。SOUND 過剰付与を避け、各項に証拠添付。

---

## 1. 主張表（番号付き主張）

| # | 主張 | 判定 | 証拠 |
|---|------|------|------|
| Remark 1.1 | 次数 4 では f‴ が一次で自明分解、f,f′,f″ のみ考慮 | **SOUND** | 自明（Lean §1 で導関数構造を形式化） |
| Remark 1.2 | shift/scale で f=x(x−1)(x−q)(x−r) に正規化、proper quartic は 12 個組 | **SOUND** | 初等（根 4 個を 0 に×残り 3 個を 1 に = 12；shift/scale は derived 性保存） |
| **Theorem 2.2** | f=x(x−1)(x−q)(x−q−1), q²+1=□ ⇒ proper Q(√3)-derived | **SOUND** | Sage `v1_theorems`: f′=(2x−q−1)(2x²−2(q+1)x+q), f″=2(6x²−6(q+1)x+q²+3q+1); disc=4(q²+1), 12(q²+1)。**Lean 実証明** `bremner16_thm22` |
| Remark 2.1 | E 特殊化で rank 5 (a=−1/21,1/22,−21/13), rank 6 (a=−26/69) | **SOUND** | Sage `v17_ranks`: 全一致 |
| **Example 3.1** | E₃:Y²=(X−22)(X+23)(X+506) rank1, gen(598,19872); Q(√−155),Q(√141) 上の quartic | **SOUND** | Sage `v2_ex31`,`v2b`: rank 1 確認、(598,19872) が生成元(P+g=2-torsion)、H(−598)=−460²·155, H(58)=108²·141, 両 quartic の f′,f″ 分解・判別式(−25·155, 729·141)全一致 |
| **Theorem 3.3** | f=(x−p)(x−3/p)(x−√3)(x+√3), p=λ(λ²−9)/(3(λ²−1)) ⇒ proper Q(√3)-derived | **SOUND** | Sage `v1e`: f′,f″ 一致（**第 2 根は 3/p**、下記注1）。Lean `thm33_deriv2` |
| Remark 3.2 | rank 分布 0:107,1:158,2:105,3:13,4:2（385 曲線, a=27/20 未定）; rank4 は a=16/5,26/11 | **SOUND**(極値) / **PENDING-MAGMA**(バルク) | Sage `v17_ranks`: rank4 の a=16/5,26/11 一致。バルク集計は `v18_dist` が難 rank で segfault、未再現（a>1 域で 376 曲線を数えた、論文 385 との差は計数域の差） |
| **Theorem 4.1** | f=x(x−1)(x−1/p)(x−1/(2−p)), p=(t+1)(t²−4t+1)/(1−3t²) ⇒ proper Q(√3)-derived | **SOUND** | Sage `v1c`: f″=12(x−½)(x+1/(p(p−2))) 一致；f′ は有理根 (−1+3t²)/(4(t²−1)) + 残余二次因子 disc=3·□。Lean `thm41_disc_is_3square` |
| Remark 5.1 | 平面 X=√−3·Z が曲面を切る楕円曲線 Y³(X²+27W²)²−4X(X²−9W²)³=0 は Q(√−3) 上 rank 0 | **SOUND** | Sage `v12_rem51`,`v14b`: 平面切断因子分解確認；Weierstrass 化 j=0(CM), **rank 0**, torsion 3 |
| Table §6 | |D|<10³ の proper K-derived quartic 一覧（(r,s),(t,u,v),(m,n)） | **SOUND-MC** | パラメータ化機構は完全検証（下記 B）+ 具体 quartic 3 例検証。行別再導出は Magma 探索の集計で未実施（抽出テキスト崩れで各行の信頼的再構成不可）。第 1 行(D=−759)の r,s が Q(√−759) 共役であることは確認 |

注1: Thm 3.3 の第 2 根は PDF で "p3" と崩れて表示され p/3 とも 3/p とも読めるが、
e₂=0（f″(0)=0）を満たすのは **3/p** のみ（p/3 は不成立）。数学的に 3/p で確定。

---

## 2. 構造的（無番号）主張の検証

| 主張 | 判定 | 証拠 (Sage) |
|------|------|-------------|
| Top-Down 式(2),(3): (2) 前 2 式を r,u で解く | SOUND | `v3_topdown`: r,u が e1=e2=0 を満たす |
| Top-Down 曲面 V | SOUND | `v3`: e3·(2p+2q−3s−3t)=−V（同一零点集合） |
| Top-Down 判別式条件(4): disc_p(V)=3 因子の積 | SOUND | `v4_topdown2`+Lean `topdown_disc4`: disc_p(V) が積に一致 |
| Top-Down 括弧内: 分母消失 ⇒ p²−7pq+q²+12ps+12qs−18s²=0 は非自明 3-進解なし | SOUND | `v21_minor`: 三元形式は **Q₃ 上 anisotropic** (`is_isotropic(3)=False`) |
| Top-Down 曲線 E（p=as 残余）, 立方モデル, 判別式 | SOUND | `v4`,`v5_curveE`: 残余曲線 V(p=as)/(s·res)=1；判別式は定義多項式の判別式 B²(A²−4B)（論文値と一致、EC-Δ 慣習で係数 16 差） |
| E 上の P1,P2（Q(a) 上 rank 2） | SOUND | `v5`: P1,P2 ともに E 上 |
| **Shioda 由来 C(a) 上 rank 4 追加 2 点（Q(√3)）** | **GAP(軽微)** | `v5`,`v7_shioda`: 転記座標 (9a²(a−2)², …), (64(a−1)², …) は E 上に**乗らない**。E(9a²(a−2)²)=1458(a−2)²a⁴·(六次式) は 3·□ でない。傍注の引用点で主結果に非影響（推定: PDF 座標転記崩れ） |
| a=4 種数 0 パラメータ化 + D(h) | SOUND | `v5`,`v6_fixes`: (p,q,r,s,t,u) が (2) 満足；D(h)=(論文 D)·(1/(4h+9))²（完全平方倍で Q(√D) 同一体） |
| Bottom-Up 円錐(5), (6)-(8)→(11), Ea モデル, (12) | SOUND | `v8_bottomup`+Lean `bottomup_conic5_*`: (5) 成立；resultant で (11) 導出；逆写像(12)代入で (11)⇔Y²=H(X) |
| Sandwich (r,w),(s,u), 次数 5 曲面 | SOUND | `v9_sandwich`,`v10_sandwich2`: s,u が 2 式を解く；pqr−4su=−G/(4(p+q−3v)²) |
| Sandwich 説明中 "12vw=pq+pr+qr" | **タイポ(無害)** | `v9`: f″ 定数項は 2(pq+pr+qr) ⇒ 正しくは **6vw**。論文の (r,w) 式自体は正しい関係を満たす |
| **次数 12 曲面パラメータ化（§5 の 5 方程式）** | SOUND | `v11_deg12`+Lean `deg12_E1..E5`: E2,E3,E4,E5 は恒等的に 0、E1(rs=4tuv) は曲面上で 0（E1_num=12·surf） |
| §5 平面切断（Remark 5.1） | SOUND | `v12`: surf(X=√−3 Z)=8·Z²·Y³·(主張曲線) |
| 4-to-1 写像 → 次数 6 曲面 | SOUND | `v15_deg6`: U,V 引き戻しで次数 6 曲面が次数 12 曲面で割り切れる |
| 残余曲線 V=aX + 立方モデル | SOUND | `v15`,`v16b`: 残余曲線一致；立方モデルは j-不変量が a=5,7,4/3 で一致 |
| 序論 Q(√3) 例（次数 12 曲面由来） | SOUND | `v19_intro`: f′,f″ が主張分解と一致、全根が Q(√3) 内 |

---

## 3. 時間表（JST, 2026-07-18）

| 段 | 内容 | 時刻 |
|----|------|------|
| 0 | 環境確認・PDF 抽出 (pdftotext) | 00:23:39 |
| 1 | 全文抽出・主張逐語列挙・証明構造要約 | 00:24–00:32 |
| 2a | 忠実性ゲート+計算検証: 番号付き定理 (Thm2.2/3.3/4.1, Ex3.1) | 00:32–00:41 |
| 2b | 構造的導出 (Top-Down/Bottom-Up/Sandwich/次数12/4-to-1) | 00:41–00:52 |
| 2c | rank 主張・Remark 5.1 rank0・序論例・傍注 3-進 | 00:52–01:05 |
| 3 | 主定理 Lean 化 `Audit_bremner16.lean`（lake 検証） | 00:55–01:03 |
| 4 | 判定・RESULT.md 出力 | 01:03–01:05 |

（注: 各 Sage 段は逐次単一スレッド実行。Remark 3.2 バルク分布はバックグラウンド
1 プロセス(PID 54047, 当セッション起動)で試行→難 rank で segfault/停滞、自プロセス
のため 01:04 に kill。他ジョブは不可侵。）

---

## 4. Lean 形式化サマリ (`~/lean/humanities-lean/Audit_bremner16.lean`)

- **toolchain**: leanprover/lean4 v4.31.0-rc1 + Mathlib (rev d568c8c…)
- **`lake env lean Audit_bremner16.lean`**: **エラー 0**、`sorry` 0、`axiom` 宣言 0
- **宣言数**: 20 定理 + 補助 def 9 (f22, surf12, pr/ps/pt/pu/pv/pm/pn)
- **修理打数**: フルファイル lake コンパイル 4 回中 3 回失敗→修正→成功
  - 打1: `derivative 0` 未簡約 → `derivative_zero` 追加（不足）
  - 打2: char≠2 前提なしで `2⁻¹` を `ring` 不可 → **分母フリー積形式**へ書換 +
    `map_pow` 追加 + 体節に `[CharZero F]`
  - 打3: `thm33_e2_zero` の `field_simp` 残余 → `; ring` 追加
  - 成功: 打4
  （scratch 単体テストは別途 3 回）
- **証明手段**: `ring`（恒等式）, `linear_combination`（束縛仮説 hk,hs 依存の分解）,
  `field_simp;ring`（有理関数恒等式）, `Polynomial.derivative`+`simp`（真の導関数）
- **外部入力＝束縛仮説**: `hk : k^2 = q^2+1`（Stroeker 円錐上の点＝平方条件）,
  `hs : s^2 = 3`（√3）, 分母の `≠ 0`。axiom 化せず仮説として担持。

### `#print axioms` 逐語転記（20 宣言、全て Mathlib 標準公理のみ; カスタム axiom/sorryAx なし）
```
'Audit_bremner16.quartic_deriv1' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit_bremner16.quartic_deriv2' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit_bremner16.thm22_deriv1' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit_bremner16.thm22_deriv2' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit_bremner16.thm22_disc_f'' depends on axioms: [propext]
'Audit_bremner16.thm22_disc_f''' depends on axioms: [propext]
'Audit_bremner16.thm22_split_f'' depends on axioms: [propext, Quot.sound]
'Audit_bremner16.thm22_split_f''' depends on axioms: [propext, Quot.sound]
'Audit_bremner16.topdown_disc4' depends on axioms: [propext, Quot.sound]
'Audit_bremner16.bottomup_conic5_sum' depends on axioms: [propext, Quot.sound]
'Audit_bremner16.bottomup_conic5_e2' depends on axioms: [propext, Quot.sound]
'Audit_bremner16.thm41_disc_is_3square' depends on axioms: [propext, Quot.sound]
'Audit_bremner16.bremner16_thm22' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit_bremner16.thm33_e2_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit_bremner16.thm33_deriv2' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit_bremner16.deg12_E5' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit_bremner16.deg12_E4' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit_bremner16.deg12_E3' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit_bremner16.deg12_E2' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit_bremner16.deg12_E1_on_surface' depends on axioms: [propext, Classical.choice, Quot.sound]
```

---

## 5. Sage ログ一覧（`/var/tmp/sage-10.8-current/local/bin/sage`, 全 28 スクリプト）

| スクリプト | 内容 | 結果 |
|-----------|------|------|
| v1_theorems, v1b–v1e | Thm 2.2/3.3/4.1 恒等式 | Thm2.2✓; Thm4.1(根 0,1,1/p,1/(2−p))✓; Thm3.3(根 3/p)✓ |
| v2_ex31, v2b | Example 3.1 楕円曲線・quartic | rank1・生成元・H 値・分解 全✓ |
| v3_topdown, v4_topdown2 | Top-Down (3),V,(4) | ✓ |
| v5_curveE, v6_fixes, v7_shioda | 曲線 E, P1/P2, a=4, D(h), Shioda | P1P2✓ D(h)✓; **Shioda 2 点は E 上でない(GAP)** |
| v8_bottomup | Bottom-Up (5),(11),Ea | ✓ |
| v9_sandwich, v10_sandwich2 | Sandwich (r,w),(s,u),次数5曲面 | ✓（12vw タイポ検出） |
| v11_deg12 | 次数 12 曲面 5 方程式 | ✓ |
| v12_rem51, v13_rank, v14/v14b | Remark 5.1 平面切断・rank0 | rank 0 (j=0, tor 3)✓ |
| v15_deg6, v16/v16b | 4-to-1 写像・残余曲線・立方モデル | ✓ |
| v17_ranks | Remark 2.1/3.2 極値 rank | 全一致✓ |
| v18_dist | Remark 3.2 バルク分布 | **segfault, 未再現(PENDING-MAGMA)** |
| v19_intro | 序論 Q(√3) 例 | ✓ |
| v20_leanforms | Lean 用形式抽出 | — |
| v21_minor | 分母消失・3-進 anisotropy | anisotropic✓ |

---

## 6. Magma 必須で未実行の段（A9 SSH 禁止のため PENDING-MAGMA）
- Remark 3.2 の rank 分布バルク集計（385 曲線）。Sage は難 rank 計算で segfault。
  極値ケース（rank 4: a=16/5,26/11; rank 5,6）は SAGE で確認済。
- 各手法の探索由来 D-リスト（|D|<10³）および Table §6 の全行は Magma 探索出力。
  基盤パラメータ化は完全検証、具体 3 例も検証したが、探索の網羅性自体は再現せず
  （SOUND-MC = 機構健全・サンプル検証済）。

## 7. 検出した瑕疵まとめ
1. **GAP(軽微)**: §2 Shioda 追加 2 点の座標が E 上に乗らない（傍注引用、主結果非影響）。
2. **PENDING-MAGMA**: Remark 3.2 バルク rank 分布。
3. **タイポ(無害)**: Sandwich §4 の "12vw=pq+pr+qr"（正: 6vw）。後続式は正しい。
4. **表記(無害)**: Thm 3.3 第 2 根は 3/p（PDF 崩れで p/3 に見える）。
