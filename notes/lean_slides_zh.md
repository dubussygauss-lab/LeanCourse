# 投影片中文對照（lean_slides.pdf）

程式碼保持英文原樣，只翻譯文字。

## 1 標題
用 Lean 4 檢查物理論文的定理。給物理學家的入門介紹。
Dr. KAM, Chonfai
- 巴勒莫大學物理與化學系「Emilio Segrè」（Dipartimento di Fisica e Chimica "Emilio Segrè", Università degli Studi di Palermo）
- DSIMB, Inserm, BIGR U1134，巴黎西岱大學與留尼旺大學（Université Paris Cité and Université de La Réunion）
- dubussygauss@gmail.com

報告地點：西澳大學物理、數學與計算學院物理系（Department of Physics, School of Physics, Mathematics and Computing, The University of Western Australia），2026 年 12 月 4 日。
案例：〈The Hannay angle of a nonlinear spin〉（Kam 與 Kuo，2026）背後的形式證明。

## 2 誰做甚麼
- **AI 助手**：寫定義和證明，提出陳述，修正 Lean 報告的錯誤。
- **Lean 核心**：檢查每個證明的每一步。沒有人需要讀證明。
- **物理學家**：讀每個定義和每個陳述，檢查它說的是否就是論文說的。
- 核心句：你永遠不需要讀證明。你必須讀每一個陳述。

## 3 Lean 保證甚麼，不保證甚麼
- **保證**：證明確實建立了寫下的那個陳述，一字不差。
- **不保證 1**：陳述的意思就是你以為的意思。量詞放錯位置，定理就變成關於別的東西。
- **不保證 2**：定義是正確的。「有界」定義錯了，Lean 就能證明每個函數都有界。
- **不保證 3**：假設成立。一個不可能成立的假設令任何結論都可證。

## 4 第一個 Lean 檔案
表格：`theorem e2a` 是定理和它的名字；`(3 : ℝ)` 表示 3 是實數；冒號之後是陳述；`:= by` 開始證明；`norm_num` 是做算術的 tactic。
右框：游標在 `by` 後面顯示 `⊢ 3 * 4 - 2 = 10`，在 `norm_num` 後面顯示 `No goals`。符號 `⊢` 讀作「要證明」，`No goals` 表示證明完成。

## 5 Lean 說不
左：真的陳述，接受，`Goals accomplished!`。右：改了一個數字，拒絕，`unsolved goals ⊢ False`。
底框：`norm_num` 算出 3·4−2 = 10，所以目標 10 = 11 變成 `False`。假命題沒有證明，Lean 拒絕這個定理。

## 6 動手做：第一次操作
步驟：
1. 安裝 VS Code 和發行者為 `leanprover` 的擴充功能 **Lean 4**，選 *Install Lean Versions Automatically*。
2. 解壓 `LeanCourse.zip`，在資料夾裡的終端機執行 `lake exe cache get`，下載預先編譯的 Mathlib，約 8,000 個檔案。
3. 在 VS Code 選 **File → Open Folder**，選 `LeanCourse`。
4. 打開 `Solutions/E02_FirstTactics.lean`，把游標先放在 `by` 後面，再放在 `norm_num` 後面，看 infoview。
5. 把 `10` 改成 `11`，看紅色錯誤，然後按 **Cmd+Z**。
編輯器裡的標記：藍色剪號表示定理已證明；紅叉表示證明失敗；黃色三角形表示證明用了 `sorry`；檔名旁的數字是警告數目。
東西不見時：按 **Cmd+Shift+Enter** 叫回 infoview。證明裡每行以兩個空格開頭，`#check` 這類新指令從最左邊開始。

## 7 Lean 建立在甚麼之上：依值型別論
1. **每個物件都有型別**：型別錯誤的式子在計算之前就被拒絕，就像量綱分析拒絕 3 米 + 2 秒。
2. **命題就是型別**：陳述 `2 + 2 = 4` 是一個型別，它的證明是這個型別的一個物件。檢查證明就是檢查型別，一個小程式（核心）可以機械地完成。
3. **型別可以依賴於值**：`Fin n → ℝ` 是長度為 n 的向量的型別。`∀ x, P x` 的證明是一個函數，它的輸出型別 `P x` 隨輸入 x 改變。這就是「依值」的意思。
底框：Lean 的邏輯是 Coquand 與 Huet（1988）的構造演算，加上歸納型別。證明助手 Rocq（原名 Coq）用的是同一族理論。

