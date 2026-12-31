import json,sys,datetime
out=[]
for l in open(sys.argv[1]):
    i=l.find('{')
    if i<0: continue
    try: d=json.loads(l[i:])
    except: continue
    x=d['data']; c={'id':d['id']}
    for k in ['name','state','updated','note','caution','triggers','stocks']: c[k]=x.get(k,'' if k not in('triggers','stocks') else [])
    out.append(c)
out.sort(key=lambda c:str(c['updated']),reverse=True)
kst=datetime.datetime.now(datetime.timezone.utc).replace(tzinfo=None)+datetime.timedelta(hours=9)
json.dump({'exported':kst.strftime('%Y-%m-%d'),'exportedAt':kst.strftime('%Y-%m-%d %H:%M'),'cards':out},open(sys.argv[2],'w'),ensure_ascii=False,indent=0)
print(len(out),[c['id']+':'+c['updated'] for c in out])
