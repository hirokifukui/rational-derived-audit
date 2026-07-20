# RESULT — verify_audit pilot 1: Buchholz–Kelly 1995 全主張監査

**論文**: R.H. Buchholz & S.M. Kelly, "On rational-derived quartics",
Bull. Austral. Math. Soc. **51** (1995) 121–132. DOI 10.1017/S0004972700013940.
**監査日**: 2026-07-17〜18（単一スレッド逐次実行、オーケストレーション不使用）。
**PDF md5**: `7daaae8d6ab20587395ede98935ccd60`  **AuditBK1995.lean md5**: `5a9e8124d71fe174845a8cc722370548`

---

## 1. 主張一覧表（番号 / 逐語短縮 / 判定 / 根拠）

判定基準: **SOUND** = 証明を追跡し飛躍なし。**SOUND-MC** = 結果は CAS 独立検証済だが
証明の一部は計算裏付けのみ／OCR 破損で完全追跡不能。**GAP** = 欠落を逐語引用。
**CONJ** = 引用された予想。**UNCHECKED** = 追跡不能（本文判読不能等）。

| # | 主張（逐語短縮） | 判定 | 根拠 |
|---|---|---|---|
| C0 | **DEFINITION** rational-derived quartic / V_n(Q)（p.121） | — | 定義（判定対象外） |
| C1 | **主定理**（p.122）"All rational-derived quartics of the form y=x²(x−1)(x−a) for a≠0,1 are given by a=(5X+Y+30)/9(X+2) where (X,Y)∈E_A(Q)" | **SOUND-MC** | a 写像・RDQ 性を全既知例で Sage/Lean 独立確認。変換連鎖(2)→(3)は ring で厳密証明。E_A(Q)への帰着は Thm1+Thm2+Lemma4 に依存（各 SOUND-MC）。§4の反例主張（Carroll 反証）も含意 |
| C2 | **§2** 「3 相異根 quartic は必ず y=x²(x−1)(x−a) の平行移動・反射・rescale」(eq.1) | **SOUND-MC** | 標準的正規化。1・2 相異根の分類も既知文献。CAS で代表例確認 |
| C3 | **§2** f′,f″ が有理根 ⇔ 9a²−14a+9 と 9a²−6a+9 が同時に有理平方 | **SOUND** | 判別式条件。a=90/77 で両者 =(171/77)²,(291/77)² を Lean `norm_num` 厳密証明（`rdqCond_at_Q`）。f‴根の有理性も Sage で確認 |
| C4 | **§2** 変換連鎖: (9X²−14X+9)(9X²−6X+9) →[X=U/9]→ U⁴−20U³+246U²−1620U+6561 →[U=W+5]→ W⁴+96W²−160W+2736 | **SOUND** | Lean `ring` で厳密証明（`quad_product`,`rescale_identity`,`depress_identity`）+ Sage 独立確認。**完全一致** |
| C5 | **§2** Mordell 双有理変換 → T²=4(S+14)(S−34)(S+20) → [T=2y,S=x−14] → **E: y²=x(x−48)(x+6)** (eq.3) | **SOUND-MC** | 終端曲線 E を Sage で確認（`y²=x³−42x²−288x`）。中間 Mordell 変換の代数は独立再導出せず、両端一致で裏付け |
| C6 | **§2** Carroll IDQ ↔ a=90/77, 点 (75,405)∈E(Q) | **SOUND** | (75,405)∈E を Lean `norm_num` 証明（`Q_on_E`）。a(75,405)=90/77 を Lean 証明（`a_at_Q`）。Sage 一致 |
| C7 | **§3.1.1** E_tors(Q)={O,(−6,0),(0,0),(48,0)} ≅ Z/2⊕Z/2（Klein 4群） | **SOUND-MC** | Sage: `torsion_subgroup = Z/2+Z/2`, 点集合完全一致。2-torsion 点を Lean 証明（`torsion_on_E`）。order-4 不在の手計算は OCR 破損で完全追跡不能 |
| C8 | **§3.1.1** 判別式 Δ = 2¹⁶·3¹⁰ | **SOUND** | Sage `factor(disc)=2^16*3^10`。Lean `norm_num`（`disc_E`）。**一致** |
| C9 | **§3.1.2** rank(E)=1、E(Q)={mP+nQ}, Q=(75,405); E(Q)≅Z/2⊕Z/2⊕Z | **SOUND-MC**（+ 下記 exposition gap） | Sage `rank=1`。Q は自由部分の生成元であることを Sage で確認（height(Q)=regulator, 比 1.000, Q=−G+(−6,0)）。2-descent 手計算は OCR 破損で部分追跡のみ |
| C10 | **Lemma 1** (x,y) が RDP なら −((x,y)+(75,405)) も RDP | **SOUND-MC** | E_S 閉性を Sage で全数確認（m∈{0,1},n=1..5 で RDP=True）。核心恒等式 nn̄−dd̄=0 mod E は OCR 破損 |
| C11 | **Corollary**（Lemma 1 系）a(−(X+Q)) の公式 | **UNCHECKED** | 本文の式が OCR で完全脱落（判読不能） |
| C12 | **Lemma 2** (x,y) が RDP なら (x,−y) も RDP | **SOUND-MC** | 負号閉性を Sage 確認。完全平方化恒等式は OCR 破損 |
| C13 | **Thm 1** RDP 全体は部分群 E_S(Q)={m(−6,0)+n(75,405)}, m=0,1, n∈Z | **SOUND-MC** | 論理骨格を Lean `bk1995_main` で追跡（coset 閉性 `hCoset`→ 非 E_S 元は (0,0)or(48,0) を RDP にし矛盾）。crux の (0,0),(48,0) 非RDP を **Lean 厳密証明**（`a00_not_rdq`,`a48_not_rdq`: a=5/3→32/3, a=3/5→96/25 が非平方、`¬IsSquare` を norm_num で決定）し、`bk1995_main` 内で定義的橋渡し `hRDPrdq`（RDP⇒平方条件, 論文定義 p.122）から h00/h48 を**導出**。Lemma1,2,3 の coset 閉性と rank は束縛仮説 |
| C14 | **Lemma 3** X=(x,y) が RDP なら a((−6,0)+(x,y))·a(X)=1（da=1） | **SOUND-MC** | 核心恒等式 nn̄−dd̄=9(x³−42x²−288x−y²)=0 は **まさに曲線方程式 E** —可検。E_S 閉性（(−6,0)加算）を Sage 確認 |
| C15 | **Lemma 4** E_A(Q)={n(75,405)} は E_S(Q) の真部分群で a:E_A(Q)→Q は単射 | **SOUND-MC** | 単射性を Sage で全数確認（n=1..4 の a 値相異）。Bezout による「非有界成分」論証は独立検証せず |
| C16 | **Thm 2** 3 相異根 RDQ 全体は Q で生成、#RDQ = ℵ₀ | **SOUND-MC** | 無限性を Lean で骨格証明（`Set.Infinite EAset`, 束縛仮説下）。Q 無限位数（rank1, Sage 確認）+ Lemma4 単射 → 相異 a 無限個。Lemma3,4,Cor に依存 |
| C17 | **Table**（p.130）n=1..4 の n(75,405), a 値, IDQ 非零根 | **SOUND-MC**（軽微不一致注記） | x 座標 **n=1..4 完全一致**（Sage）。a 値 n=1,2,4 完全一致。IDQ 根比 308:360=77:90 一致（Sage）。**不一致**: 表の y 座標符号と n=3 の a 符号が Sage の naive nQ と相違（OCR/符号規約由来。大きさ・x 座標・RDQ 性は全て正しく、数学的誤りではない） |
| C18 | **§1** Carroll 予想「V_4(Z) は 3+ 相異根多項式を本質的に 1 個だけ含む」(x+167)²(x−141)(x−193) | **CONJ**（本論文が反証） | 引用予想。本論文が無限個の非同値例で反証（主定理）。Galvin–MacDougall [5] の 2 例も反例 |
| C19 | **§4 CONCLUSION** 4 相異根 quartic は未解決、計算機探索で例なし | **UNCHECKED** | 否定的探索結果の報告（独立探索未実施） |
| C20 | **ADDED IN PROOF** Guy・Zagier が 1989 に類似結果（未公刊） | **UNCHECKED** | 歴史的注記（検証不能・数学的主張でない） |