## 8 讀陳述：八個符號就夠
表格：`∀ x : ℝ,` 對每個實數 x；`∃ n : ℕ,` 存在自然數 n 使得；`→` 若…則；`∧` 且；`∨` 或；`↔` 當且僅當；`¬` 非；`⊢` 要證明。
(a) 每個實數的平方非負。(b) 有某個自然數 n 滿足 n + 3 = 5。(c) 對每個實數 x，若 x > 0 則 x² > 0。
最後一個冒號之前是變數和假設，之後是結論。

## 9 動手做：替換 Exercise 1 的每個 `sorry`
表格逐題列出陳述、用來替換 `sorry` 的代碼，以及 infoview 顯示的內容：
- (a) `intro x`、`positivity`。`intro x` 之後顯示 `x : ℝ ⊢ 0 ≤ x ^ 2`。
- (b) `use 2`。顯示 `No goals`，Lean 自己檢查 2 + 3 = 5。
- (c) `intro hx`、`positivity`。`intro hx` 之後顯示 `hx : 0 < x ⊢ 0 < x ^ 2`。
- (d) `intro ε hε`、`use ε / 2`、`constructor`、`linarith`、`linarith`。`constructor` 之後顯示 2 個目標：`h.left ⊢ 0 < ε / 2` 和 `h.right ⊢ ε / 2 < ε`。
- (e) `simpa using hasDerivAt_pow 2 t`。顯示 `No goals`，見下一頁庫定理。
- (f) `intro h`、`have h0 := h 0`、`norm_num at h0`。`have` 之後顯示 `h0 : 0 - 1 + 1 = 0 ⊢ False`。
底框：打開 `Exercises/E01_Statements.lean`，不是 `Solutions` 裡的那份。完成的證明會把黃色三角形變成藍色剪號。

## 10 量詞的次序很重要
兩種常見讀錯：
- 「存在一個 ε」：陳述以 `∀` 開頭，所以要對每個 ε 都成立。
- 「δ 和它自己」：`0 < δ ∧ δ < ε` 連接的是兩個陳述 (0 < δ) 和 (δ < ε)。
正確讀法：對每個實數 ε > 0，存在實數 δ，使得 0 < δ 且 δ < ε。
右下：證明跟紙上一樣。給定 ε > 0，取 δ = ε/2，拆成兩個目標，分別證明 0 < ε/2 和 ε/2 < ε。

## 11 看似顯然卻錯
自然數沒有負數，Lean 規定 0 − 1 = 0。n = 0 時左邊是 0 + 1 = 1 ≠ 0。括號裡的陳述是錯的，Lean 證明了它的否定。證明：假設它成立，代入 n = 0，h0 變成 1 = 0。
物理學家的五個陷阱：ℕ 的減法停在 0；除以零得零；不可微函數的導數是 0；ℕ 的除法向下取整；實數公式裡的自然數顯示為 `↑n`。

## 12 AI 改動你的定理的三種方式
論文說：對每個自然數 n，n − 1 + 1 = n。
- **照字面，拒絕**：證明不了。Lean 發現了原句的問題。
- **多一個假設，接受**：用 `omega` 證明。它對 n = 0 甚麼都沒說。
- **換了型別，接受**：用 `ring` 證明。現在 n 可以是負數。
底框：Lean 接受兩個改過的版本，沒有任何警告。只有拿它們和論文比較的讀者，才能判斷論文的意思是 n ≥ 1 還是 n ∈ ℤ。

## 13 讀一條 Mathlib 定理
括號表：`( )` 由你提供；`{ }` 由 Lean 推斷；`[ ]` 由 Lean 從庫中找到。
讀作：對每個可以一致地做加法、乘法和比較大小的數系 R，以及 R 中每個 a，都有 0 ≤ a²。
ℝ 滿足全部五個條件。ℂ 不滿足 `LinearOrder`，因為複數不能比大小。名字讀作「平方非負」。

