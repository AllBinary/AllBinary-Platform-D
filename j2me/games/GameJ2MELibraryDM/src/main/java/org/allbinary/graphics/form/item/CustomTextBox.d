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
module org_allbinary_graphics_form_item_CustomTextBox;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_J2MEUtil;
static import org_allbinary_game_displayable_canvas_GameCommandCanvas;
static import org_allbinary_game_input_Input;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_game_input_PlatformKeyFactory;
static import org_allbinary_game_input_event_RawKeyEventListener;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_form_item_validation_TextItemVisitor;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_graphics_form_item_ABTextFieldItem;

class CustomTextBox : org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, org_allbinary_game_input_event_RawKeyEventListener.RawKeyEventListener
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias GameCommandCanvas = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas;
    alias Input = org_allbinary_game_input_Input.Input;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias PlatformKeyFactory = org_allbinary_game_input_PlatformKeyFactory.PlatformKeyFactory;
    alias RawKeyEventListener = org_allbinary_game_input_event_RawKeyEventListener.RawKeyEventListener;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias TextItemVisitor = org_allbinary_graphics_form_item_validation_TextItemVisitor.TextItemVisitor;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias ABTextFieldItem = org_allbinary_graphics_form_item_ABTextFieldItem.ABTextFieldItem;
    private ABTextFieldItem textFieldItem;
    private InputFactory inputFactory;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CustomTextBox()
{
    this.inputFactory = InputFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "keyPressed") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "keyPressed").length > 0) alias keyPressed = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.keyPressed;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "keyReleased") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "keyReleased").length > 0) alias keyReleased = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.keyReleased;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "keyRepeated") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "keyRepeated").length > 0) alias keyRepeated = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.keyRepeated;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "keyPressedByDevice") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "keyPressedByDevice").length > 0) alias keyPressedByDevice = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.keyPressedByDevice;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "keyReleasedByDevice") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "keyReleasedByDevice").length > 0) alias keyReleasedByDevice = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.keyReleasedByDevice;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "paint") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "paint").length > 0) alias paint = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.paint;
    

    this(CommandListener cmdListener, string label, string text, int maxSize, int constraints, Font font, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        super(cmdListener, label, backgroundBasicColor, foregroundBasicColor);
        this.jfields_CustomTextBox();
        StringUtil stringUtil = StringUtil.getInstance();
        ABTextFieldItem textFieldItem = new ABTextFieldItem(this, new TextItemVisitor(), stringUtil.EMPTY_STRING, stringUtil.EMPTY_STRING, maxSize, 0, stringUtil.EMPTY_STRING, font, backgroundBasicColor, foregroundBasicColor);
        textFieldItem.setString(text);
        this.textFieldItem = textFieldItem;
        this.setTitle(label);
    }
    

    void submit()
    {
    }
    

    void onEventRaw(int keyCode, int deviceId, bool repeated)
    {
        this.logUtil.putF(jstr(new StringMaker().append(this.commonStrings.START).appendint(keyCode)), this, "onEvent");
        this.keyPressedByDevice(keyCode, deviceId);
    }
    

    override void keyPressed(int keyCode)
    {
        this.keyPressedByDevice(keyCode, 0);
    }
    

    override void keyReleased(int keyCode)
    {
        this.keyReleasedByDevice(keyCode, 0);
    }
    

    override void keyRepeated(int keyCode)
    {
        this.keyRepeatedByDevice(keyCode, 0);
    }
    

    override void keyPressedByDevice(int keyCode, int deviceId)
    {
        try {
            this.logUtil.putF(jstr(new StringMaker().append(CommonSeps.getInstance().SPACE).appendint(keyCode)), this, this.gameInputStrings.KEY_PRESSED);
            PlatformKeyFactory platformKeyFactory = PlatformKeyFactory.getInstance();
            Input input = this.inputFactory.getInstanceById(keyCode);
            if (platformKeyFactory.isSubmission(input)) {
                this.submit();
            } else {
                this.textFieldItem.keyPressed(keyCode);
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.KEY_PRESSED, e);
        }
    }
    

    override void keyReleasedByDevice(int keyCode, int deviceId)
    {
    }
    

    override void paint(Graphics graphics)
    {
        graphics.setColor(this.backgroundColor);
        graphics.fillRect(0, 0, this.displayInfo.getLastWidth(), this.displayInfo.getLastHeight());
        graphics.setColor(this.foregroundColor);
        if (!J2MEUtil.isJ2ME()) {
            graphics.drawString(this.getTitle(), 8, 1, 0);
        }
        this.paintXY(graphics, 8, graphics.getFont().getHeight() + 2);
        super.paint(graphics);
    }
    

    void paintXY(Graphics graphics, int x, int y)
    {
        this.textFieldItem.paintXY(graphics, x, y);
    }
    

    ABTextFieldItem getTextFieldItem()
    {
        return this.textFieldItem;
    }
}

