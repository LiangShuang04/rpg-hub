import json,sys
# Print the last N assistant text messages from a Claude transcript (a cheap handover digest).
path,n=sys.argv[1],int(sys.argv[2]) if len(sys.argv)>2 else 40
out=[]
for line in open(path,encoding='utf-8',errors='replace'):
    try: d=json.loads(line)
    except Exception: continue
    m=d.get('message') or {}
    if d.get('type')!='assistant' or not isinstance(m.get('content'),list): continue
    t=' '.join(c.get('text','') for c in m['content'] if c.get('type')=='text').strip()
    if t: out.append(t[:1200])
print('\n\n---\n\n'.join(out[-n:]))