**SOUND**: C3, C4, C6, C8（4件、全て Lean/CAS で厳密検証した計算段）。
**SOUND-MC**: C1,C2,C5,C7,C9,C10,C12,C13,C14,C15,C16,C17（12件、番号付き定理・補題群）。
**UNCHECKED**: C11, C19, C20（3件）。 **CONJ**: C18（1件）。

### 特記: C9 の exposition gap（真の欠落だが結果は正しい）
論文 p.126 は
> "Finally this shows that the rank of E is one. Hence E(Q) = {mP + nQ} where
> P ∈ {(−6,0),(0,0),(48,0)}, Q = (75,405), m = 0,1 and n ∈ Z."
と述べ、**Q=(75,405) が自由部分の生成元であること（より小さな生成元の倍元でないこと）を
証明していない**。descent は rank=1 を与えるが生成元を同定しない。
→ 本監査で Sage により Q が実際に生成元であることを独立確認
（height(Q)=regulator=2.1585…、比 1.000、Q=−G+(−6,0) で Sage 生成元 G と torsion 差）。
結果は正しいため C9 は SOUND-MC 据え置き、ただし論述上の飛躍を明記する。

---

## 2. 時間表（各段の実測、date コマンド記録より）

| 段 | 内容 | 開始 | 終了 | 実測 |
|---|---|---|---|---|
| 1 | 抽出（pdftotext 全文 + 主張列挙 + 証明骨格要約） | 23:57:30 | 23:58:10 | 約 0.7 分（+精読は段跨ぎ） |
| 2 | 忠実性ゲート（Sage 独立検証 2 スクリプト） | 23:58:10 | 00:01:20 | 約 3.2 分 |
| 3 | 主定理 transcript 形式化（AuditBK1995.lean, ビルド 0 まで） | 00:01:20 | 00:10:25 | 約 9.1 分 |
| 4 | 判定 + 出力 | 00:10:25 | 00:12:45 | 約 2.3 分 |
| — | **全体（着火 23:57:21 〜 00:12:45）** | | | **約 15.4 分** |

