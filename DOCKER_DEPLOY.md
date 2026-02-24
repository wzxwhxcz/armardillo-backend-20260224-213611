# Armadillo Docker 一键部署

## 1. 启动

在 `armardillo` 目录执行：

```bash
docker compose up -d --build
```

## 2. 查看状态

```bash
docker compose ps
docker compose logs -f app
```

默认端口：

- HTTP 资源服务：`8000`
- TCP 业务端口：`8080`
- Shell 端口：`15000`
- Xposed Shell 端口：`16000`
- MySQL：`3306`
- Redis：`6379`

## 3. 停止

```bash
docker compose down
```

如需同时删除数据卷：

```bash
docker compose down -v
```

## 4. 初始化内容

`app` 容器首次启动会自动在 `/app/data` 初始化：

- `config/config.properties`
- `config/handle/*.json`
- `language/*.properties`
- `res/static/framework.jar`
- `plugin/*.jar`
- `res/static/rsa/*.txt`（若不存在则自动生成）

MySQL 首次启动会执行：

- `docker/mysql/init/01-schema.sql`

## 5. 常用环境变量（app）

可在 `docker-compose.yml` 的 `app.environment` 中修改：

- `ARM_PROFILE`：默认 `docker`
- `ARM_DATA_DIR`：默认 `/app/data`
- `ARM_HTTP_PORT`：默认 `8000`
- `ARM_TCP_START`：默认 `8080`
- `ARM_TCP_END`：默认 `8080`
- `ARM_SHELL_PORT`：默认 `15000`
- `ARM_XPOSED_PORT`：默认 `16000`
- `ARM_IO_THREADS`：默认 `256`
- `JAVA_OPTS`：额外 JVM 参数

RSA 可通过环境变量覆盖（Base64 原文）：

- `ARM_RSA_EN_PRIVATE_B64`
- `ARM_RSA_EN_PUBLIC_B64`
- `ARM_RSA_SIGN_PRIVATE_B64`
- `ARM_RSA_SIGN_PUBLIC_B64`

## 6. 客户端密钥兼容说明

当前仓库未包含历史 `en_private`，若你已有线上客户端并依赖固定公钥，需将对应 RSA 密钥通过上面的环境变量注入，否则客户端可能无法解密响应。

## 7. 数据目录建议

生产建议把 `arm_app_data` 改成宿主机绑定目录，便于备份：

```yaml
services:
  app:
    volumes:
      - ./data:/app/data
```
