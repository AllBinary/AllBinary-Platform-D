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
module org_allbinary_game_displayable_canvas_OverlayPaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_paint_InitUpdatePaintable;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;

class OverlayPaintable : org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias InitUpdatePaintable = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OverlayPaintable()
{
    this.logUtil = LogUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "update") && __traits(getOverloads, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "update").length > 0) alias update = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable.update;
    static if (__traits(hasMember, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable.paint;
    

    this()
    {
        this.jfields_OverlayPaintable();
    }
    

    override void update()
    {
        try {
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.UPDATE, e);
        }
    }
    

    override void paint(Graphics graphics)
    {
    }
}

