#!/usr/bin/env python3
"""E2E smoke test for teaching-plan-system API."""
import json
import sys
import urllib.request
import urllib.error

BASE = "http://localhost:3001"
PASS = 0
FAIL = 0

def req(method, path, data=None, token=None):
    url = f"{BASE}{path}"
    body = json.dumps(data).encode() if data else None
    r = urllib.request.Request(url, data=body, method=method)
    r.add_header("Content-Type", "application/json")
    if token:
        r.add_header("Authorization", f"Bearer {token}")
    try:
        with urllib.request.urlopen(r) as resp:
            return resp.status, json.loads(resp.read())
    except urllib.error.HTTPError as e:
        body = e.read()
        try:
            return e.code, json.loads(body)
        except (json.JSONDecodeError, ValueError):
            return e.code, {"error": body.decode() if body else "empty response", "status": e.code}
    except urllib.error.URLError as e:
        return 0, {"error": str(e.reason)}

def check(label, condition):
    global PASS, FAIL
    if condition:
        print(f"  ✅ {label}")
        PASS += 1
    else:
        print(f"  ❌ {label}")
        FAIL += 1

print("=" * 50)
print("  E2E 冒烟测试 — 教案管理系统")
print("=" * 50)

# 1. Health
print("\n── 基础健康检查 ──")
code, _ = req("GET", "/health")
check(f"GET /health → {code}", code == 200)

# 2. Frontend proxy
try:
    r = urllib.request.urlopen("http://localhost:5173/api/health")
    fe_code = r.status
except Exception as e:
    fe_code = 0
check(f"Frontend proxy /api/health → {fe_code}", fe_code == 200)

# 3. Login
print("\n── 认证 ──")
code, data = req("POST", "/auth/login", {"username": "admin", "password": "admin123"})
token = data.get("data", {}).get("accessToken", "")
check(f"POST /auth/login → {code}, JWT len={len(token)}", code == 200 and len(token) > 20)

# 4. List plans
print("\n── 教案 CRUD ──")
code, data = req("GET", "/teaching-plans", token=token)
items = data.get("data", {}).get("items", [])
check(f"GET /teaching-plans → {len(items)} plan(s)", code == 200)

# 6. Create plan
code, data = req("POST", "/teaching-plans", {
    "title": "E2E测试教案", "courseName": "测试课程", "className": "测试班级",
    "duration": 45, "objectives": "<p>目标</p>", "keyPoints": "<p>要点</p>",
    "process": "<p>过程</p>", "htmlContent": "<p>内容</p>"
}, token=token)
plan_id = data.get("data", {}).get("id", "")
check(f"POST /teaching-plans → created {plan_id[:8]}...", code == 200 and plan_id)

# 7. Get single plan
code, data = req("GET", f"/teaching-plans/{plan_id}", token=token)
title = data.get("data", {}).get("title", "")
check(f"GET /teaching-plans/:id → title='{title}'", title == "E2E测试教案")

# 8. Update plan
code, data = req("PUT", f"/teaching-plans/{plan_id}", {"title": "E2E测试教案-已更新"}, token=token)
title2 = data.get("data", {}).get("title", "")
check(f"PUT /teaching-plans/:id → title='{title2}'", title2 == "E2E测试教案-已更新")

# 9. Analytics
print("\n── 数据分析 ──")
for ep in ["workload", "execution", "quality"]:
    code, data = req("GET", f"/analytics/{ep}", token=token)
    ok = data.get("success", False)
    check(f"GET /analytics/{ep} → success={ok}", code == 200 and ok)
code, data = req("GET", "/analytics/trend", token=token)
ok = data.get("success", False)
check(f"GET /analytics/trend → success={ok}", code == 200 and ok)

# 10. Templates
print("\n── 模板 ──")
code, data = req("GET", "/plan-templates", token=token)
ok = data.get("success", False)
check(f"GET /plan-templates → success={ok}", code == 200 and ok)

# 11. Export preview (needs :id in URL path)
print("\n── 导出 ──")
code, data = req("POST", f"/export/preview/{plan_id}", token=token)
ok = data.get("success", False)
check(f"POST /export/preview/:id → success={ok}", code == 200 and ok)

# 12. Cleanup
print("\n── 清理 ──")
code, _ = req("DELETE", f"/teaching-plans/{plan_id}", token=token)
check(f"DELETE /teaching-plans/:id → {code}", code == 200)

# Summary
print("\n" + "=" * 50)
print(f"  结果: {PASS} 通过, {FAIL} 失败")
print("=" * 50)
sys.exit(1 if FAIL > 0 else 0)