## 14 sq_nonneg 的五個條件，逐一解釋
表格（條件和全名／它說甚麼／證明用它來做甚麼）：
- `Semiring R`（semi-ring，半環，即沒有減法的環）：R 有加法和乘法，有 0 和 1，滿足通常的規則（結合律、分配律），不要求有減法。ℝ 滿足，ℕ 也滿足。證明用它把 a² 代數地化成 b²。
- `LinearOrder R`（linear order，線性序，也叫全序）：任意兩個元素都能比較，a ≤ b 或 b ≤ a。ℝ 滿足。證明用它分成 0 ≤ a 和 a < 0 兩種情況。
- `ExistsAddOfLE R`（exists add of LE，「≤ 時存在加數」，LE 是 less than or equal，小於或等於）：若 a ≤ b，則有某個 c 使 b = a + c。在 ℝ 中 c = b − a。證明用它在 a < 0 時寫出 0 = a + b。
- `PosMulMono R`（positive multiplication is monotone，「乘正數保持單調」，這裡的正數指 ≥ 0）：若 c ≥ 0，則由 a ≤ b 得 c·a ≤ c·b。ℝ 滿足。證明用它在 a ≥ 0 時得到 a·a ≥ 0。
- `AddLeftMono R`（addition on the left is monotone，「從左邊加保持單調」）：由 a ≤ b 得 c + a ≤ c + b。ℝ 滿足。證明用它在 a < 0 時證明 b > 0。
左框，Mathlib 的證明寫在紙上：若 0 ≤ a，由 `PosMulMono` 得 a·a ≥ 0。若 a < 0，由 `ExistsAddOfLE` 寫 0 = a + b。這時 b > 0，因為若 b ≤ 0，由 `AddLeftMono` 會得到 a + b < 0。所以 b = −a，a² = b² ≥ 0。
右框：Mathlib 只要求證明用得到的條件，所以同一條定理同時涵蓋 ℕ、ℤ、ℚ 和 ℝ。ℕ 沒有減法，所以第一個條件是 `Semiring` 而不是 `Ring`。
動手做：在 VS Code 中把游標停在條件名字上，就能讀到它的說明。

## 15 動手做：找一條庫定理並使用它
- 第 1 步，問 Lean 陳述：`#check sq_nonneg`，infoview 印出 `(a : R) : 0 ≤ a ^ 2` 和對 R 的條件。
- 第 2 步，按名字使用：`intro x`、`exact sq_nonneg x`。`exact` 用一條定理直接完成目標，這裡代替了 `positivity`。
- 第 3 步，導數：`#check hasDerivAt_pow` 給出 xⁿ 的導數是 ↑n · xⁿ⁻¹。取 n = 2、x = t，得到 `↑2 * t ^ (2 - 1)`，題目要的是 `2 * t`。`simp` 把前者化成後者，所以寫 `simpa using hasDerivAt_pow 2 t`。
- 橙框：VS Code 可能用灰字給出 AI 建議，例如 `exact hasDerivAt_pow 2 t`。可以按 Tab 採用，Lean 會像檢查其他證明一樣檢查它。

## 16 證明是一個物件，由 tactic 建造
第 7 頁說證明是一個型別的物件，每個 tactic 都在建造這個物件的一部分。
表格：P → Q 的證明是把 P 的證明變成 Q 的證明的函數，`intro h`，紙上「假設 P」；∀x, P x 的證明是把 x 變成 P x 的證明的函數，`intro x`，「任取 x」；∃x, P x 的證明是一對東西：x 的一個值和 P x 的證明，`use 2`，「取 x = 2」；P ∧ Q 的證明是一對證明，`constructor`，「兩者都證明」；已知 h : ∃x, P x 時，h 是一對可以拆開的東西，`obtain ⟨x, hx⟩ := h`，「設 x 使 P x 成立」；¬P 的證明是把 P 的證明變成 `False` 的函數，`intro h`，「假設 P，找出矛盾」。
底框：`norm_num`、`linarith`、`positivity`、`simp` 自動建造其餘部分。Lean 證明和紙上的證明步驟相同。第 28 至 30 頁說明這個觀點怎樣在範疇論裡成為數學語義。

