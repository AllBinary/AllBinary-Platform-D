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
module org_allbinary_layer_Layer;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_displayable_CanvasStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonStrings;

class Layer : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias CanvasStrings = org_allbinary_graphics_displayable_CanvasStrings.CanvasStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;
    int x;
    int y;
    int z = 3;
    private int width;
    private int height;
    private bool visible = true;
    private static __gshared Integer jcell_ID;
    static ref Integer ID() { jclinit(); return jcell_ID; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_ID = SmallIntegerSingletonFactory.getInstance().getAt(0);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Layer()
{
    this.logUtil = LogUtil.getInstance();
}
    

    this(int width, int height)
    {
        this.jfields_Layer();
        this.setLayerWidth(width);
        this.setLayerHeight(height);
    }
    

    void setPosition(int x, int y, int z)
    {
        this.x = x;
        this.y = y;
        this.z = z;
    }
    

    void moveDXY(int dx, int dy)
    {
        this.x += dx;
        this.y += dy;
    }
    

    void moveDXYZ(int dx, int dy, int dz)
    {
        this.x += dx;
        this.y += dy;
        this.z += dz;
    }
    

    int getXP()
    {
        return this.x;
    }
    

    int getYP()
    {
        return this.y;
    }
    

    int getZP()
    {
        return this.z;
    }
    

    int getWidth()
    {
        return this.width;
    }
    

    int getHeight()
    {
        return this.height;
    }
    

    long getDepth()
    {
        return 0L;
    }
    

    void setVisible(bool visible)
    {
        this.visible = visible;
    }
    

    bool isVisible()
    {
        return this.visible;
    }
    

    void paint(Graphics graphics)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        CanvasStrings canvasStrings = CanvasStrings.getInstance();
        this.logUtil.putF(commonStrings.NOT_IMPLEMENTED, this, canvasStrings.PAINT);
    }
    

    void setLayerWidth(int width)
    {
        if (width < 0) {
            throw jthrowable(new JIllegalArgumentException());
        }
        this.width = width;
    }
    

    void setLayerHeight(int height)
    {
        if (height < 0) {
            throw jthrowable(new JIllegalArgumentException());
        }
        this.height = height;
    }
    

    void toStringAppend(StringMaker stringBuffer)
    {
    }
}

