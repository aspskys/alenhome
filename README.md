# AlenHome

Alen Infra 产品全家桶的统一入口页（静态站点），域名：https://aspskys.cv

## 结构

- `index.html` — 页面结构
- `styles.css` — 样式
- `app.js` — 滚动渐入动画与年份
- `deploy.sh` — 构建/部署脚本（nginx 容器 + cftunnel 路由）

## 部署

```bash
./deploy.sh
```

默认监听 `127.0.0.1:3020`，通过 Cloudflare Tunnel 映射 `aspskys.cv`。

## 包含的产品

| 产品 | 域名 |
|---|---|
| Bifrost | https://aleninfra.cv |
| WeKnora (alendata) | https://alendata.cv |
| AIHOT (alenhot) | https://alenhot.cv |
| Rakazo (alenwork) | https://alenwork.cv |
| Agent2API (alenapi) | https://api.aleninfra.cv |
