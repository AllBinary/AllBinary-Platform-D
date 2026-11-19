/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_logic_StdUtil;

import jall;
static import org_allbinary_util_ABHashMap;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_ABStack;
static import org_allbinary_util_ABVector;

//ActualPlatform
class StdUtil : JObjectBase
{
    alias ABHashMap = org_allbinary_util_ABHashMap.ABHashMap;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias ABStack = org_allbinary_util_ABStack.ABStack;
    alias ABVector = org_allbinary_util_ABVector.ABVector;
    ABVector EMPTY_VECTOR;
    ABHashtable NULL_TABLE;
    ABHashMap NULL_MAP;
    private static __gshared StdUtil jcell_instance;
    private static ref StdUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new StdUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_StdUtil()
{
    this.EMPTY_VECTOR = this.createVector();
    this.NULL_TABLE = this.createHashtable();
    this.NULL_MAP = this.createHashMap();
}

this()
{
    this.jfields_StdUtil();
}
    

    static StdUtil getInstance()
    {
        return StdUtil.instance;
    }
    

    final ABStack createStack()
    {
        return new ABStack();
    }
    

    final ABVector createVector()
    {
        return new ABVector();
    }
    

    final ABHashtable createHashtable()
    {
        return new ABHashtable();
    }
    

    final ABHashMap createHashMap()
    {
        return new ABHashMap();
    }
}

