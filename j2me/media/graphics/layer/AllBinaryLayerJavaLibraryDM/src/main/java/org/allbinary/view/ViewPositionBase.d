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
module org_allbinary_view_ViewPositionBase;

import jall;
static import org_allbinary_graphics_GPoint;

class ViewPositionBase : org_allbinary_graphics_GPoint.GPoint
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    private static __gshared ViewPositionBase jcell_NULL_VIEW_POSITION;
    static ref ViewPositionBase NULL_VIEW_POSITION() { jclinit(); return jcell_NULL_VIEW_POSITION; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_VIEW_POSITION = new ViewPositionBase(0, 0, 0);
}
    

    this(int x, int y, int z)
    {
        super(x, y, z);
    }
    

    int getX2()
    {
        return this.getX();
    }
    

    int getY2()
    {
        return this.getY();
    }
    

    int getZ2()
    {
        return this.getZ();
    }
    

    void setAllbinaryLayer(JObject allbinaryLayer)
    {
    }
}

