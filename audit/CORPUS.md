# verify_audit — 問題族全数監査コーパス（Nature essay データ主柱）
発足: 2026-07-17b（Dr. Fukui 裁定「やって」）。
## コーパス定義（凍結）
**族 1: rational-derived / nice polynomials**（1960–2019、全 prestige 勾配を貫く）
機械的境界: BM 2000 の参考文献 + arXiv:1312.1793 の参考文献の和集合のうち、
本問題族（導関数の根の有理性）に関する番号付き主張を持つ全文献。
既知較正点: BM 2000 Theorem 7 = GAP [P 確定済]。
**族 2: Büchi 問題**（小規模）。既知較正点: Xiao §8–9 = GAP 確認済（buchi_xiao）。
## プロトコル（全論文同一）
1. AI 精読で番号付き主張と証明骨格を抽出（時間記録）
2. 忠実性ゲート: ステートメントの CAS 独立検証（既知例・境界例）
3. transcript 形式化: 主定理の骨格 Lean 化（CC 委譲、時間・宣言数・修理打数記録）
4. kernel 監査: #print axioms（claude.ai 専任、CC 自己申告不採用）
5. 判定: SOUND / GAP（逐語引用つき）/ CONJ / UNCHECKED
6. 一本一 fiche + md5 + 全ログ
## 状態
- pilot 1: Buchholz–Kelly 1995 (BAMS 51, 121–132) — 着火 2026-07-17b
- PDF 確保済: BK1995, arXiv:1312.1793（コーパス文献表の源）
- 収集残: Carroll 1989 (Monthly), Chapple 1960, Caldwell 1990, Galvin 1990/94,
  Buddenhagen–Ford–May 1992, Schulz 1991, Graham–Roberts 1989, Zagier 1989 memo,
  Bruggeman–Gush 1980, Griffiths–Hirst 1994（bmcite_sweep 既確保分と突合のこと）

## 監査完了記録
### BM 2000（族 1 の中核、2026-07-18 未明回収）
- AUDIT_BM2000.md 金庫写し済（bm2000_audit/、全 Sage ログ同梱）
- 判定: 計算可能な代数的主張は全て SOUND-MC / Conj 1,2 は CONJ / Thm 2 条件付き健全 /
  **Thm 7 GAP（既確定と整合）** / [UNCHECKED] は Bombieri 上界のみ
- **新発見の真の誤り: Table 5 m=33 の rank 1 → 真値 2**
  [claude.ai 独立検証済 2026-07-18: base 1 + twist_33 1 = K 直接 2。二重+一重=三重確認]
- 副次: Obs 1 文字通り偽 / 誤植 3 件（行417 符号・行611 前因子・u/v=-5 排除）
- 要照合メモ: BM 補助曲線 z^2=w(w-6)(w+18) は cond 576 — 対応理論の E0 と同導手。
  同型か確認せよ（同型なら Table 4/5 は E0 の実二次体 rank 表 = 対応理論に直結）

## テーマ声明（2026-07-18 Dr. Fukui 裁定「それだ。進めて」で凍結）
**「一つの問題族の 60 年分の全文献・全主張を kernel 監査した、数学史上初の完全監査族」**
終状態 = 族の全主張が {kernel 検証済 / 機械検算済 / 明示的予想 / 欠陥指摘済 /
UNOBTAINABLE(書誌つき)} のいずれかに落ち、地位不明の主張がゼロになること。
どちらの結果（誤り多発 / 健全性確認）でも結論が立つ registered-report 型。
**全数性の定義（凍結）**: 公刊された全文献 + 入手可能な未公刊物。
入手不能は書誌情報つき UNOBTAINABLE と明記（HSS 論文の [取得不能] 作法に同じ）。

## 在庫と着火状況（2026-07-18 未明）
確保済み（bmcite_sweep 由来 + 今回 fetch）:
  BM2000（監査完・独立検証済）/ BK1995（pilot、finish 走行中）/
  Flynn2001（cc_flynn2001 着火 ← Conj 2 の証明主張、族第二の柱）/
  Stroeker2006 / Bremner–Carrillo2016 / Carrillo2019 / Evard / nicerational(1312.1793) /
  qnice2018 / diophantine_calculus2015 / ubc_thesis / genus5 / lncs_coverings
