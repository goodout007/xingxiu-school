# TOOLS.md - Local Notes

Skills define _how_ tools work. This file is for _your_ specifics — the stuff that's unique to your setup.

## What Goes Here

Things like:

- Camera names and locations
- SSH hosts and aliases
- Preferred voices for TTS
- Speaker/room names
- Device nicknames
- Anything environment-specific

## Examples

```markdown
### Cameras

- living-room → Main area, 180° wide angle
- front-door → Entrance, motion-triggered

### SSH

- home-server → 192.168.1.100, user: admin

### TTS

- Preferred voice: "Nova" (warm, slightly British)
- Default speaker: Kitchen HomePod
```

## Why Separate?

Skills are shared. Your setup is yours. Keeping them apart means you can update skills without losing your notes, and share skills without leaking your infrastructure.

---

Add whatever helps you do your job. This is your cheat sheet.

---

## 宝塔面板配置

### Windows 服务器 - 192.168.1.27

- **面板地址**: http://192.168.1.27:8888/cGSZIMnj
- **用户名**: wemSKg2W
- **密码**: BXxZYEms
- **API 密钥**: XnGTERSTxaAbtRXFtOLupTkhphToKzqQ
- **服务器系统**: Windows 10
- **代码路径**: d:/wwwroot/qipai
- **数据库**: 
  - 账号：daxiao123
  - 密码：daxiao123
  - 类型：MySQL (默认)

---

## 高德地图配置

### API Key

- **Key**: `63eecfa917b3458955d54445aa11d9d8`
- **服务平台**: Web 服务
- **IP 白名单**: 116.114.66.214;127.0.0.1
- **环境变量**: `AMAP_KEY`

### 技能位置

- **路径**: `~/.openclaw/workspace/skills/amap/`
- **主入口**: `index.js`
- **CLI 工具**: `cli.js`

### 可用功能

| 功能 | 命令 | 示例 |
|------|------|------|
| 地理编码 | `geo <地址>` | `geo 北京市朝阳区天安门` |
| 逆地理编码 | `reverse <坐标>` | `reverse 116.4074,39.9042` |
| 天气查询 | `weather <城市>` | `weather 北京` |
| 驾车路线 | `drive <起点> <终点>` | `drive 北京 上海` |
| 公交路线 | `transit <起点> <终点> [城市]` | `transit 海淀 朝阳 北京` |
| 步行路线 | `walk <起点> <终点>` | `walk 地铁站 目的地` |
| POI 搜索 | `search <关键词> [城市]` | `search 加油站 北京` |
| 周边搜索 | `nearby <类型> <坐标> [半径]` | `nearby 餐厅 116.4074,39.9042 1000` |
| 距离计算 | `distance <起点> <终点>` | `distance 北京 上海` |
