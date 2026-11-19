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
module org_allbinary_game_graphics_hud_BasicHud;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_J2MEUtil;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_BasicColorSetUtil;
static import org_allbinary_graphics_displayable_CanvasStrings;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_displayable_event_DisplayChangeEvent;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_graphics_hud_HudGraphicsPosition;
static import org_allbinary_game_graphics_hud_BasicHudFactory;

class BasicHud : JObjectBase, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias BasicColorSetUtil = org_allbinary_graphics_color_BasicColorSetUtil.BasicColorSetUtil;
    alias CanvasStrings = org_allbinary_graphics_displayable_CanvasStrings.CanvasStrings;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias DisplayChangeEvent = org_allbinary_graphics_displayable_event_DisplayChangeEvent.DisplayChangeEvent;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias HudGraphicsPosition = org_allbinary_game_graphics_hud_HudGraphicsPosition.HudGraphicsPosition;
    alias BasicHudFactory = org_allbinary_game_graphics_hud_BasicHudFactory.BasicHudFactory;
    LogUtil logUtil;
    CommonStrings commonStrings;
    CanvasStrings canvasStrings;
    BasicColorSetUtil basicSetColorUtil;
    private DisplayInfoSingleton displayInfo;
    MyFontProcessor updateMyFontProcessor;
    MyFontProcessor myFontProcessor;
    private int location;
    private int direction;
    private int bufferZone;
    private int bufferZoneY;
    private HudGraphicsPosition hudGraphicsPosition;
    private int x;
    private int y;
    private BasicColor basicColor;
    private int color;
    int updateMaxWidth;
    int updateMaxHeight;
    int offsetY;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicHud()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.canvasStrings = CanvasStrings.getInstance();
    this.basicSetColorUtil = BasicColorSetUtil.getInstance();
    this.displayInfo = DisplayInfoSingleton.getInstance();
    this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.hudGraphicsPosition = HudGraphicsPosition.NULL_HUD_GRAPHICS_POSITION;
    this.basicColor = BasicColorFactory.getInstance().BLACK;
}
    

    this(int location, int direction, int bufferZone, BasicColor basicColor)
    {
        this.jfields_BasicHud();
        this.setLocation(location);
        this.setDirection(direction);
        this.setBufferZone(bufferZone);
        this.onDisplayChangeEvent(DisplayInfoSingleton.getInstance().displayChangeEvent);
        this.setBasicColorP(basicColor);
        this.color = basicColor.intValue();
    }
    

    void updateMeasurement(Graphics graphics)
    {
        try {
            this.hudGraphicsPosition = this.getHudGraphicsPositionWH(this.displayInfo.getLastWidth(), this.displayInfo.getLastHeight(), this.updateMaxWidth, this.updateMaxHeight);
            this.x = this.hudGraphicsPosition.getPoint().getX();
            this.setY(this.hudGraphicsPosition.getPoint().getY());
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e);
        }
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    int getLocation()
    {
        return this.location;
    }
    

    int getDirection()
    {
        return this.direction;
    }
    

    HudGraphicsPosition getHudGraphicsPositionWH(int width, int height, int maxWidth, int maxHeight)
    {
        int x = 0;
        int y = 0;
        int anchor = 0;
        BasicHudFactory basicHudFactory = BasicHudFactory.getInstance();
        if (basicHudFactory.BOTTOMLEFT == this.getLocation()) {
            x = this.bufferZone + 2;
            y = height - maxHeight - this.bufferZone;
            anchor = Graphics.BOTTOM & Graphics.LEFT;
        } else if (basicHudFactory.BOTTOMRIGHT == this.getLocation()) {
            x = width - maxWidth;
            y = height - maxHeight - this.bufferZone;
            anchor = Graphics.BOTTOM & Graphics.RIGHT;
        } else if (basicHudFactory.TOPLEFT == this.getLocation()) {
            x = this.bufferZone + 2;
            y = this.bufferZoneY;
            anchor = Anchor.TOP_LEFT;
        } else if (basicHudFactory.TOPRIGHT == this.getLocation()) {
            x = width - maxWidth;
            y = this.bufferZoneY;
            anchor = Graphics.TOP & Graphics.RIGHT;
        } else if (basicHudFactory.TOPCENTER == this.getLocation()) {
            x = ((width - maxWidth) / 2);
            y = this.bufferZoneY;
            anchor = Graphics.TOP & Graphics.HCENTER;
        } else if (basicHudFactory.BOTTOMCENTER == this.getLocation()) {
            x = ((width - maxWidth) / 2);
            y = height - maxHeight - this.bufferZone;
            anchor = Graphics.BOTTOM & Graphics.HCENTER;
        } else if (basicHudFactory.ABSOLUTE == this.getLocation()) {
            x = maxHeight;
            y = maxWidth;
            anchor = 0;
        }
        return new HudGraphicsPosition(this.getPoint(x, y), anchor);
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
    {
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    GPoint getPoint(int x, int y)
    {
        return PointFactory.getInstance().createXY(x, y);
    }
    

    int getBufferZone()
    {
        return this.bufferZone;
    }
    

    void setBufferZone(int bufferZone)
    {
        this.bufferZone = bufferZone;
        if (J2MEUtil.isHTML()) {
            this.bufferZoneY = this.bufferZone;
        } else {
            this.bufferZoneY = this.bufferZone + 5;
        }
    }
    

    void setLocation(int location)
    {
        this.location = location;
    }
    

    void setDirection(int direction)
    {
        this.direction = direction;
    }
    

    HudGraphicsPosition getHudGraphicsPosition()
    {
        return this.hudGraphicsPosition;
    }
    

    int getColor()
    {
        return this.color;
    }
    

    int getX()
    {
        return this.x;
    }
    

    void setX(int x)
    {
        this.x = x;
    }
    

    void setBasicColorP(BasicColor basicColor)
    {
        this.basicColor = basicColor;
    }
    

    BasicColor getBasicColorP()
    {
        return this.basicColor;
    }
    

    void setY(int y)
    {
        this.y = y;
    }
    

    int getY()
    {
        return this.y;
    }
    

    void paintSSO(Graphics graphics, string string_, string string2, int offset)
    {
        this.myFontProcessor.process(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.getBasicColorP());
        graphics.drawString(string_, this.x, this.getY(), this.hudGraphicsPosition.getAnchor());
        graphics.drawString(string2, this.x + offset, this.getY(), this.hudGraphicsPosition.getAnchor());
    }
    

    void paintSSOO(Graphics graphics, string string_, string string2, int offset, int offset2)
    {
        this.myFontProcessor.process(graphics);
        graphics.setColor(this.getColor());
        graphics.drawString(string_, this.x + offset, this.getY(), this.hudGraphicsPosition.getAnchor());
        graphics.drawString(string2, this.x + offset2, this.getY(), this.hudGraphicsPosition.getAnchor());
    }
    

    void paintDXY(Graphics graphics, wchar[] charArray, int offset, int len, wchar[] charArray2, int offset2, int len2, int xOffset, int xOffset2)
    {
        this.myFontProcessor.process(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.getBasicColorP());
        int y = this.getY();
        graphics.drawChars(charArray, offset, len, this.x + xOffset, y, this.hudGraphicsPosition.getAnchor());
        graphics.drawChars(charArray2, offset2, len2, this.x + xOffset2, y, this.hudGraphicsPosition.getAnchor());
    }
    

    void paintDX(Graphics graphics, wchar[] charArray, int offset, int len, wchar[] charArray2, int offset2, int len2, int xOffset)
    {
        this.myFontProcessor.process(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.getBasicColorP());
        int y = this.getY();
        graphics.drawChars(charArray, offset, len, this.x, y, this.hudGraphicsPosition.getAnchor());
        graphics.drawChars(charArray2, offset2, len2, this.x + xOffset, y, this.hudGraphicsPosition.getAnchor());
    }
    

    void paintOffsetAndLength(Graphics graphics, wchar[] charArray, int offset, int len)
    {
        this.myFontProcessor.process(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.getBasicColorP());
        int y = this.getY();
        graphics.drawChars(charArray, offset, len, this.x, y, this.hudGraphicsPosition.getAnchor());
    }
    

    void paintString(Graphics graphics, string string_)
    {
        this.myFontProcessor.process(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.getBasicColorP());
        int y = this.getY() + this.offsetY;
        graphics.drawString(string_, this.x, y, this.hudGraphicsPosition.getAnchor());
    }
}