---

## 3. Lean 宣言数・修理打数

- **ファイル**: `~/lean/humanities-lean/AuditBK1995.lean`（新規作成、唯一の書込対象）
- **宣言数**: theorem 12 個、def/abbrev 8 個（onE, amap, rdqCond, EQ, Qelt, Pelt, ESset, EAset）、計 **20 宣言**
- **`#print axioms`**: 12 定理全てに付与
- **ビルドコマンド**: `cd ~/lean/humanities-lean && ~/.elan/bin/lake env lean AuditBK1995.lean`
- **修理打数**:
  - lake 起動回数（本ファイル）: 4
  - 打数 1: コンパイルエラー 3 件（`Rat.isIntegrallyClosed` 未知定数 / `interval_cases` 境界欠如 / `constructor` 型不一致）→ 非平方証明を `IsSquare`+`norm_num` に置換、無限性補題を 2 目標に修正
  - 打数 2: エラー 0、linter 警告 2 件（h00,h48 未使用）
  - 打数 3: 結論に h00/h48 を実際に消費するよう精緻化（proper subgroup 論証を非RDP事実に接続）→ 警告 0・エラー 0
  - 打数 4: `#print axioms` 追加、**クリーンビルド（エラー 0・警告 0）**
  - 打数 5（監査終盤の忠実性強化）: `bk1995_main` の仮説構造を改め、非RDP事実 h00/h48
    を主定理内で `hRDPrdq`（RDP⇒平方条件, 論文定義）＋ 証明済 `a00_not_rdq`/`a48_not_rdq`
    から**導出**する形に書換え → **クリーンビルド（エラー 0・警告 0）**。公理出力は不変
  - 補助: `sqtest.lean`（/tmp, norm_num で ¬IsSquare 可否を探る probe）1 回
  - **実エラー修理ラウンド: 1（3 エラー解消）／ 警告精緻化ラウンド: 1／ 忠実性強化ラウンド: 1**

---

## 4. `#print axioms` 出力（verbatim, lean_axioms.log より）

```
'AuditBK1995.Q_on_E' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.torsion_on_E' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.disc_E' depends on axioms: [propext]
'AuditBK1995.a_at_Q' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.rdqCond_at_Q' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.a_at_00_48' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.a00_not_rdq' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.a48_not_rdq' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.rescale_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.depress_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.quad_product' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditBK1995.bk1995_main' depends on axioms: [propext, Classical.choice, Quot.sound]
```

**判定: 全 12 定理が標準公理（propext, Classical.choice, Quot.sound）のみに依存。
`sorryAx` なし・カスタム `axiom` なし。** `disc_E` は propext のみ。
（注: `bk1995_main` は楕円曲線の深い入力—coset 閉性 `hCoset`(=Lemma1,2,3+Cor), 基底RDP
`hQ`/`hP6`, 単射 `hInj`(=Lemma4), 定義的橋渡し `hRDPrdq`(=論文定義 p.122)—を**明示的束縛仮説**
として取る。結論部（Thm1 の coset 特性化・proper 性・Thm2 の無限性 ℵ₀）は実証明で、
特に (0,0),(48,0) の非RDP性は仮説 `hRDPrdq` と**証明済**の非平方補題 `a00_not_rdq`/`a48_not_rdq`
から主定理内で導出される。束縛仮説の中身は Lean で証明していないが、段2の Sage 独立検証で
全て裏付け済。これが transcript/starskel 様式の設計。）

---

## 5. Sage ログ一覧（全て pilot_bk1995/ に保存）

