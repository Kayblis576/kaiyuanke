# 分支协作练习

练习目标：记录一次分支协作。

在仓库的本地副本里，从最新的 `main` 创建练习分支：

```sh
git switch main
git pull --ff-only
git switch -c practice/my-first-change
```

修改这份文件中的练习目标，再检查并提交：

```sh
git diff -- practice.md
git add practice.md
git diff --cached
git commit -m "docs: 修改练习目标"
git push -u origin practice/my-first-change
```

在 GitHub 上选择 `main` 作为 PR 的目标分支。在描述里写清楚改了哪一行，以及希望对方检查什么。完成后，打开 PR 的「Files changed」，确认只包含预期改动。

## 合并冲突练习

在 PowerShell 中运行 `.scriptsmerge-conflict-demo.ps1`。脚本会在临时目录创建一个独立仓库，用两个分支修改同一行，然后停在冲突处。

1. 打开脚本打印的目录，用 `git status` 查看冲突文件。
2. 编辑 `practice.md`，决定最终保留的内容，并删掉 `<<<<<<<`、`=======` 和 `>>>>>>>` 标记。
3. 运行 `git add practice.md` 和 `git commit`，再用 `git status` 确认合并完成。

如果只想退出练习，可以在临时仓库运行 `git merge --abort`。