取得キュー（1960–94 教育誌系、Dr. Fukui 支援要の可能性）:
  Chapple 1960 / Carroll 1989 (Monthly) / Caldwell 1990 (Math. Spectrum) /
  Galvin 1990, Galvin–MacDougall 1994 (Austral. Senior Math. J.) /
  Buddenhagen–Ford–May 1992, Schulz 1991 (Math. Mag.) /
  Graham–Roberts 1989 (Math. Mag.) / Bruggeman–Gush 1980 (Math. Mag.) /
  Griffiths–Hirst 1994 (Monthly) / Zagier 1989 未公刊メモ

## 族台帳 v1（2026-07-18 未明、艦隊第一波回収・独立検証済）
監査済 6 本 / コーパス約 15 本。
**真の数学的誤り: 3 件**
1. BM 2000 Theorem 7 — 証明 GAP [P 確定]
2. BM 2000 Table 5 m=33 — rank 1 → 真値 2 [claude.ai 独立検証済]
3. Stroeker 2006 Ex4.1 — rank 2 → 真値 1 [claude.ai 独立検証済: bounds (1,1)・解析 1・生成元 1]
→ 2,3 は同一クラス（初期 CAS 時代の rank 計算——生成元の見落とし/過剰計上）。
**Erratum 級（数学的帰結なし）**: BK1995 表 y-符号 ×2（論文生成元 (75,405) で
claude.ai 裁定済——CC 判定が正、私の初回検証は生成元選択ミスで訂正）/
Stroeker 判別式の桁落ち（8T²→81T²）/ BM Obs1 偽 + 誤植 3 / Bremner16 誤植 2。
**SOUND**: Flynn 2001 全体（最 load-bearing——五次側の証明は健全。全 rank 主張を
Sage 厳密 2-descent で独立確認、Magma 不要）/ Evard GAP 0 / 全論文の主張の大多数。
**裁定残**: Bremner16 の Shioda 2 点（転記崩れ vs 論文誤りの判別——原 PDF 精査要）。
**PENDING-MAGMA**: Bremner16 の 385 曲線 rank 分布バルク。
**kernel**: 監査 Lean 5 本全て std-3・エラー 0 [claude.ai 独立実行]。
**統一発見**: E0 (cond 576, (0,0,0,-156,560)) = BM 補助曲線 [同型確認済] =
Stroeker Ex4.1 の Jacobian = 対応理論の軌道エンジン。一本の曲線が族を 30 年貫流。
BM Table 4/5 は E0 の実二次捻れの rank 表そのもの。

## 取得更新（2026-07-18 午後）
- Caldwell 1990: Math Spectrum vol 23 n1+n2 を Applied Probability Trust 公式公開
  （Google Drive）から取得済（スキャン版・OCR は監査ジョブ側で）。記事は n2 の見込み
  （pp.33-64 域）。n3 リンクも判明済（drive id 1rpq7gw2ndRyJJI9zYSOixGEGMdxDt4eQ）。
- 判明した重要事実: Chapple 1960 は Austral. Senior Math. J. 4(1) 1990 pp.57-60 に
  **再録**されており、Galvin 1990（同誌同号 pp.17-21）と同一号 — 一冊の取得で二本落ちる。
- Guy 1989 未公刊 9pp 原稿（BM ref 20）と Zagier 1989 未公刊原稿は別物と確定
  （ref 19-20 のダッシュは Guy の繰返し）。Guy 側はカルガリー大アーカイブ、
  Zagier 側は MPIM 本人照会が経路。

