# 股票监控配置

**设置时间**: 2026 年 3 月 10 日 22:37  
**设置人**: 丽丽（AI 助手）

---

## 📊 监控股票列表

| 股票名称 | 代码 | 市场 | 预警线 | 当前价 | 状态 |
|---------|------|------|-------|-------|------|
| **中毅达** | 600610 | 沪市 | -5% | ¥-- | ⏸️ 待监控 |
| **渤海药业** | 600488 | 沪市 | -5% | ¥-- | ⏸️ 待监控 |
| **亿纬锂能** | 300014 | 深市 | -5% | ¥-- | ⏸️ 待监控 |

---

## 🚨 预警规则

**触发条件**: 任意股票下跌超过 **5%**

**通知方式**: 飞书消息

**通知内容**:
- 股票名称和代码
- 当前价格
- 涨跌幅
- 详细数据（开盘/最高/最低/成交量）
- 预警时间

---

## ⚙️ 监控配置

| 配置项 | 值 | 说明 |
|--------|-----|------|
| 检查间隔 | 300 秒 | 每 5 分钟检查一次 |
| 交易时间 | 09:30-15:00 | 仅在交易时间监控 |
| 预警线 | -5% | 下跌超过 5% 触发 |
| 通知渠道 | 飞书 | 即时消息通知 |

---

## 📁 相关文件

| 文件 | 路径 | 用途 |
|------|------|------|
| 监控脚本 | `/home/haha/.openclaw/workspace/stock_monitor.py` | 主监控程序 |
| 配置文件 | `/home/haha/.openclaw/workspace/stock_monitor_config.md` | 本配置文件 |
| 日志文件 | `/home/haha/.openclaw/workspace/logs/stock_monitor.log` | 监控日志 |

---

## 🎯 启动方式

### 方式 1：后台运行（推荐）

```bash
cd /home/haha/.openclaw/workspace
nohup python3 stock_monitor.py > logs/stock_monitor.log 2>&1 &
```

### 方式 2：前台运行（调试用）

```bash
cd /home/haha/.openclaw/workspace
python3 stock_monitor.py
```

### 方式 3：systemd 服务（永久运行）

```bash
sudo systemctl enable stock-monitor
sudo systemctl start stock-monitor
```

---

## 📋 检查监控状态

### 查看进程

```bash
ps aux | grep stock_monitor
```

### 查看日志

```bash
tail -f /home/haha/.openclaw/workspace/logs/stock_monitor.log
```

### 停止监控

```bash
pkill -f stock_monitor.py
```

---

## 🔄 修改预警线

编辑 `stock_monitor.py` 文件，修改 `STOCKS` 列表中的 `threshold` 值：

```python
STOCKS = [
    {
        'name': '中毅达',
        'code': '600610',
        'market': 'SH',
        'threshold': -5.0  # 修改这里
    },
    # ...
]
```

---

## 📱 预警消息示例

```
🚨 股票预警！

中毅达 (600610)
当前价：¥8.50
涨跌幅：-5.23%
触发条件：下跌超过 5%

【详细数据】
今开：¥8.95
最高：¥9.00
最低：¥8.45
昨收：¥9.00
成交量：123.5 万手

⏰ 时间：2026-03-11 10:30:00

⚠️ 请注意风险！
```

---

## ⚠️ 注意事项

1. **交易时间监控**
   - 仅在 09:30-15:00 监控
   - 非交易时间自动跳过

2. **网络依赖**
   - 需要网络连接获取股价
   - 使用新浪财经 API

3. **飞书配置**
   - 确保飞书 App ID 和 Secret 有效
   - 确保用户 ID 正确

4. **监控连续性**
   - 建议使用 systemd 服务
   - 开机自动启动

---

## 🎯 下一步

1. **启动监控**
   ```bash
   cd /home/haha/.openclaw/workspace
   nohup python3 stock_monitor.py > logs/stock_monitor.log 2>&1 &
   ```

2. **验证运行**
   ```bash
   ps aux | grep stock_monitor
   tail -f logs/stock_monitor.log
   ```

3. **测试预警**（可选）
   - 临时修改预警线为 -1%
   - 观察是否触发预警
   - 恢复为 -5%

---

**配置完成时间**: 2026-03-10 22:37  
**状态**: ⏸️ 待启动
