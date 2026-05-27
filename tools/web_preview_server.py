from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
import os
import sys


WEB_ROOT = Path(__file__).resolve().parents[1] / "build" / "web"


class SpaHandler(SimpleHTTPRequestHandler):
    def end_headers(self) -> None:
        self.send_header("Cache-Control", "no-store, no-cache, must-revalidate, max-age=0")
        self.send_header("Pragma", "no-cache")
        self.send_header("Expires", "0")
        super().end_headers()

    def translate_path(self, path: str) -> str:
        clean_path = path.split("?", 1)[0].split("#", 1)[0]
        translated = super().translate_path(clean_path)
        return translated

    def do_GET(self) -> None:
        requested_path = self.translate_path(self.path)
        if self.path.startswith("/assets/") or self.path.startswith("/icons/"):
            return super().do_GET()

        if os.path.exists(requested_path) and not os.path.isdir(requested_path):
            return super().do_GET()

        self.path = "/index.html"
        return super().do_GET()


def main() -> None:
    port = int(sys.argv[1]) if len(sys.argv) > 1 else 8090
    os.chdir(WEB_ROOT)
    server = ThreadingHTTPServer(("127.0.0.1", port), SpaHandler)
    print(f"Serving Flutter web with SPA fallback at http://127.0.0.1:{port}")
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        server.server_close()


if __name__ == "__main__":
    main()
