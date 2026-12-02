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
module org_allbinary_media_AllBinaryVisualDebugVibration;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_media_AllBinaryVibrationME;

class AllBinaryVisualDebugVibration : org_allbinary_media_AllBinaryVibrationME.AllBinaryVibrationME, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias AllBinaryVibrationME = org_allbinary_media_AllBinaryVibrationME.AllBinaryVibrationME;
    private DisplayInfoSingleton displayInfoSingleton;
    private TimeDelayHelper timeDelayHelper;
    private string VIBRATING = "Vibrating";
    private MyFontProcessor myFontProcessor;
    private int anchor;
    private int width;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AllBinaryVisualDebugVibration()
{
    this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
    this.timeDelayHelper = new TimeDelayHelper(Integer.MAX_VALUE);
    this.myFontProcessor = new UpdateMyFontProcessor(this);
    this.anchor = Anchor.TOP_LEFT;
}

this()
{
    this.jfields_AllBinaryVisualDebugVibration();
}
    static if (__traits(hasMember, org_allbinary_media_AllBinaryVibrationME.AllBinaryVibrationME, "vibrate") && __traits(getOverloads, org_allbinary_media_AllBinaryVibrationME.AllBinaryVibrationME, "vibrate").length > 0) alias vibrate = org_allbinary_media_AllBinaryVibrationME.AllBinaryVibrationME.vibrate;
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.width = font.stringWidth(this.VIBRATING);
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    override void vibrate(int duration, int type, int volume)
    {
        this.timeDelayHelper.delay = duration;
    }
    

    void paint(Graphics graphics)
    {
        if (this.timeDelayHelper.isTimeTNT()) {
            this.timeDelayHelper.delay = Integer.MAX_VALUE;
            this.myFontProcessor.process(graphics);
            graphics.drawString(this.VIBRATING, this.displayInfoSingleton.getLastHalfWidth() - (width >> 1), 0, this.anchor);
        }
    }
}

