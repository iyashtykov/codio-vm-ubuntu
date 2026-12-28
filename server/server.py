"""A tiny web server that runs inside the VM: /, /ping, /time, /hello/<name>."""
import platform
from datetime import datetime
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

PORT = 3344


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/":
            self.reply(f"Hello from the VM {platform.node()} ({platform.system()})")
        elif self.path == "/ping":
            self.reply("pong")
        elif self.path == "/time":
            self.reply(datetime.now().isoformat(timespec="seconds"))
        elif self.path.startswith("/hello/"):
            self.reply("Hello, " + self.path[len("/hello/"):])
        else:
            self.reply("Not found", status=404)

    def reply(self, text, status=200):
        body = (text + "\n").encode()
        self.send_response(status)
        self.send_header("Content-Type", "text/plain; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)


ThreadingHTTPServer(("", PORT), Handler).serve_forever()
