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
module org_allbinary_logic_util_cache_CachePolicy;

import jall;

class CachePolicy : JObjectBase
{
    private string name;
    private long maxTime;
    private long maxSize;
    

    this(string name, long maxTime, long maxSize)
    {
        this.name = name;
        this.setMaxTime(maxTime);
        this.setMaxSize(maxSize);
    }
    

    long getMaxTime()
    {
        return this.maxTime;
    }
    

    void setMaxTime(long maxTime)
    {
        this.maxTime = maxTime;
    }
    

    long getMaxSize()
    {
        return this.maxSize;
    }
    

    void setMaxSize(long maxSize)
    {
        this.maxSize = maxSize;
    }
    

    string getName()
    {
        return this.name;
    }
}

