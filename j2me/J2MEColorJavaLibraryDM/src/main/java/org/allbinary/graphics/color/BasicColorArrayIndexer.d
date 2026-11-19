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
module org_allbinary_graphics_color_BasicColorArrayIndexer;

import jall;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_graphics_color_BasicColor;

class BasicColorArrayIndexer : JObjectBase
{
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    private BasicColor[] basicColorArray;
    private CircularIndexUtil circularIndexUtil;
    

    this(BasicColor[] basicColorArray)
    {
        this.basicColorArray = basicColorArray;
        this.circularIndexUtil = CircularIndexUtil.createInstance(cast(int) this.basicColorArray.length);
    }
    

    void next()
    {
        this.circularIndexUtil.next();
    }
    

    BasicColor get()
    {
        return this.basicColorArray[this.circularIndexUtil.getIndex()];
    }
    

    BasicColor[] getBasicColorArray()
    {
        return this.basicColorArray;
    }
}

