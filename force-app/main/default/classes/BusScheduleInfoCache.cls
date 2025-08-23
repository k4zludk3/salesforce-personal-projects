public class BusScheduleInfoCache implements Cache.CacheBuilder
{
    //Contains the logic that builds a cached value. You don’t call this method directly.
    //@parameters
    //String key - A case-sensitive string value used to build a cached value. This parameter is also used as part of the unique key that identifies the cached value.
	public Object doLoad(String key)
    {
        List<Time> schedules = new List<Time>{Time.newInstance(17, 0, 0, 0), Time.newInstance(8, 0, 0, 0)};
        return schedules;
    }
}