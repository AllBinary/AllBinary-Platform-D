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
module org_allbinary_game_score_HighScoresCanvasLevelChangeInputProcessor;

import jall;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_input_event_GameKeyEventHandler;
static import org_allbinary_game_input_event_GameKeyEventUtil;
static import org_allbinary_game_score_displayable_HighScoresCanvas;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_score_HighScoresCanvasInputProcessor;

class HighScoresCanvasLevelChangeInputProcessor : org_allbinary_game_score_HighScoresCanvasInputProcessor.HighScoresCanvasInputProcessor, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GameKeyEventHandler = org_allbinary_game_input_event_GameKeyEventHandler.GameKeyEventHandler;
    alias GameKeyEventUtil = org_allbinary_game_input_event_GameKeyEventUtil.GameKeyEventUtil;
    alias HighScoresCanvas = org_allbinary_game_score_displayable_HighScoresCanvas.HighScoresCanvas;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias HighScoresCanvasInputProcessor = org_allbinary_game_score_HighScoresCanvasInputProcessor.HighScoresCanvasInputProcessor;
    private DisplayInfoSingleton displayInfoSingleton;
    private string INSTRUCTIONS = "(Right = Next Track, Left = Previous Track)";
    private MyFontProcessor myFontProcessor;
    private int anchor;
    private int fontHeight = 0;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HighScoresCanvasLevelChangeInputProcessor()
{
    this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
    this.myFontProcessor = new UpdateMyFontProcessor(this);
    this.anchor = Anchor.TOP_LEFT;
}
    static if (__traits(hasMember, org_allbinary_game_score_HighScoresCanvasInputProcessor.HighScoresCanvasInputProcessor, "open") && __traits(getOverloads, org_allbinary_game_score_HighScoresCanvasInputProcessor.HighScoresCanvasInputProcessor, "open").length > 0) alias open = org_allbinary_game_score_HighScoresCanvasInputProcessor.HighScoresCanvasInputProcessor.open;
    static if (__traits(hasMember, org_allbinary_game_score_HighScoresCanvasInputProcessor.HighScoresCanvasInputProcessor, "close") && __traits(getOverloads, org_allbinary_game_score_HighScoresCanvasInputProcessor.HighScoresCanvasInputProcessor, "close").length > 0) alias close = org_allbinary_game_score_HighScoresCanvasInputProcessor.HighScoresCanvasInputProcessor.close;
    static if (__traits(hasMember, org_allbinary_game_score_HighScoresCanvasInputProcessor.HighScoresCanvasInputProcessor, "update") && __traits(getOverloads, org_allbinary_game_score_HighScoresCanvasInputProcessor.HighScoresCanvasInputProcessor, "update").length > 0) alias update = org_allbinary_game_score_HighScoresCanvasInputProcessor.HighScoresCanvasInputProcessor.update;
    static if (__traits(hasMember, org_allbinary_game_score_HighScoresCanvasInputProcessor.HighScoresCanvasInputProcessor, "paint") && __traits(getOverloads, org_allbinary_game_score_HighScoresCanvasInputProcessor.HighScoresCanvasInputProcessor, "paint").length > 0) alias paint = org_allbinary_game_score_HighScoresCanvasInputProcessor.HighScoresCanvasInputProcessor.paint;
    

    this(HighScoresCanvas highScoresCanvas)
    {
        super(highScoresCanvas);
        this.jfields_HighScoresCanvasLevelChangeInputProcessor();
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.fontHeight = font.getHeight();
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    override void open()
    {
        GameKeyEventHandler.getInstance().addListener(this);
    }
    

    override void close()
    {
        GameKeyEventHandler.getInstance().removeListener(this);
    }
    

    override void update()
    {
        BasicArrayList list = this.getGameKeyEventList();
        int size = list.size();
        for (int index = 0; index < size; index++) {
            JObject anyType = list.objectArray[index];
            int key = GameKeyEventUtil.getKey(anyType);
            if (key == Canvas.RIGHT) {
                this.getHighScoresCanvas().getGameInfo().nextGameLevel();
            } else if (key == Canvas.LEFT) {
                this.getHighScoresCanvas().getGameInfo().previousGameLevel();
            }
            this.getHighScoresCanvas().executeUpdate();
        }
        list.clear();
    }
    

    override void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        int width = this.displayInfoSingleton.getLastWidth();
        int topScoresWidth = (graphics.getFont().stringWidth(this.INSTRUCTIONS) >> 1);
        graphics.drawString(this.INSTRUCTIONS, (width >> 1) - topScoresWidth, this.fontHeight * 2, this.anchor);
    }
}

