# xunlei-speedup-docker

基于 [Sakamakiiizayoi/xunlei-speedup-oauth](https://github.com/Sakamakiiizayoi/xunlei-speedup-oauth) 封装的多架构 Docker 镜像（支持 `linux/amd64`、`linux/arm64`、`linux/arm/v7`），开箱即用，自动刷新 OAuth Token 并定时续期迅雷快鸟宽带提速。

## 快速使用

```yaml
services:
  xunlei-speedup:
    image: ghcr.io/mdzz-123/xunlei-speedup-docker:latest
    container_name: xunlei-speedup
    restart: unless-stopped
    environment:
      TZ: Asia/Shanghai
      INTERVAL_SECONDS: "2700"
      XL_DEVICE_ID: "填你的x-device-id"
      XL_ACCOUNT_REFRESH_TOKEN: "填你的refresh_token"
    volumes:
      - ./data:/data
```

```bash
docker compose pull && docker compose up -d
docker logs -f xunlei-speedup
```

查看当前状态：
```bash
docker exec xunlei-speedup xunlei-speedup status
```
