# goldbach-conjecture

Allen（林懿伦）与多个大语言模型（Claude、ChatGPT、DeepSeek、GLM-5.4、Kimi、Gemini）关于哥德巴赫猜想的讨论记录、论文与 Lean 4 形式化证明。

## 讨论文件

- [2026-12-26 part 1 原始对话](discussions/2026-12-26-part1-原始对话.txt)：从猜想的含义谈到“找到合适的广义结构，并建立闭合桥”，完整聊天记录。
- [2026-12-26 part 2 继续讨论](discussions/2026-12-26-part2-继续讨论.md)：广义素数结构、成立与不成立的分界轴、随机模型、投影与曲率、素数与整数的关系、与光速不变的类比、奇偶性障碍、GRH、对称与阿代尔、由投射和对称重新定义整数、圆的覆盖塔与螺线管、与 F₂[t] 的对比和 Ostrowski 定理、两栋楼的比方与 Frobenius、特性清单 P、熵与接触面。
- [2026-12-26 收敛总结](discussions/2026-12-26-summary-收敛.md)：分界线何时清晰、整数的灰区指什么、吸引子为何不唯一；收敛二把哥德巴赫表述为局部–整体原理；收敛三是特性清单 P 与接触面；收敛四用余数通道与拉链式错位的图像打通空间对称、陈氏因子分离与纯筛法/GRH 的奇偶边界；收敛五记录经 Lean 4 验证的公设三步削弱（命题 E）与四个放宽方向。

## 论文（第二稿）

- [An Extremely Stupid Proof of the Goldbach Conjecture under the Help of LLMs](paper/extremely-stupid-proof.md)（中文版，作者林懿伦；排版以 [Typst 源文件](paper/extremely-stupid-proof.typ) 和 [PDF](paper/extremely-stupid-proof.pdf) 为准）：以“平移和镜像不携带乘法信息，余数能看到的部分除外”为主线，展开三条贡献——局部–整体剩余熵公设、公设的位置与极小化（定理 A / A\* / B，命题 C / D / E）、以公设为原点的四维放宽坐标系与三个反例——并扩展到加乘耦合公设族、Ulam 螺旋检验、算术逻辑层级与后记。
- 配套脚本与插图：
  - `paper/compute_info.py`（纯 Python 标准库）：计算各偶数 N 与分辨率 w 下的剩余信息量 `Î_w(N)` 与 `R/K`。
  - `paper/ulam_check.py`（纯 Python 标准库）：按 Hardy–Littlewood 猜想 F 检验三个二次多项式在 `n ≤ 10⁶` 上的素数计数。
  - `paper/figures/`：8 张 SVG 示意图及其生成脚本 `make_figures.py`。

## Lean 4 形式化

- [Lean 4 形式化说明](lean/README.md)（Lean 4.37.1 + Mathlib v4.37.1，`lake build` 通过，无 `sorry`、无自定义公理）：
  - `GoldbachEntropy/Basic.lean`：核心不等式、定理 A、推论 A′/A″、定理 B（引理 K 作为前提）与命题 C 单片上界。
  - `GoldbachEntropy/Slim.lean`：命题 E（公设的三步削弱、`N = 10` 严格削弱见证及最小核心与哥德巴赫的双向等价）。
  - `GoldbachEntropy/General.lean`：一般 k 分量构型上的定理 A\*（两格数据处理不等式、相对熵下界、存在性、渐近稳定性）与单片 2×2 链式分解。

## 注意

正文中引用的近期预印本均已核对 arXiv 原文并明确标为预印本；`discussions/` 中 part 1 提及的其余未核实预印本未被采用。
