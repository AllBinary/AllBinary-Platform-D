// Generated Code Do Not Modify
module org_allbinary_media_graphics_geography_pathfinding_BasicGeographicMapExtractedPathsCacheFactory;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_logic_util_cache_BaseBasicArrayListCache;
static import org_allbinary_util_BasicArrayListS;
static import org_allbinary_media_graphics_geography_pathfinding_BasicGeographicMapExtractedPathCacheFactory;

class BasicGeographicMapExtractedPathsCacheFactory : org_allbinary_logic_util_cache_BaseBasicArrayListCache.BaseBasicArrayListCache
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BaseBasicArrayListCache = org_allbinary_logic_util_cache_BaseBasicArrayListCache.BaseBasicArrayListCache;
    alias BasicArrayListS = org_allbinary_util_BasicArrayListS.BasicArrayListS;
    alias BasicGeographicMapExtractedPathCacheFactory = org_allbinary_media_graphics_geography_pathfinding_BasicGeographicMapExtractedPathCacheFactory.BasicGeographicMapExtractedPathCacheFactory;
    private int maxConcurrentPaths;
    private int maxPaths;
    private static __gshared BasicGeographicMapExtractedPathsCacheFactory jcell_instance;
    private static ref BasicGeographicMapExtractedPathsCacheFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BasicGeographicMapExtractedPathsCacheFactory();
}
    

    static BasicGeographicMapExtractedPathsCacheFactory getInstance()
    {
        return BasicGeographicMapExtractedPathsCacheFactory.instance;
    }
    

    this()
    {
    }
    

    void init_(int maxConcurrentPaths, int maxPaths)
    {
        if (maxConcurrentPaths != this.maxConcurrentPaths) {
            for (int index = maxConcurrentPaths; index >= this.maxConcurrentPaths; index--) {
                this.list.add(new BasicArrayListS(maxPaths));
            }
            this.maxConcurrentPaths = maxConcurrentPaths;
        }
        this.maxPaths = maxPaths;
    }
    

    BasicArrayList getPaths()
    {
        if (this.list.size() > 0) {
            return jcast!(BasicArrayList)(this.list.removeAt(0));
        } else {
            return new BasicArrayListS(this.maxPaths);
        }
        return null;
    }
    

    void release(BasicArrayList list)
    {
        for (int index = list.size() - 1; index >= 0; index--) {
            BasicGeographicMapExtractedPathCacheFactory.getInstance().release(jcast!(BasicArrayList)(list.get(index)));
        }
        list.clear();
        this.list.add(list);
    }
}

