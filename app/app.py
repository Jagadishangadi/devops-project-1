from flask import Flask, jsonify
import socket, os, datetime, time

app = Flask(__name__)
START_TIME = time.time()
request_count = 0

@app.route("/")
def home():
    global request_count
    request_count += 1
    hostname = socket.gethostname()
    uptime   = int(time.time() - START_TIME)
    env      = os.getenv("APP_ENV", "production")
    return f"""<!DOCTYPE html>
<html>
<head>
  <title>DevOps Project 1</title>
  <style>
    body {{ font-family: 'Segoe UI', sans-serif; background: #0f172a; color: #e2e8f0;
           display: flex; justify-content: center; align-items: center;
           min-height: 100vh; margin: 0; }}
    .card {{ background: #1e293b; border: 1px solid #334155;
             border-radius: 12px; padding: 40px 48px; max-width: 520px; width: 100%; }}
    h1 {{ color: #38bdf8; font-size: 22px; margin: 0 0 24px; }}
    .row {{ display: flex; justify-content: space-between;
            padding: 10px 0; border-bottom: 1px solid #334155; font-size: 14px; }}
    .row:last-child {{ border-bottom: none; }}
    .label {{ color: #94a3b8; }}
    .value {{ color: #f1f5f9; font-weight: 500; font-family: monospace; }}
    .badge {{ background: #166534; color: #86efac; padding: 2px 10px;
              border-radius: 20px; font-size: 12px; }}
    p.hint {{ color: #64748b; font-size: 12px; margin-top: 24px; text-align: center; }}
  </style>
</head>
<body>
  <div class="card">
    <h1>DevOps Project 1 &nbsp;<span class="badge">LIVE</span></h1>
    <div class="row"><span class="label">Instance ID</span><span class="value">{hostname}</span></div>
    <div class="row"><span class="label">Environment</span><span class="value">{env}</span></div>
    <div class="row"><span class="label">Requests served</span><span class="value">{request_count}</span></div>
    <div class="row"><span class="label">Uptime</span><span class="value">{uptime}s</span></div>
    <div class="row"><span class="label">Time (UTC)</span><span class="value">{datetime.datetime.utcnow().strftime('%H:%M:%S')}</span></div>
    <p class="hint">Refresh to see a different instance — that's load balancing working.</p>
  </div>
</body>
</html>"""

@app.route("/health")
def health():
    return jsonify(status="ok", instance=socket.gethostname()), 200

@app.route("/info")
def info():
    return jsonify(
        instance=socket.gethostname(),
        uptime=int(time.time() - START_TIME),
        requests=request_count,
        env=os.getenv("APP_ENV", "production")
    ), 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=80)
