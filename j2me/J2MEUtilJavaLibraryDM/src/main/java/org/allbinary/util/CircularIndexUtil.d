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
module org_allbinary_util_CircularIndexUtil;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonLabels;

class CircularIndexUtil : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    private int index = 0;
    private int lastIndex = 0;
    private int size = 0;
    private static __gshared CircularIndexUtil jcell_NULL_CIRCULAR_INDEX_UTIL;
    static ref CircularIndexUtil NULL_CIRCULAR_INDEX_UTIL() { jclinit(); return jcell_NULL_CIRCULAR_INDEX_UTIL; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_CIRCULAR_INDEX_UTIL = new CircularIndexUtil(0, 0);
}
    

    this(int index, int size)
    {
        this.setSize(size);
        this.setIndex(index);
    }
    

    int next()
    {
        if (this.index >= this.lastIndex) {
            this.index = 0;
        } else {
            this.index++;
        }
        return this.index;
    }
    

    int previous()
    {
        if (this.index < 1) {
            this.index = this.lastIndex;
        } else {
            this.index--;
        }
        return this.index;
    }
    

    void setIndex(int index)
    {
        if (index > this.lastIndex) {
            return;
        }
        this.index = index;
    }
    

    int getIndex()
    {
        return this.index;
    }
    

    static CircularIndexUtil createInstance(int max)
    {
        return new CircularIndexUtil(0, max);
    }
    

    static CircularIndexUtil createInstanceAt(int index, int max)
    {
        return new CircularIndexUtil(index, max);
    }
    

    void setSize(int size)
    {
        this.size = size;
        this.lastIndex = size - 1;
        this.index = 0;
    }
    

    int getSize()
    {
        return this.size;
    }
    

    override string toString()
    {
        return jstr(new StringMaker().append(CommonLabels.getInstance().INDEX_LABEL).appendint(this.index).append("lastIndex: ").appendint(this.lastIndex).append("size: ").appendint(this.size));
    }
}