## 17 三條標準公理
- **propext，命題外延性**：若 P ↔ Q 則 P = Q。互相蘊含的兩個陳述可以在任何地方互換。
- **Classical.choice，選擇公理**：可以從非空型別中選出一個元素。它給出排中律，從而給出反證法。
- **Quot.sound，商的可靠性**：等價的元素在商中相等。它構造出 ℚ 和 ℝ，實數就是柯西序列的等價類。
底框：整個 Mathlib 建立在這三條之上。它們的相容性可從帶大基數的集合論推出（Carneiro，2019）。命令 `#print axioms` 列出一個證明用到的公理。它可以顯示這三條或更少，其他任何名字都需要解釋。

## 18 四個紅旗
每個定理都能編譯，每個證明的都比看起來少。1. 缺少證明；2. 假公理；3. 不可能的假設；4. 錯誤的定義。

## 19 公理審計抓得到甚麼
- flag1：證明含 `sorry`，審計顯示 `sorryAx`，機器抓到。
- flag2：假公理證明了 0 = 1，審計顯示 `bogus`，機器抓到。
- flag3：沒有實數 x 滿足 x² < 0，定理是空的，審計只有三條標準公理，只有讀者抓得到。
- flag4：`∀ x, ∃ M` 令 M 可以隨 x 改變，所以每個函數都符合，審計只有三條標準公理，只有讀者抓得到。
對付 flag 3：給一個例子，證明所有假設可以同時成立。對付 flag 4：給每個定義一個反例。函數 f(x) = x 應該不滿足「有界」，用 `WronglyBounded` 它卻滿足。

## 20 動手做：對四個紅旗跑審計
步驟：打開 `Exercises/E07_RedFlags.lean`，按 **Cmd+↓** 到檔案最後，把游標依次放在 `#print axioms flag1` 到 `flag4` 四行，讀 infoview。
會看到：flag1 多了 `sorryAx`，flag2 多了 `bogus`，flag3 和 flag4 只有三條標準公理。
左框：審計抓到 flag1 和 flag2，兩者都出現標準三條以外的名字。右框：flag3 和 flag4 看起來乾淨，它們的問題在陳述和定義裡，只有讀者找得到。

## 21 動手做：打開論文自己的專案
終端機一次一行：`cd ~/Downloads`、`git clone https://github.com/dubussygauss-lab/HannayLean.git`、`cd HannayLean`、`lake exe cache get`、`lake build`、`lake env lean Verify.lean`。
VS Code：**File → New Window**，再 **File → Open Folder** 選 `HannayLean`。一個視窗對應一個專案，課程和論文放在兩個視窗。
每步的輸出：`git clone` 顯示 35 個物件；`lake exe cache get` 若課程已下載同一版 Mathlib，顯示 `No files to download`，然後 `Completed successfully!`；`lake build` 有六個 `unused variable` 警告，然後 `Build completed successfully (8259 jobs)`。黃色警告表示證明沒用到那個假設，所以定理比寫出來的更一般；`lake env lean Verify.lean` 印出 28 行，每行結尾都是 `[propext, Classical.choice, Quot.sound]`，所以沒有 `sorry`，也沒有額外的公理。
存檔：doi:10.5281/zenodo.24641073

## 22 在 Hannay 角專案裡你實際要讀甚麼
專案：10 個檔案，2616 行，162 個定理和引理，41 個定義（含一個 structure），論文引用 28 個定理。
實測：28 個被引用的陳述共 108 行，全部 41 個定義約 100 行。審查者最多讀約 210 行，佔 2616 行的約 8%。
要讀：28 個被引用的陳述，從 `theorem` 到 `:=`，不含 `by` 之後的證明；以及這些陳述用到的每個定義，一層層追下去，例如 `theorem1_conditional` 用到 `topI`，`topI` 用到 `topU`，`topU` 用到 `topM` 和 `ellK`，任何一個寫錯都會改變定理的意思。
不用讀：`by` 之後的所有證明；論文沒有引用的 134 個引理，例如 `Main.lean` 裡的 `mem_U`、`lam_eq`、`analyticAt_δ`，它們是證明的中間步驟，由核心檢查。
底框：README 把論文的每條式子對應到 Lean 定理和檔案。

