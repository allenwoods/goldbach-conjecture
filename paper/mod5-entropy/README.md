# 模 5 素数对的双通道抵消与加法碰撞熵

[阅读六页证明稿（PDF）](Mod5-Entropy.pdf) · [Typst 源码](note.typ) · [数值复核代码](check_mod5.py) · [参考输出](checks.txt)

本文研究 [PR #6](https://github.com/allenwoods/goldbach-conjecture/pull/6) 提出的第一个问题。文中和页脚的 PR 6 指研究计划。

对 10 的倍数，将有序素数对按首项模 5 的余数分为两组。证明稿给出两组计数之差的归一化绝对值及双通道相对熵的加权平均上界，并将其应用于 10 倍平方数和显式构造的稀疏集合。文中没有证明每个指定偶数的逐点抵消，也没有给出哥德巴赫表示数的新下界。证明尚待独立复核，未做 Lean 形式化或首创性认定。

- `note.typ` 为六页中文证明稿，使用 Typst 0.15.2 编译。正文引用的文献链接嵌在文件中。
- `check_mod5.py` 只依赖 Python 3.10 或更新版本的标准库。程序执行有限项核对，不能验证渐近估计。
- `checks.txt` 是本次运行输出。

## 复现

从仓库根目录运行以下命令。编译输出和本次运行记录写入临时目录，以便与提交版本对照。

```sh
cd paper/mod5-entropy
out=$(mktemp -d)
typst compile note.typ "$out/Mod5-Entropy.pdf"
python3 check_mod5.py > "$out/checks.txt"
diff -u checks.txt "$out/checks.txt"
```

所用字体包括 New Computer Modern、New Computer Modern Math、Noto Serif CJK SC、Noto Sans CJK SC 和 Inter。缺少中文字体时请安装相应字体或修改 note.typ 的字体组。

只进行数值复核时，无需安装 Typst。在本目录运行 `python3 check_mod5.py` 即可。程序检查以下四项。

1. 按整数卷积验证 999 个有序表示数差与二元 KL 界。
2. 对分母不超过 100 的既约相位及一族本原实特征做数值检验，检查两组平方项相消、混合项与 Gauss 和的上界。局部和在检验中省略了共同的欧拉函数分母。相位和用复数近似，容差为 1e-7。
3. 枚举四个小规模组合例子的同和元组并计算其碰撞概率。
4. 用筛生成素数并重算第 6 页的七行数据。
