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
module org_allbinary_game_displayable_canvas_DemoCanvasBasicStartInputProcessor;

import jall;
static import javax_microedition_lcdui_NullCanvas;
static import org_allbinary_canvas_RunnableCanvas;
static import org_allbinary_game_commands_GameCommandsFactory;
static import org_allbinary_game_input_GameInputStrings;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_displayable_canvas_BasicMenuInputProcessor;

class DemoCanvasBasicStartInputProcessor : org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor
{
    alias NullCanvas = javax_microedition_lcdui_NullCanvas.NullCanvas;
    alias RunnableCanvas = org_allbinary_canvas_RunnableCanvas.RunnableCanvas;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    alias GameInputStrings = org_allbinary_game_input_GameInputStrings.GameInputStrings;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicMenuInputProcessor = org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor, "processInputList") && __traits(getOverloads, org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor, "processInputList").length > 0) alias processInputList = org_allbinary_game_displayable_canvas_BasicMenuInputProcessor.BasicMenuInputProcessor.processInputList;
    

    this(BasicArrayList gameKeyEventList, RunnableCanvas gameCanvas)
    {
        super(gameKeyEventList, -1, gameCanvas);
    }
    

    override int processInputList()
    {
        BasicArrayList list = this.getGameKeyEventList();
        int size = list.size();
        GameKeyEvent gameKeyEvent;
        for (int index = 0; index < size; index++) {
            gameKeyEvent = jcast!(GameKeyEvent)(list.objectArray[index]);
            this.logUtil.putF(jstr(new StringMaker().append("Start GameKey: ").append(StringUtil.getInstance().toString(gameKeyEvent))), this, GameInputStrings.getInstance().PROCESS_INPUT);
        }
        this.getCanvas().getCustomCommandListener().commandAction(GameCommandsFactory.getInstance().START_COMMAND, NullCanvas.NULL_CANVAS);
        return size;
    }
}

