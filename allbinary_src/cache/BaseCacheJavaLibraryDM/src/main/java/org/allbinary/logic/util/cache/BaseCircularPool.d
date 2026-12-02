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
module org_allbinary_logic_util_cache_BaseCircularPool;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_logic_util_cache_AllBinaryObjectFactoryInterface;

class BaseCircularPool : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias AllBinaryObjectFactoryInterface = org_allbinary_logic_util_cache_AllBinaryObjectFactoryInterface.AllBinaryObjectFactoryInterface;
    CircularIndexUtil circularIndexUtil;
    JObject[] OBJECT_ARRAY;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BaseCircularPool()
{
    this.circularIndexUtil = CircularIndexUtil.NULL_CIRCULAR_INDEX_UTIL;
    this.OBJECT_ARRAY = NullUtil.getInstance().NULL_OBJECT_ARRAY;
}

this()
{
    this.jfields_BaseCircularPool();
}
    

    JObject getNextInstance()
    {
        JObject anyType = this.OBJECT_ARRAY[this.circularIndexUtil.getIndex()];
        this.circularIndexUtil.next();
        return jboxAny(anyType);
    }
    

    void init_(AllBinaryObjectFactoryInterface allBinaryObjectFactoryInterface)
    {
        this.circularIndexUtil.setIndex(0);
        int size = this.circularIndexUtil.getSize();
        for (int index = 0; index < size; index++) {
            this.OBJECT_ARRAY[index] = allBinaryObjectFactoryInterface.getInstance();
        }
    }
    

    JObject getInstance(int index)
    {
        return jboxAny(this.OBJECT_ARRAY[index]);
    }
}