## 23 對照論文讀一個定義（1/2）
左框：論文式 (S3) 全文。對非空開**區間** J ⊂ ℝ，𝒜(J) 是 J 上**複數值實解析**函數的環。φ ∈ 𝒜(J) 在 J 上是 D-finite，如果存在 n ≥ 0 和多項式 p₀, …, pₙ ∈ ℂ[x]，pₙ ≠ 0，使得對所有 x ∈ J 有 Σ pₖ(x) φ⁽ᵏ⁾(x) = 0。
右框：`Defs.lean` 第 15 至 23 行，`DFiniteOn` 和 `DFiniteOnC` 兩個定義。
表格：七項逐一對照。1 φ 定義在哪裡（只在 J 上／整條實數線），2 φ 的值（複數／實數），3 光滑性（實解析／沒有條件），4 係數（ℂ[x]／ℝ[X]），5 集合 J（非空開區間／任何集合），以上五項不同；6 最高項係數和 7 方程兩項相同。

## 24 對照論文讀一個定義（2/2）：每個差異有沒有影響？
1. φ 定義在哪裡：沒有影響。定理用開集 J，J 中一點的導數只取決於附近的值。
2. φ 的值：沒有影響。定理用在能量 E(I) 上，E 是實數。
3. 光滑性：沒有影響。Lean 把不可微函數的導數設為 0（陷阱 3），但能量在 (0, Iₛ) 上實解析，`iteratedDeriv` 給出真正的導數。
4. 係數：已覆蓋。`DFiniteOnC` 用複係數，定理排除兩個定義。
5. 集合 J：Lean 更強。定理對每個非空開集 J ⊂ (0, Iₛ) 成立，每個開區間都是這樣的集合。
三步方法：把兩者拆成相同項目並排；標出每個差異；問每個差異令 Lean 的定理更強、相同還是更弱，只有更弱才是問題。
結論：五處差異，沒有一處令 Lean 的定理比論文弱。三處沒有影響，一處已覆蓋，一處令 Lean 更強。

## 25 動手做：把假設改成公理
左框：新檔案 `AxiomTest.lean` 的完整代碼（與實際測試過的版本相同）。
步驟：1. 在 Explorer 按 `HANNAYLEAN` 旁的 *New File*，命名為 `AxiomTest.lean`。2. 貼上代碼，按 **Cmd+S**。3. 把游標放在兩行 `#print axioms` 上。4. 之後用右鍵、*Delete*、*Move to Trash* 刪除檔案。
讀最後一行：整個證明只是一次函數呼叫。`theorem1_conditional` 接受 DLMF 公式的證明，回傳定理 1，公理提供了那個證明。

## 26 Lean 比 Python 難嗎？
表格：寫 Lean／讀 Lean 陳述。誰做：主要是 AI 助手／你。需要甚麼：tactic、庫的名字、型別類／論文的數學、Lean 的慣例、庫定義的確切意思。難度：比 Python 高／比讀論文難，比寫 Lean 容易。
Python：告訴電腦一步步做甚麼，錯誤在程式執行時才出現。
Lean：陳述一個不留任何默認的數學命題，漏洞在執行任何東西之前就出現。
底框：讀 Lean，除了論文的數學，還需要懂五個陷阱和庫的定義。AI 不一定成功，失敗時總要有人讀錯誤訊息。

## 27 假設還是公理
- **論文的寫法，具名假設**：陳述是 `⊢ DLMF_19_12_1 → ∀ (a b : ℝ), ...`，審計只有三條標準公理。條件寫在陳述裡，每個讀者都看得到。
- **實驗，同一事實寫成公理**：陳述是 `⊢ ∀ (a b : ℝ), ...`，審計多了 `dlmf_ax`。定理看起來無條件，條件只在審計裡出現。
底框：兩者邏輯上等價。Lean 分辨不出真的 `dlmf_ax` 和假的 `bogus`，所以驗證永遠不用 `axiom`。缺少的事實以具名假設引入，論文寫明它。
結語：使用這個方法不需要會寫 Lean。你需要精確讀懂自己論文的每一個陳述。

