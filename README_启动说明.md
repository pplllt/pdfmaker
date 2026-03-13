# PDFMaker 公司文档生成系统 - 启动说明

## 📌 重要提示

**关机后数据不会丢失！** 所有数据都保存在 PostgreSQL 数据库中。  
但是需要**手动启动服务**才能访问网页。

---

## 🚀 快速启动（推荐）

### 方法一：双击启动脚本
1. 打开文件夹 `c:\Users\plt1\Desktop\pdfmaker-master`
2. 双击运行 **`start.bat`**
3. 等待两个窗口弹出
4. 打开浏览器访问：**http://localhost:5173**

### 方法二：手动启动

#### 第一步：启动后端
```bash
# 打开命令提示符或 PowerShell
cd c:\Users\plt1\Desktop\pdfmaker-master\backend
py -3.11 manage.py runserver
```
保持此窗口不关闭

#### 第二步：启动前端
打开**新的**命令提示符或 PowerShell 窗口：
```bash
cd c:\Users\plt1\Desktop\pdfmaker-master\frontend
"C:\Program Files\nodejs\npm.cmd" run dev
```
保持此窗口不关闭

#### 第三步：访问网页
打开浏览器访问：**http://localhost:5173**

---

## 🔐 测试账号

- **用户名**: testuser
- **密码**: 123456
- **余额**: ¥100.00

---

## 📁 文件位置

- **项目目录**: `c:\Users\plt1\Desktop\pdfmaker-master`
- **数据库**: PostgreSQL (本地，端口 5432)
- **生成的文档**: `backend/media/documents/`
- **文档模板**: `backend/templates/`

---

## ⚙️ 服务说明

### 当前运行的服务

| 服务 | 地址 | 说明 |
|------|------|------|
| **前端开发服务器** | http://localhost:5173 | Vue 3 + Vite |
| **后端 API 服务器** | http://localhost:8000 | Django REST Framework |
| **PostgreSQL 数据库** | localhost:5432 | 数据存储 |

### 如何停止服务

1. **关闭 start.bat 打开的两个窗口**
   - 一个标题是 "PDFMaker Backend"
   - 一个标题是 "PDFMaker Frontend"

2. 或者在对应的命令行窗口按 `Ctrl + C`

---

## 🛠️ 常见问题

### Q1: 关机后找不到页面了？
**A**: 这是因为服务没有自动启动。每次开机后需要运行 `start.bat` 或手动启动服务。

### Q2: 数据会丢失吗？
**A**: **不会！** 所有数据都保存在 PostgreSQL 数据库中，包括：
- 用户账号和余额
- 生成的文档记录
- 交易订单记录

### Q3: 如何让服务开机自启动？
**A**: 如果需要开机自动启动，可以：
1. 将 `start.bat` 的快捷方式放到"启动"文件夹
2. 或者使用 Windows 任务计划程序设置开机启动

### Q4: 前端或后端启动失败？
**A**: 检查以下几点：
- Python 是否安装：运行 `py --version`
- Node.js 是否安装：运行 `node --version`
- PostgreSQL 是否运行：检查服务管理器中的 PostgreSQL 服务
- 端口是否被占用：8000 或 5173 端口可能被其他程序占用

### Q5: 生成的 Word 文档在哪里？
**A**: 生成的文档保存在：
```
c:\Users\plt1\Desktop\pdfmaker-master\backend\media\documents\
```
按用户 ID 和日期分级存储。

---

## 📊 功能列表

### ✅ 已实现功能

1. **用户系统**
   - 注册/登录
   - JWT Token 认证
   - 钱包余额管理

2. **PDF 生成功能**（原有）
   - 简单个人信息 PDF
   - 收费：¥2.00/次

3. **公司文档生成**（新增）✨
   - 确认单.docx + .pdf
   - SCR 重要控制人登记册.xlsx + .pdf
   - 中文章程.doc + .pdf
   - 注册地址及变更.doc + .pdf
   - 收费：¥10.00/套

4. **历史记录**
   - 查看已生成的 PDF 文档
   - 查看已生成的公司文档
   - 支持重新下载

5. **钱包系统**
   - 查看余额
   - 充值（原型阶段为手动充值）
   - 消费记录

---

## 🎯 下次开机后的操作步骤

1. **双击** `start.bat` 文件
2. 等待两个黑色窗口弹出
3. 打开浏览器，访问 **http://localhost:5173**
4. 使用测试账号登录
5. 点击左侧菜单 **"生成公司文档"**
6. 填写公司信息并提交
7. 下载生成的 Word 和 PDF 文档

---

## 📞 技术支持

如遇到问题，请检查：
1. PostgreSQL 数据库是否正常运行
2. Python 和 Node.js 是否正确安装
3. 端口 8000 和 5173 是否被占用

---

**祝你使用愉快！** 🎉
