# -*- coding: utf-8 -*-
"""Remove the whole chat page (page-chat) and every chat-only injection from index.html.

Run once; idempotent (skips when page-chat is already gone).
"""
import io
import re

P = r"tmp\_apkx\index.html"
s = io.open(P, encoding="utf-8").read()
orig = len(s)

if 'id="page-chat"' not in s:
    print("already stripped, len", len(s))
    raise SystemExit(0)

# 1) inline style/script blocks that only serve the chat page
DROP_IDS = ["v14css", "v14chat", "v15bridge", "v17css", "v17js", "v18css", "v18js",
            "v19css", "v19js", "v20css", "v20js", "v22skills", "v22tools"]
for sid in DROP_IDS:
    for tag in ("style", "script"):
        pat = re.compile(r'<%s id="%s"[^>]*>.*?</%s>\s*' % (tag, sid, tag), re.S)
        s, n = pat.subn("", s)
        if n:
            print("dropped <%s id=%s> x%d" % (tag, sid, n))

# 2) the page-chat section, with its markers
i = s.find('<section class="page" id="page-chat">')
if i >= 0:
    depth = 0
    j = i
    while True:
        nxt = s.find("<section", j + 1)
        close = s.find("</section>", j + 1)
        if close < 0:
            raise SystemExit("no closing section for page-chat")
        if 0 <= nxt < close:
            depth += 1
            j = nxt
            continue
        if depth == 0:
            j = close
            break
        depth -= 1
        j = close
    end = j + len("</section>")
    # swallow the marker comments / blank lines around it
    start = i
    before = s.rfind("<!-- @@v15:agentpage @@ -->", 0, i)
    if before >= 0 and i - before < 120:
        start = before
    after = s.find("<!-- @@v15:agentpage:end @@ -->", end)
    if after >= 0 and after - end < 40:
        end = after + len("<!-- @@v15:agentpage:end @@ -->")
    print("removing chat section %d..%d (%d chars)" % (start, end, end - start))
    s = s[:start] + s[end:]

# 3) dock tab
m = re.search(r'\s*<button class="tab[^"]*" data-page="chat">.*?</button>', s, re.S)
if m:
    print("removing chat tab at", m.start())
    s = s[:m.start()] + s[m.end():]

# 4) the "对话模式" entry button in the gateway page
m = re.search(r'\s*<button class="btn pgc-open" id="btnOpenChat".*?</button>', s, re.S)
if m:
    print("removing #btnOpenChat at", m.start())
    s = s[:m.start()] + s[m.end():]

# 5) page map entry + its click binding
n = s.count("chat: 'page-chat', ")
s = s.replace("chat: 'page-chat', ", "")
print("pageMap chat entries removed", n)
n = s.count("var open = el('btnOpenChat');")
s = s.replace("var open = el('btnOpenChat');", "var open = null;")
print("btnOpenChat bindings neutralised", n)

io.open(P, "w", encoding="utf-8", newline="\n").write(s)
print("done len %d -> %d (-%d)" % (orig, len(s), orig - len(s)))
for k in ["page-chat", "agMsgs", "agInput", "__agentPage", "__agentDrawer", '__agentCore"', "btnOpenChat", "data-page=\"chat\""]:
    print("  refs %-16s %d" % (k, s.count(k)))
