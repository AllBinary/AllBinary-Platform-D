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
module org_allbinary_game_displayable_canvas_GameInputMappingInstructionsCanvas;

import jall;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_paint_ColorFillBasePaintable;
static import org_allbinary_game_paint_ColorFillPaintableFactory;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_graphics_draw_DrawStringUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_game_displayable_canvas_GameCommandCanvas;

class GameInputMappingInstructionsCanvas : org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias ColorFillBasePaintable = org_allbinary_game_paint_ColorFillBasePaintable.ColorFillBasePaintable;
    alias ColorFillPaintableFactory = org_allbinary_game_paint_ColorFillPaintableFactory.ColorFillPaintableFactory;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias DrawStringUtil = org_allbinary_graphics_draw_DrawStringUtil.DrawStringUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias GameCommandCanvas = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas;
    private DrawStringUtil drawStringUtil;
    string TITLE = "Input Instructions";
    private string[] instructions;
    private ColorFillBasePaintable colorFillPaintable;
    private int anchor;
    private static __gshared Command jcell_DISPLAY;
    static ref Command DISPLAY() { jclinit(); return jcell_DISPLAY; }
    private static __gshared Command jcell_CLOSE;
    static ref Command CLOSE() { jclinit(); return jcell_CLOSE; }
    enum string NAME = "GameInputMappingInstructionsCanvas";
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_DISPLAY = new Command("Help", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
    jcell_CLOSE = new Command("Close", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameInputMappingInstructionsCanvas()
{
    this.drawStringUtil = DrawStringUtil.getInstance();
    this.instructions = jtyped(cast(string[])["Add Input Mapping:", "1. Select the desired action by generating a currently defined input for a given action.", "(Example: Press the '1' key to select the Fire action)", "2. Make the newly desired input for the selected action.", "(Example: Press 'f' to add it to the selected action)", "Note: If the input is already mapped to another action then it will not be added. You", "will need to deleted from the other action before adding it to another.", "Warning: Not all keys map for a given platform and show as Unknown.", StringUtil.getInstance().EMPTY_STRING, "Remove Input Mapping:", "1. Select the desired action by generating a currently defined input for a given action.", "(Example: Press the key '1' to select the Fire action)", "2. Select a mapped input for the selected action.", "(Example: Press the key '1' to select the '1' key input for the selected Fire action)", "3. Press the Delete Key."]);
    this.anchor = Anchor.TOP_LEFT;
}
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "initCommands") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "initCommands").length > 0) alias initCommands = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.initCommands;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "paint") && __traits(getOverloads, org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas, "paint").length > 0) alias paint = org_allbinary_game_displayable_canvas_GameCommandCanvas.GameCommandCanvas.paint;
    

    this(CommandListener commandListener, AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        super(commandListener, GameInputMappingInstructionsCanvas.NAME, allBinaryGameLayerManager.getBackgroundBasicColor(), allBinaryGameLayerManager.getForegroundBasicColor());
        this.jfields_GameInputMappingInstructionsCanvas();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.colorFillPaintable = ColorFillPaintableFactory.getInstance_jstatic().getInstance(allBinaryGameLayerManager.getBackgroundBasicColor(), false);
    }
    

    override void initCommands(CommandListener cmdListener)
    {
        this.removeAllCommands();
        this.addCommand(GameInputMappingInstructionsCanvas.CLOSE);
        this.setCommandListener(cmdListener);
    }
    

    override void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        this.colorFillPaintable.paint(graphics);
        int halfWidth = this.displayInfo.getLastHalfWidth();
        int beginWidth = (graphics.getFont().stringWidth(this.TITLE) >> 1);
        graphics.setColor(this.foregroundColor);
        graphics.drawString(this.TITLE, halfWidth - beginWidth, this.fontHeight, this.anchor);
        this.drawStringUtil.drawCenterStrings(graphics, this.instructions, this.displayInfo.getLastWidth(), this.fontHeight, halfWidth, 3 * this.fontHeight);
        super.paint(graphics);
    }
}

