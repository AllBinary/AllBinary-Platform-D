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
module org_allbinary_game_score_HighScoresCanvasInputProcessor;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_input_PlayerGameInput;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_score_displayable_HighScoresCanvas;
static import org_allbinary_util_BasicArrayListD;

class HighScoresCanvasInputProcessor : org_allbinary_game_input_PlayerGameInput.PlayerGameInput
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias PlayerGameInput = org_allbinary_game_input_PlayerGameInput.PlayerGameInput;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias HighScoresCanvas = org_allbinary_game_score_displayable_HighScoresCanvas.HighScoresCanvas;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    private HighScoresCanvas highScoresCanvas;
    static if (__traits(hasMember, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "onPressGameKeyEvent") && __traits(getOverloads, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "onPressGameKeyEvent").length > 0) alias onPressGameKeyEvent = org_allbinary_game_input_PlayerGameInput.PlayerGameInput.onPressGameKeyEvent;
    static if (__traits(hasMember, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "onDownGameKeyEvent") && __traits(getOverloads, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "onDownGameKeyEvent").length > 0) alias onDownGameKeyEvent = org_allbinary_game_input_PlayerGameInput.PlayerGameInput.onDownGameKeyEvent;
    static if (__traits(hasMember, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "onUpGameKeyEvent") && __traits(getOverloads, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "onUpGameKeyEvent").length > 0) alias onUpGameKeyEvent = org_allbinary_game_input_PlayerGameInput.PlayerGameInput.onUpGameKeyEvent;
    

    this(HighScoresCanvas highScoresCanvas)
    {
        super(new BasicArrayListD(), new BasicArrayListD(), -1);
        this.highScoresCanvas = highScoresCanvas;
    }
    

    void open()
    {
    }
    

    void close()
    {
    }
    

    override void onPressGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
        super.onPressGameKeyEvent(gameKeyEvent);
        this.update();
    }
    

    override void onDownGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
        super.onDownGameKeyEvent(gameKeyEvent);
        this.update();
    }
    

    override void onUpGameKeyEvent(GameKeyEvent gameKeyEvent)
    {
        super.onUpGameKeyEvent(gameKeyEvent);
        this.update();
    }
    

    void paint(Graphics graphics)
    {
    }
    

    HighScoresCanvas getHighScoresCanvas()
    {
        return this.highScoresCanvas;
    }
}

