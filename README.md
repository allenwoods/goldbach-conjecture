# goldbach-conjecture

Allen 与多个大语言模型（Claude、ChatGPT、DeepSeek、GLM-5.4、Kimi、Gemini）关于哥德巴赫猜想的讨论记录与论文。

## 讨论文件

- [2026-12-26 part 1 原始对话](discussions/2026-12-26-part1-原始对话.txt)：从猜想的含义谈到“找到合适的广义结构，并建立闭合桥”，完整聊天记录。
- [2026-12-26 part 2 继续讨论](discussions/2026-12-26-part2-继续讨论.md)：广义素数结构、成立与不成立的分界轴、随机模型、投影与曲率、素数与整数的关系、与光速不变的类比、奇偶性障碍、GRH、对称与阿代尔、由投射和对称重新定义整数、圆的覆盖塔与螺线管、与 F₂[t] 的对比和 Ostrowski 定理、两栋楼的比方与 Frobenius、特性清单 P、熵与接触面。
- [2026-12-26 收敛总结](discussions/2026-12-26-summary-收敛.md)：分界线何时清晰、整数的灰区指什么、吸引子为何不唯一；收敛二把哥德巴赫表述为局部–整体原理；收敛三是特性清单 P 与接触面（接触面是讨论中的构造，不是已有定理）；收敛四用余数通道与拉链式错位的图像打通空间对称、陈氏因子分离与纯筛法/GRH 的奇偶边界；收敛五记录经 Lean 4 验证的公设三步削弱（命题 E）与四个放宽方向。

## 论文

- [An Extremely Stupid Proof of the Goldbach Conjecture under the Help of LLMs](paper/extremely-stupid-proof.md)（中文版，作者林懿伦；排版以 [Typst 源文件](paper/extremely-stupid-proof.typ) 和 [PDF](paper/extremely-stupid-proof.pdf) 为准）：从一条“熵公设”（整数切片在局部结构之外的镜像信息趋于 0）严格推出足够大的偶数都是两素数之和，以及 Hardy–Littlewood 渐近公式。公设本身没有证明，强度大约相当于 Hardy–Littlewood 猜想。附数值脚本 `paper/compute_info.py` 和 6 张示意图 `paper/figures/`。

- [Lean 4 形式化](lean/README.md)：`Basic.lean` 检查了定理 A、推论 A′/A″、定理 B（引理 K 作为前提）和命题 C 单片上界；`Slim.lean` 检查了命题 E（公设的三步削弱及最小核心与哥德巴赫的双向等价）。均由 Lean 4 + Mathlib 检查通过，没有 sorry、没有自定义公理；熵公设在 Lean 里只作为假设出现。

## 注意

part 1 中提到的 2026 年条件性证明、“谱-熵框架”以及引用的几篇预印本均未经核实，引用前请先查原文。
