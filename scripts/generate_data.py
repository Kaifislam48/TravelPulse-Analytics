from pathlib import Path
import random,csv,datetime,calendar
ROOT=Path(__file__).resolve().parents[1]; DATA=ROOT/'data'; DATA.mkdir(exist_ok=True)
r=random.Random(42)
def save(name,header,rows):
 with (DATA/(name+'.csv')).open('w',newline='',encoding='utf-8') as f:
  w=csv.writer(f);w.writerow(header);w.writerows(rows)
cities=['Delhi','Mumbai','Bengaluru','Chennai','Hyderabad','Pune','Kolkata','Ahmedabad']
places=[('Dubai','UAE'),('Bali','Indonesia'),('Goa','India'),('Bangkok','Thailand'),('Singapore','Singapore'),('Paris','France'),('London','UK'),('Maldives','Maldives'),('Manali','India'),('Tokyo','Japan')]
products=['Hotels','Flights','Holidays']
agents=[(i,f'Agency {i:03}',r.choice(cities)) for i in range(1,501)]
suppliers=[(i,f'Supplier {i:03}',products[(i-1)%3]) for i in range(1,101)]
destinations=[(i,*p) for i,p in enumerate(places,1)]
save('dim_agents',['agent_id','agency_name','city'],agents);save('dim_suppliers',['supplier_id','supplier_name','product_type'],suppliers);save('dim_destinations',['destination_id','destination','country'],destinations)
head=['booking_id','booking_date','agent_id','supplier_id','destination_id','product_type','status','booking_value','supplier_cost','platform_revenue','direct_cost','gross_profit','refund_amount','cancellation_reason','refund_days']
rows=[]; flat=[]
for i in range(1,25001):
 y=r.choice([2024,2025]);m=r.choices(range(1,13),weights=[8,7,8,9,12,13,10,9,8,10,13,15])[0]; day=r.randint(1,calendar.monthrange(y,m)[1]); dt=f'{y}-{m:02}-{day:02}'
 a=r.choices(range(1,501),weights=[5 if j<=50 else 1 for j in range(1,501)])[0]; p=r.choices(products,[46,34,20])[0]; s=r.choice([x[0] for x in suppliers if x[2]==p]); d=r.choices(range(1,11),[18,12,15,13,10,6,6,8,7,5])[0]
 cancel=.075+(.09 if d==2 else 0)+(.08 if s<=6 else 0); status=r.choices(['Fulfilled','Cancelled','Failed'],[1-cancel-.025,cancel,.025])[0]
 value=r.randint(*{'Hotels':(3500,60000),'Flights':(2500,45000),'Holidays':(18000,150000)}[p]); rev=round(value*r.uniform(.07,.15)) if status=='Fulfilled' else 0; cost=value-rev if status=='Fulfilled' else 0; direct=round(value*.012) if status=='Fulfilled' else (100 if status=='Cancelled' else 30); profit=rev-direct; refund=value if status=='Cancelled' else 0; reason=r.choice(['Customer request','Supplier unavailable','Price change','Schedule change']) if status=='Cancelled' else ''; days=r.randint(2,14) if status=='Cancelled' else ''
 row=(i,dt,a,s,d,p,status,value,cost,rev,direct,profit,refund,reason,days);rows.append(row);flat.append((*row,agents[a-1][1],agents[a-1][2],suppliers[s-1][1],*places[d-1],dt[:7]))
save('fact_bookings',head,rows);save('bookings_flat',head+['agency_name','agent_city','supplier_name','destination','country','month'],flat)
assert len({x[0] for x in rows})==25000
assert all(x[11]==x[9]-x[10] and (x[7]==x[8]+x[9] if x[6]=='Fulfilled' else x[8]==x[9]==0) for x in rows)
print('Generated and validated 25,000 synthetic bookings.')
