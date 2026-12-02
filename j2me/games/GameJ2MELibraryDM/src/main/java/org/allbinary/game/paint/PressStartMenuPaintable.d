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
module org_allbinary_game_paint_PressStartMenuPaintable;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_AppletUtil;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_input_motion_button_TouchScreenFactory;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_time_TimeDelayHelper;

class PressStartMenuPaintable : org_allbinary_graphics_paint_Paintable.Paintable, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias AppletUtil = org_allbinary_AppletUtil.AppletUtil;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias TouchScreenFactory = org_allbinary_input_motion_button_TouchScreenFactory.TouchScreenFactory;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    private DisplayInfoSingleton displayInfo;
    private string PRESS_START = "Press Screen To Start";
    private string KEY_START = "Press or Click F2 To Begin";
    private string MENU_START = "Press Start From The Menu To Begin";
    private MyFontProcessor myFontProcessor;
    private string startString;
    private TimeDelayHelper timeDelayHelper;
    private bool flash;
    private int anchor;
    private int beginWidth;
    private int line;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PressStartMenuPaintable()
{
    this.displayInfo = DisplayInfoSingleton.getInstance();
    this.myFontProcessor = new UpdateMyFontProcessor(this);
    this.startString = StringUtil.getInstance().EMPTY_STRING;
    this.timeDelayHelper = new TimeDelayHelper(1100);
    this.anchor = Anchor.TOP_LEFT;
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    

    this()
    {
        this.jfields_PressStartMenuPaintable();
        if (TouchScreenFactory.getInstance().isTouch()) {
            this.startString = this.PRESS_START;
        } else if (AppletUtil.isAppletLoader(this)) {
            this.startString = this.KEY_START;
        } else {
            this.startString = this.MENU_START;
        }
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.beginWidth = (graphics.getFont().stringWidth(this.startString) >> 1);
        this.line = (4 * MyFontProcessor.defaultCharWidth(font)) + (font.getHeight() >> 1);
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    override void paint(Graphics graphics)
    {
        if (this.timeDelayHelper.isTimeTNT()) {
            if (this.isFlash()) {
                this.setFlash(false);
            } else {
                this.setFlash(true);
            }
        }
        if (this.isFlash()) {
            this.myFontProcessor.process(graphics);
            graphics.drawString(this.startString, displayInfo.getLastHalfWidth() - beginWidth, displayInfo.getLastHeight() - line, this.anchor);
        }
    }
    

    private void setFlash(bool flash)
    {
        this.flash = flash;
    }
    

    private bool isFlash()
    {
        return this.flash;
    }
}

