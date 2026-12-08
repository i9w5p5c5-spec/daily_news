# 每日热点

聚合国内热榜、科技资讯和 Hacker News，每天北京时间 **08:00、12:00、20:00** 通过 GitHub Actions 更新。页面由 [Last30days 中文版](https://github.com/Jesseovo/last30days-skill-cn) 生成，工作流固定使用一个上游提交。

## 启用 GitHub Pages

1. 打开仓库 **Settings → Pages**，将 **Build and deployment → Source** 设为 **GitHub Actions**。
2. 打开 **Settings → Secrets and variables → Actions → Variables**，新建仓库变量 `HOT_PAGES`，值为 `true`。
3. 打开 **Actions → Daily Hot Board → Run workflow**，在默认分支手动运行一次。部署完成后，站点地址为 <https://i9w5p5c5-spec.github.io/daily_news/>。

| 可选变量 | 用途 |
| --- | --- |
| `HOT_SOURCES` | 默认采集 `boards,news,global` 及已配置的自定义 RSS。可填写具体来源，例如 `weibo,baidu,hackernews`。自定义来源列表中加入 `custom` 即可采集自定义 RSS。 |
| `HOT_FEEDS` | 逗号分隔的自定义 RSS，例如 `示例资讯\|https://example.org/feed.xml`。 |
| `HOT_TITLE` | 页面标题，默认为「全网热榜」。 |

部分平台可能限制 GitHub Actions 运行器访问，页面会显示各来源的采集状态。站点还提供 `hot.json` 和 `hot.md`。

## 本地生成

使用 Python 3.12。在本仓库根目录运行以下命令，生成的主页位于 `/tmp/daily-news-site/index.html`。

```bash
upstream_dir=$(mktemp -d)
git -C "$upstream_dir" init
git -C "$upstream_dir" fetch --depth 1 https://github.com/Jesseovo/last30days-skill-cn.git f560345767af3ff89733d2c2b15714eac6a8f436
git -C "$upstream_dir" checkout --detach FETCH_HEAD
bash scripts/build-site.sh "$upstream_dir" /tmp/daily-news-site
```
