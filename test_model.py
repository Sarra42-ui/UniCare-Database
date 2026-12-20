"""Run with Python 3.10+. A portable model of the supplied fixed SQL fixture only."""
import re, sqlite3, statistics, time, sys
from pathlib import Path
root=Path(__file__).parent
setup=next(root.glob('*Setup.sql')).read_text(encoding='utf8')
dump=next(root.glob('*Dump.sql')).read_text(encoding='utf8')
tests=next(root.glob('*Verification.sql')).read_text(encoding='utf8')
db=sqlite3.connect(':memory:',cached_statements=0)
run=db.execute
run('PRAGMA foreign_keys=ON')
print(sys.version.split()[0],sqlite3.sqlite_version)
for name,block in re.findall(r'CREATE TABLE (\w+) \((.*?)\) ENGINE=InnoDB;',setup,re.S):
    fields=[]
    for line in re.split(r',\s*\n  (?=\w)',block.strip()):
        if line.startswith('KEY '): continue
        line=re.sub(r'UNIQUE KEY \w+','UNIQUE',line)
        line=re.sub(r"ENUM\(([^)]+)\)",lambda m:'TEXT CHECK ('+line.split()[0]+' IN ('+m[1]+'))',line)
        fields.append(line.replace(' UNSIGNED','').replace('AUTO_INCREMENT ','').replace(' ON UPDATE CURRENT_TIMESTAMP',''))
    run('CREATE TABLE '+name+' ('+','.join(fields)+')')
    run(re.search('INSERT INTO `'+name+'` VALUES .*?;',dump)[0])
    print(name,run('SELECT COUNT(*) FROM '+name).fetchone()[0])
assert not run('PRAGMA foreign_key_check').fetchall()
for i in range(4,9):
    query=tests.split('-- '+str(i)+'.')[1].split('\n',1)[1].split(';')[0]
    rows=run(query).fetchall()
    print(i,len(rows),rows if i in (6,7) else '')
    assert len(rows)==[4,3,8,5,3][i-4]
    if i==4: assert len({r[0] for r in rows})==4 and sum(r[5] is None for r in rows)==1
    if i in (6,7): assert sum(r[1] for r in rows)==4
for event in ['INSERT','UPDATE']:
    run(f"""CREATE TRIGGER sensitive_{event} BEFORE {event} ON reports
    WHEN NEW.confidentiality_level='standard' AND EXISTS
    (SELECT 1 FROM report_categories WHERE category_id=NEW.category_id AND is_sensitive=1)
    BEGIN SELECT RAISE(ABORT,'sensitive category'); END""")
for stmt,cause in [
 ("UPDATE rooms SET capacity=0 WHERE room_id=1","CHECK"),
 ("UPDATE reports SET status_id=250 WHERE report_id=1","FOREIGN KEY"),
 ("UPDATE reports SET reference_no='UC-2026-0002' WHERE report_id=1","UNIQUE"),
 ("UPDATE reports SET resolved_at='2000-01-01' WHERE report_id=1","CHECK"),
 ("UPDATE reports SET confidentiality_level='standard' WHERE report_id=2","sensitive"),
 ("INSERT INTO reports(report_id,reference_no,submitted_by_student_user_id,category_id,status_id,title,description) VALUES(5,'NEW',1,2,1,'test','test')","sensitive")]:
    try: run(stmt)
    except sqlite3.IntegrityError as error:
        print(error)
        assert cause in str(error)
    else: raise AssertionError(stmt)
run("UPDATE reports SET confidentiality_level='restricted' WHERE report_id=2")
q='SELECT report_id,created_at FROM workload WHERE student=42 ORDER BY created_at DESC LIMIT 10'
for n in [10000,50000,100000]:
    run('CREATE TABLE workload(report_id INTEGER PRIMARY KEY,student INTEGER,created_at INTEGER)')
    db.executemany('INSERT INTO workload VALUES (?,?,?)',((i,i%1000,i) for i in range(n)))
    for index in [False,True]:
        if index: run('CREATE INDEX history ON workload(student,created_at)')
        print(n,index,run('EXPLAIN QUERY PLAN '+q).fetchall())
        values=[]
        for j in range(36):
            t=time.perf_counter_ns()
            rows=run(q).fetchall()
            values.append((time.perf_counter_ns()-t)/1000)
        if not index: original=rows
        assert rows==original and len(rows)==10
        print('median us',statistics.median(values[5:]))
    run('DROP TABLE workload')
