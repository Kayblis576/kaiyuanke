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
