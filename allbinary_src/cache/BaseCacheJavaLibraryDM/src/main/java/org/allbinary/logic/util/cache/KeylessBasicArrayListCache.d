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
module org_allbinary_logic_util_cache_KeylessBasicArrayListCache;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_logic_util_cache_IndexedBasicArrayListCache;

class KeylessBasicArrayListCache : org_allbinary_logic_util_cache_IndexedBasicArrayListCache.IndexedBasicArrayListCache
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias IndexedBasicArrayListCache = org_allbinary_logic_util_cache_IndexedBasicArrayListCache.IndexedBasicArrayListCache;
    LogUtil logUtil;
    BasicArrayListUtil basicArrayListUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_KeylessBasicArrayListCache()
{
    this.logUtil = LogUtil.getInstance();
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_logic_util_cache_IndexedBasicArrayListCache.IndexedBasicArrayListCache, "clear") && __traits(getOverloads, org_allbinary_logic_util_cache_IndexedBasicArrayListCache.IndexedBasicArrayListCache, "clear").length > 0) alias clear = org_allbinary_logic_util_cache_IndexedBasicArrayListCache.IndexedBasicArrayListCache.clear;
    static if (__traits(hasMember, org_allbinary_logic_util_cache_IndexedBasicArrayListCache.IndexedBasicArrayListCache, "log") && __traits(getOverloads, org_allbinary_logic_util_cache_IndexedBasicArrayListCache.IndexedBasicArrayListCache, "log").length > 0) alias log = org_allbinary_logic_util_cache_IndexedBasicArrayListCache.IndexedBasicArrayListCache.log;
    

    this()
    {
        this.jfields_KeylessBasicArrayListCache();
    }
    

    BasicArrayList get()
    {
        try {
            if (this.index >= this.list.size()) {
                this.addDefault();
            }
            BasicArrayList list = jcast!(BasicArrayList)(this.getAt(this.index++));
            return list;
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET, e);
            return this.basicArrayListUtil.getImmutableInstance();
        }
        return null;
    }
    

    override void clear()
    {
        super.clear();
        BasicArrayList basicArrayList;
        for (int index = this.list.size() - 1; index >= 0; index--) {
            basicArrayList = (jcast!(BasicArrayList)(this.list.objectArray[index]));
            basicArrayList.clear();
        }
    }
    

    override string log()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("S: ");
        stringBuffer.appendint(this.list.size());
        string S_LABEL = " s: ";
        BasicArrayList basicArrayList;
        for (int index = this.list.size() - 1; index >= 0; index--) {
            stringBuffer.append(S_LABEL);
            basicArrayList = (jcast!(BasicArrayList)(this.list.objectArray[index]));
            stringBuffer.appendint(basicArrayList.size());
        }
        return jstr(stringBuffer);
    }
}