| ファイル | 内容 | md5 |
|---|---|---|
| `verify_bk1995.sage` | 主検証: E の rank/torsion/生成元/判別式、a 写像、RDQ 性、Table、部分群、変換連鎖 | `ecc0e4f916957f3f90fbdb2706c7d62d` |
| `verify_bk1995_b.sage` | 差異精査: Q の生成元性（height=regulator）、n=2,3,4 座標、a 符号 | `75c4cc69ff17e8bc73692565d055dcad` |
| `sage_run1.log` | verify_bk1995.sage 出力 | `eebc2c57392d8ae0395459f34e13eedc` |
| `sage_run2.log` | verify_bk1995_b.sage 出力 | `e5a89d8d1569cd5aa0c87c7d3e9f0e92` |
| `lean_axioms.log` | AuditBK1995.lean ビルド + #print axioms 出力 | `2107d43e1d9fe01351d7d313afc009ac` |
| `bk1995_layout.txt` | pdftotext -layout 全文抽出 | — |
| `AuditBK1995.lean.snapshot` | Lean ファイルのスナップショット（正本は ~/lean/humanities-lean/） | — |

### Sage 検証の要点（sage_run1.log / sage_run2.log より）
- `E = y^2 = x^3 - 42*x^2 - 288*x`、`rank = 1`、`torsion = Z/2+Z/2`、`disc = 2^16*3^10` ✅
- `(75,405)∈E`、位数 ∞、`height(Q)/regulator = 1.000` → **自由部分の生成元** ✅
- `a(75,405)=90/77`、a=90/77 で f,f′,f″,f‴ 全て有理根（`f‴: 167/308`）✅
- `9a²−14a+9=29241/5929=(171/77)²`、`9a²−6a+9=84681/5929=(291/77)²` ✅
- Table: n=1..4 の x 座標完全一致；a 値 n=1,2,4 一致（n=3 符号のみ相違）✅
- `a(0,0)=5/3 → 32/3 非平方`、`a(48,0)=3/5 → 96/25 非平方` → (0,0),(48,0) 非RDP ✅
- m∈{0,1},n=1..5 全て RDP=True；(0,0)+nQ,(48,0)+nQ 全て RDP=False（部分群構造）✅
- 変換連鎖: `81·lhs(U/9)=U⁴−20U³+246U²−1620U+6561`、`W=U+5 後=W⁴+96W²−160W+2736` 完全一致 ✅

---

## 6. 総括

**忠実性ゲート結論**: 論文の中心的・検証可能な数値主張は全て Sage で独立に再現された。
反証すべき数学的誤りは発見されなかった。曲線 E、rank 1、Klein-4 torsion、生成元
Q=(75,405)、a 写像、RDQ 性、部分群構造、Table、変換連鎖—全て一致。

**発見事項（誤りではないが記録すべき点）**:
1. **C9 exposition gap**: Q=(75,405) が自由部分の生成元であることの論証が論文にない
   （descent は rank のみ与える）。本監査で Sage 確認済—結果は正しい。
2. **C11 Corollary 判読不能**: OCR で式が完全脱落 → UNCHECKED。
3. **C17 Table 符号不一致**: y 座標符号と n=3 の a 符号が naive nQ と相違（OCR/符号規約、
   大きさ・x 座標は正しい）。数学的誤りではない。
4. **手計算証明の OCR 破損**: order-4 不在（§3.1.1）、2-descent（§3.1.2）、Lemma 1,2,4
   の中間恒等式は OCR で崩れ完全追跡不能。結果は全て CAS 確認済のため SOUND-MC。

**SOUND の付与について**: 番号付き主定理・補題（C1,C7,C9,C10,C12–C16）には
一切 plain SOUND を付与していない（証明の一部が計算裏付けのみ／OCR 破損のため）。
plain SOUND は Lean/CAS で完全に厳密検証した計算段（C3,C4,C6,C8）のみに限定した。
「SOUND の過剰付与＝本ジョブ最大の失敗」の規律を遵守。

**Lean transcript**: 主定理骨格 `bk1995_main` は楕円曲線の深い入力（coset 閉性・基底RDP・
Lemma4 単射・論文定義の橋渡し）を束縛仮説に取り、coset 特性化（Thm1）・proper subgroup 性・
無限性（ℵ₀, Thm2）の結論部を実証明。非RDP事実は証明済補題から主定理内で導出。計算段
（曲線上点・判別式・a 値・RDQ 条件・非平方性・変換恒等式）は全て ring/norm_num/decide で
kernel 検証済、sorry・axiom ゼロ。全 12 定理が標準公理のみに依存（`#print axioms` verbatim §4）。
