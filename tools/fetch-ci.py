import json, sys, urllib.request, urllib.parse, os, time
G = "https://git.libretro.com"
out = sys.argv[1]
def get(url):
    for i in range(6):
        try:
            with urllib.request.urlopen(url, timeout=60) as r:
                return r.read()
        except urllib.error.HTTPError as e:
            if e.code == 429: time.sleep(10 * (i + 1)); continue
            if e.code == 404: return None
            raise
    return None
projs = []
for page in range(1, 30):
    d = json.loads(get(f"{G}/api/v4/groups/4/projects?per_page=100&page={page}&include_subgroups=true&simple=true"))
    if not d: break
    projs += d
os.makedirs(out, exist_ok=True)
idx = open(os.path.join(out, "_index.tsv"), "w")
for p in projs:
    path, br = p["path_with_namespace"], p.get("default_branch")
    if not br: continue
    fn = os.path.join(out, path.replace("/", "__") + ".yml")
    if not os.path.exists(fn):
        y = get(f"{G}/{path}/-/raw/{urllib.parse.quote(br)}/.gitlab-ci.yml")
        time.sleep(0.4)
        if y is None: continue
        open(fn, "wb").write(y)
    idx.write(f"{path}\t{br}\t{p.get('http_url_to_repo')}\n"); idx.flush()
print("done", file=sys.stderr)
