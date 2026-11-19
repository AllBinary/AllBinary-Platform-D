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
module org_allbinary_graphics_color_BasicColorCacheFactory;

import jall;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;

class BasicColorCacheFactory : JObjectBase
{
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    private ABHashtable hashtable;
    private static __gshared BasicColorCacheFactory jcell_instance;
    private static ref BasicColorCacheFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BasicColorCacheFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicColorCacheFactory()
{
    this.hashtable = StdUtil.getInstance().createHashtable();
}
    

    static BasicColorCacheFactory getInstance()
    {
        return BasicColorCacheFactory.instance;
    }
    

    this()
    {
        this.jfields_BasicColorCacheFactory();
    }
    

    void add(BasicColor basicDefaultColor)
    {
        this.hashtable.put(new Integer(basicDefaultColor.intValue()), basicDefaultColor);
    }
    

    BasicColor getAndOrCreate(Integer integer)
    {
        BasicColor basicColor = jcast!(BasicColor)(this.hashtable.get(integer));
        if (basicColor is null) {
            basicColor = BasicColorFactory.getInstance().createInstance(integer.intValue());
            this.hashtable.put(integer, basicColor);
        }
        return basicColor;
    }
}

