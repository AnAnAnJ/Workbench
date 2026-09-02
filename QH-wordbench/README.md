# 哆啦A梦百宝箱

独立的静态工作台项目，公开访问入口为 `https://sj-app-down.jm.ijunj.com/index.html`。

公网访问入口：`https://sj-app-down.jm.ijunj.com/index.html`

## Project Structure

```text
QH-wordbench/
  public/
    index.html
    chengde-south-ulaanbutong-route.html
  deploy/
    nginx.conf
  Dockerfile
  build-amd64.sh
```

- `public/`: static workbench page.
- `deploy/`: deployment configuration.
- `Dockerfile`: nginx image definition.
- `build-amd64.sh`: linux/amd64 image build and export script.