## 統一発見 II（2026-07-18 午後、Carroll 全文着弾により）[MC]
**Klamkin ~1950 の四次式 (x-193m)(x-141m)(x+167m)^2 = 軌道の n=2 fiber（a=14/5）。**
検証: p' 根 {169,-2,-167} 全整数 / p'' 根 {±97} / {0,2} 正規化で f' 根 ->
{266/97, 95/97, -70/97}, a = 266/95 = 14/5, V/U = -14/19 = -a/(a+1) 一致。
=> 97 指紋の古典的出所確定。族 75 年史 = E0 の一軌道の分割発見史:
1950 Klamkin（第一点）-> 1989 Carroll（一意性予想）-> Miller（反証 — 実体は
cc_tierB が Guy 欄から精査、次軌道点仮説 [H]）-> 2000 BM（有理版分類主張、
Thm7 GAP）-> 2019 Carrillo（無限族）-> 2026 軌道・E0・対応理論確定。
- Carroll 全文確定（p.130 予想本文含む、tierB_scans 8093ef51 / 転記完成）。
- BG 1980 全文確定（Table 1 全 6 行）。Tier B 残欠落ゼロ（豪州誌 2.5 本を除く）。

## 族台帳 v2（2026-07-18 午後、全在庫回収・独立検証・kernel 総検査完了で凍結）
**監査済: 在庫全数 13 本 + Tier B 7 本（うち 2 本は転記経由）。残: 豪州誌 2.5 本 + 未公刊 2 本。**
### 真の数学的誤り: 4 件
1. BM 2000 Thm 7 — 証明 GAP [P]
2. BM 2000 Table 5 m=33 — rank 1→2 [独立検証済]
3. Stroeker 2006 Ex4.1 — rank 2→1 [独立検証済]
4. qnice 2018 Thm 2.1 — "iff" が偽（任意 u 十分性不成立 + 必要性未証明。構成自体は SOUND）
### REFUTED-BY-LATER: 1 件
- Carroll 1989 予想（Guy 欄が Miller 反例を報告、反例多項式は文献に不在）
  **→ 明示反例を軌道 n=3 fiber から再構成 [MC]: x²(x-668668)(x-1990440)、
  f' 根 {0,423696,1570635}・f'' 根 {195624,1133930} 全整数、Klamkin (5) 非同値
  （差比不変量不一致）。失われた反例の機械的修復。**
