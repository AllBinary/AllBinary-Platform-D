/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
module org_allbinary_media_graphics_geography_pathfinding_PathCacheFactory;

import jall;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListUtil;

class PathCacheFactory : JObjectBase
{
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    private BasicArrayListUtil basicArrayListUtil;
    private ABHashtable hashtable;
    private static __gshared PathCacheFactory jcell_pathFactory;
    private static ref PathCacheFactory pathFactory() { jclinit(); return jcell_pathFactory; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_pathFactory = new PathCacheFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PathCacheFactory()
{
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
    this.hashtable = StdUtil.getInstance().createHashtable();
}
    

    this()
    {
        this.jfields_PathCacheFactory();
    }
    

    static PathCacheFactory getInstance()
    {
        return PathCacheFactory.pathFactory;
    }
    

    int getSize()
    {
        return this.hashtable.size();
    }
    

    void add(Integer pathId, BasicArrayList list)
    {
        this.hashtable.put(pathId, list);
    }
    

    void remove(Integer pathId)
    {
        this.hashtable.remove(pathId);
    }
    

    void removeAll()
    {
        this.hashtable.clear();
        if (this.hashtable.size() > 0) {
            throw jthrowable(new JException("Did not clear"));
        }
    }
    

    BasicArrayList getOrCreate(Integer pathIdInteger)
    {
        JObject listCanBeNull = this.hashtable.get(pathIdInteger);
        if (listCanBeNull is null) {
            listCanBeNull = this.basicArrayListUtil.getImmutableInstance();
        }
        return jcast!(BasicArrayList)(listCanBeNull);
    }
}

