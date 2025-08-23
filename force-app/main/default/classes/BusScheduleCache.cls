public class BusScheduleCache
{
	//After you set up partitions, you can use Apex code to perform cache operations on a partition. 
	//For example, use the Cache.SessionPartition and Cache.OrgPartition classes to put, retrieve, or remove values on a specific partition’s cache. 
    private Cache.OrgPartition part;
    private String partitionName = 'local.BusSchedule';
    
	public BusScheduleCache()
    {
        Cache.OrgPartition orgPart = new Cache.OrgPartition(partitionName);
        this.part = orgPart;
    }
    
    public void putSchedule(String busLine, Time[] schedule)
    {
        if(this.part != null)
        {
            //The session cache can store values up to eight hours. The org cache can store values up to 48 hours.
            this.part.put(busLine, schedule);
        }
        else
        {
            throw new BusScheduleCacheException('Nenhuma instância de cache foi encontrada para armazenar o valor.');
        }
    }
    
    public Time[] getSchedule(String busLine)
    {
        Time[] schedules = new List<Time>();
        
        Object cachedData = this.part.get(busLine);
        
        if(cachedData != null)
        {
            List<Time> schedulesBusTime = (List<Time>) cachedData;
            schedules = schedulesBusTime;
        }
        else
        {
        	schedules.add(Time.NewInstance(8,0,0,0));
            schedules.add(Time.NewInstance(17,0,0,0));    
        }
        
        return schedules;
    }
    
    //Example of CacheBuilder Interface, it checks for cache misses, which means you no longer need to check for null cache values yourself. 
    public Time[] getScheduleInfoCache(String busLine)
    {
        // If the value exists in the org cache, it is returned.
        // If the value doesn’t exist, the doLoad(String var) method is re-executed, and the new value is cached and returned.
        List<Time> schedules = (List<Time>) this.part.get(BusScheduleInfoCache.class, 'Santana');
        
        return schedules;
    }
}