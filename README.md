# goldbach-conjecture

Allen（林懿伦）与多个大语言模型（Claude、ChatGPT、DeepSeek、GLM-5.4、Kimi、Gemini）关于哥德巴赫猜想的讨论记录、学术版论文（纯 Typst 排版）与 Lean 4 形式化证明。

## 论文（学术修订版，Typst）

自本版本起，论文以 Typst 源文件为唯一排版与维护来源（已移除旧版 Markdown 及转换脚本）：

- [PDF 成稿](paper/extremely-stupid-proof.pdf)（34 页，含中英文摘要、MSC 2020、三线表、编号公式、8 幅示意图、独立分页后记与附录 A–G［含面向非数学专业读者的 TL;DR 与核心概念科普释义］及 67 条参考文献）
- [论文主文件](paper/extremely-stupid-proof.typ)（基于自包含学术模板 [paper/academic-template.typ](paper/academic-template.typ)）
- 编译命令（需 Noto Serif CJK SC 与 Noto Sans CJK SC 字体）：
  ```bash
  typst compile paper/extremely-stupid-proof.typ paper/extremely-stupid-proof.pdf
  ```

### 配套脚本与插图

- `paper/compute_info.py`（依赖 `numpy`）：计算各偶数 `N` 与分辨率 `w` 下的剩余信息量 `Î_w(N)` 与 `R/K`。
- `paper/ulam_check.py`（纯 Python 标准库）：按 Hardy–Littlewood 猜想 F 检验三个二次多项式在 `n ≤ 10⁶` 上的素数计数。
- `paper/figures/`：8 张 SVG 示意图及其生成脚本 `make_figures.py`（图题由 Typst 自动编号排版）。

## Lean 4 形式化

- [Lean 4 形式化说明](lean/README.md)（Lean 4.37.1 + Mathlib v4.37.1，`lake build` 通过，无 `sorry`、无自定义公理；22 条审计定理仅依赖 `[propext, Classical.choice, Quot.sound]`）：
  - `GoldbachEntropy/Basic.lean`：核心不等式、定理 A、推论 A′/A″、定理 B（引理 K 作为前提）与命题 C 单片上界。
  - `GoldbachEntropy/Slim.lean`：命题 E（公设的三步极小化、`N = 10` 严格削弱见证及最小核心与哥德巴赫的双向等价）。
  - `GoldbachEntropy/General.lean`：一般 `k` 分量构型上的定理 A\*（两格数据处理不等式、相对熵下界、存在性、渐近稳定性）与单片 `2×2` 链式分解。

## 讨论记录

- [2026-12-26 part 1 原始对话](discussions/2026-12-26-part1-原始对话.txt)：从猜想的含义谈到“找到合适的广义结构，并建立闭合桥”。
- [2026-12-26 part 2 继续讨论](discussions/2026-12-26-part2-继续讨论.md)：广义素数结构、奇偶性障碍、GRH、对称与阿代尔、圆的覆盖塔与螺线管、与 `F₂[t]` 的对比、熵与接触面。
- [2026-12-26 收敛总结](discussions/2026-12-26-summary-收敛.md)：局部–整体原理、接触面与特性清单 P、余数通道与拉链式错位、纯筛法/GRH 的奇偶边界、经 Lean 4 验证的公设三步削弱与四个放宽方向。

## 说明

正文中引用的近期预印本均已对照 arXiv 原文核实并明确标为预印本；`discussions/` 中 part 1 提及的其余未核实预印本未被采用。