## 28 〔背景〕語法和語義
左框，語法（依值型別論）：只有符號和規則。基本句子叫「判斷」：`Γ ⊢ A type`，在上下文 Γ 中 A 是一個型別；`Γ ⊢ t : A`，t 是 A 的一個項，即一個證明。上下文 Γ 就是 infoview 裡 `⊢` 上面那一串，例如 `x : ℝ, hx : 0 < x`。規則只說哪些判斷可以推出，不說符號是甚麼意思。
左下：用坐標寫的公式是語法，它描述的幾何物件是語義。
右框，在範疇 C 中的語義：上下文 Γ 對應一個物件 ⟦Γ⟧；Γ 中的型別 A 對應一個態射 p_A : ⟦Γ.A⟧ → ⟦Γ⟧，即 ⟦Γ⟧ 上面的一族纖維；項 t : A 對應 p_A 的一個截面 s，p_A ∘ s = id；代入 A[σ] 對應沿 σ 的拉回 σ*；Σ 型別（∃ 和 ∧）對應拉回的左伴隨；Π 型別（∀ 和 →）對應拉回的右伴隨。局部笛卡兒閉範疇（LCCC）是拉回總有左右伴隨的範疇，所以 Σ 和 Π 總有解釋。

## 29 〔背景〕為甚麼 ∃ 和 ∧ 是左伴隨，∀ 和 → 是右伴隨
弱化 p* 把一個不提 x 的命題 Q 當作關於 x 的命題來讀。伴隨是兩種推理之間的一一對應。
- ∃ ⊣ p*，左伴隨：(∃x, P x) ⊢ Q 當且僅當 x, P x ⊢ Q。∃ 站在 ⊢ 的左邊。使用它的方法是取出見證再推理。Lean：`obtain ⟨x, hx⟩ := h`。
- p* ⊣ ∀，右伴隨：Q ⊢ ∀x, P x 當且僅當 x, Q ⊢ P x。∀ 站在 ⊢ 的右邊。證明它的方法是任取 x。Lean：`intro x`。
- (− ∧ P) ⊣ (P → −)：R ∧ P ⊢ Q 當且僅當 R ⊢ P → Q，這是柯里化。第二個型別不依賴第一個時，P ∧ Q 就是 Σ，P → Q 就是 Π。
檢查：左伴隨保持餘極限，右伴隨保持極限。∃x,(P x ∨ Q x) ⟺ (∃x, P x) ∨ (∃x, Q x)；∀x,(P x ∧ Q x) ⟺ (∀x, P x) ∧ (∀x, Q x)。另外兩種不成立：∃ 對 ∧ 不分配，∀ 對 ∨ 不分配。

## 30 〔背景〕語法和語義怎樣變成等價
四步：
1. 可靠性：每個用規則推出的判斷，在每個 LCCC 的每個解釋下都成立。
2. 項模型：一套型別論 T 可以造出自己的範疇 C(T)，物件是上下文，態射是代入。C(T) 是 LCCC，而且是 T 生成的最自由的一個。
3. 內部語言：每個 LCCC C 都有一套型別論 L(C)，它的項模型等價於 C。
4. 合起來：T ↦ C(T) 和 C ↦ L(C) 在等價的意義下互為逆。
為甚麼只到等價：語法中的代入嚴格結合，(A[σ])[τ] 就是 A[σ∘τ]；拉回只在同構意義下唯一。Seely（1984）忽略了這個缺口，Hofmann（1994）補上，Clairambault 與 Dybjer（2014）證明外延型別論和 LCCC 之間是雙等價。
Lean 的位置：Lean 沒有等式反射，所以核心的定義等同和證明出來的等式 `=` 不同。它還多了宇宙、非直謂的 `Prop` 和歸納型別。它的集合論模型（Carneiro，2019）落在集合範疇中，而集合範疇是 LCCC。範疇給了 Lean 模型，但等價定理不涵蓋 Lean。
量子註解：有限維希爾伯特空間和線性映射構成 dagger 緊緻範疇（Abramsky 與 Coecke，2004），這是 ZX 演算的框架。它的張量積不是笛卡兒積，所以沒有映射能複製任意態，這就是不可克隆定理。Lean 的型別論用笛卡兒積，每個值都可以複製。