### statement-level erratum: 2 件
- Carrillo 博士論文 Thm 0.2.1: 印字 p/3 は誤り、正は 3/p（=Bremner–Carrillo 2016 Thm 3.3 版）
  [独立検証済: λ=2 で printed 版は f',f'' 不分裂、correct 版は分裂]
- diocalc 2015 式(24): q=-p+5(r+s)/6 → 正 q=-p+6(r+s)/5（(22) 破綻で検出、非伝播）
### 推移的誤り（引用先文献）: 1 件
- Rabinowitz（ubcthesis Thm 6.2 引用）: x⁵-x±22400 → 正 ±22440 [独立検証済: 55·408=22440]
### 誤植・微細: BK1995 y-符号×2 / Stroeker 8T²→81T² / BM Obs1+3 / Bremner16×2 /
nicerational 指数 / ubcthesis (5.8) 自己訂正型 / Carrillo Sandwich factor-2 非伝播 /
Carrillo 表 D=241 リスト外 / Tier B 貼付転置 2（原典でなく転記起因）
### 対称の健全性
Flynn 2001 全 SOUND（五次側確定）/ Evard GAP 0 / Carrillo 表 40/40 / BFM・Schulz・
GR・GH・Guy・BG 全 SOUND-MC / 大多数の主張が機械検証に耐えた
### kernel 証明書（claude.ai 独立実行）
監査 Lean 13 本（第一波 5 + 第二波 7 + TierB 1）全て: エラー 0・sorry 0・
native_decide 0・全宣言 std-3 またはその部分集合。#print 集計例:
ubcthesis 37+7+9 / lncscov 17+1+4 / AuditTierB 39/39。
### PENDING-MAGMA（A9 追検証キュー）
Bremner16 385曲線分布 / ubcthesis Lem 6.1-6.2 rank / genus5 Selmer 表 / Carrillo 探索網羅性
### 統一発見（v1 から継続）
E0 貫流（BM 補助 = Stroeker Jacobian = 対応 E0）/ Klamkin 1950 = n=2 fiber [MC]

## 分類法の凍結（2026-07-18 夜）
CATEGORY_DEFINITIONS.md v1.0 を正典として切り出し（census → prevalence 一方向依存の
継承文書）。A 主張レベル判定 11 種 / B 誤り重篤度 5 種 / C 検証水準 3 種 /
D 全数性規約 / E 継承規約。意味変更禁止・拡張は v1.1 追記のみ。


## VERSION LOG（追記型台帳のハッシュ連鎖 — 各追記後の md5）
- v2 凍結時点: 54cfdef7（CATEGORY_DEFINITIONS.md ヘッダの引用はこの版を指す）
- +分類法凍結節: 48fd66ee
- +取得更新・統一発見 II・監査完了記録・台帳 v2 節: （各追記は日付見出しで識別可能）
- 本ログ追加後の md5 が現行版。台帳は追記のみ・既存行の改変なし。


## RMJM 公刊版の確定（2026-07-20 夜）[MC]
- **Stroeker RMJM 36(5) 2006, 1705-1713 全文取得**（fetch_pdf/stroeker_rmjm_2006.pdf,
  md5 817cdd20）。**Example 4.1 と rank 2 主張は p.1711 に報告書と同一の形で再録**
  （claude.ai が pdftotext で独立確認: L346「The elliptic curve Z2 = F1(t) has
  rank 2」）。台帳の元表記「Stroeker 2006」が正、「レポート限り」修正の方が過剰訂正
  だった（訂正ログ 6 件目として解決記録済み）。
- 謝辞 L433: 匿名査読者への感謝（複数の誤りの指摘）— rank 誤りはその網を生存。
  柱の Volume 35 は掲載誌側の誤植（正: 36、DOI/Euclid メタデータ準拠）。
- **文書勘定の裁定**: 同一著作の二版（報告書 = 完全版・監査対象 / RMJM = 凝縮公刊版・
  独立照合済）として一文書と数える。census 20/24 不変。誤りは両版に存在。
- 帰結: 真の誤り 4 件のうち**査読誌通過は 3 件**（JNT×2 + RMJM×1、二誌）に更新。


## 勘定の不変性確認（2026-07-20 深夜、凍結規則照合）[MC]
- 引用網照合: **Bremner-Carrillo 2016 ref [11] と Carrillo thesis は共に RMJM 2006
  公刊版を引用**（pdftotext 確認）。凍結規則（引用網ベース）の下で正典ノード =
  公刊版、監査テキスト = 完全版報告書、誤りは両版に存在 → 一著作二版として
  一文書。**24/20/394 は不変**。
- 副産物: Bremner-Carrillo ref [11] は「Rocky Mountain J. Math. **35** (5) (2006)」
  — **掲載誌の柱誤植（Vol.35）が引用網に伝播している**。巻番号の正は 36
  （DOI 10.1216/rmjm/1181069392）。伝播誤植として台帳分類（非数学的・微細）。


## 台帳訂正: Klamkin パラメータの二重定義解消(2026-07-20 深夜)[MC]
- 統一発見 II の散文「a = 266/95 = 14/5」は **f' 根比という別パラメータ**であり、
  Thm 7 正規形 x²(x−1)(x−a) の a ではない。**Thm 7 形の正値は a = 90/77**
  (= 単純根比 360/308)。curves.log L6 が当初から正しく a(2P)=90/77 を出力。
  Sage 新鮮再計算で閉環 [MC]: P=(−12,36)(E: z²=w(w−6)(w+18) 上、無限位数、
  mod torsion (Z/2)² 生成)、a-map 明示式で a(2P)=90/77・a(3P)=497610/167167。
  E0 = Cremona 576i2、E0 上の対応点 (−8,36)。
- 事故経路: CORPUS 散文 → jnt_note v1-v2 に 14/5 が転記(ログ未照合)。
  **異系統査読(ChatGPT)が公開 repo の curves.log を引いて検出** — 三点ゲートの
  外部レビュー脚が公開数時間で機能した初例。∆F の前因子 2⁸(BM 誤植、
  AUDIT_BM2000 #3 が記録済)のノート再掲も同時検出・修正。
