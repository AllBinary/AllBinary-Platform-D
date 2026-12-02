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
module org_allbinary_game_displayable_canvas_CheatGameInputProcessor;

import jall;
static import org_allbinary_game_input_GameKeyFactory;
static import org_allbinary_game_input_PlayerGameInput;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_game_input_event_GameKeyEventUtil;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_special_SpecialGameInputFactory;
static import org_allbinary_game_layer_special_SpecialGameInputInterface;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;

class CheatGameInputProcessor : org_allbinary_game_input_PlayerGameInput.PlayerGameInput
{
    alias GameKeyFactory = org_allbinary_game_input_GameKeyFactory.GameKeyFactory;
    alias PlayerGameInput = org_allbinary_game_input_PlayerGameInput.PlayerGameInput;
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias GameKeyEventUtil = org_allbinary_game_input_event_GameKeyEventUtil.GameKeyEventUtil;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias SpecialGameInputFactory = org_allbinary_game_layer_special_SpecialGameInputFactory.SpecialGameInputFactory;
    alias SpecialGameInputInterface = org_allbinary_game_layer_special_SpecialGameInputInterface.SpecialGameInputInterface;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    private string PROCESS_GAME = "processGame";
    private AllBinaryGameCanvas gameCanvas;
    private GameKeyFactory gameKeyFactory;
    private static __gshared SpecialGameInputInterface jcell_inputProcessor;
    static ref SpecialGameInputInterface inputProcessor() { jclinit(); return jcell_inputProcessor; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_inputProcessor = SpecialGameInputFactory.NO_SPECIAL_GAME_INPUT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CheatGameInputProcessor()
{
    this.gameKeyFactory = GameKeyFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "update") && __traits(getOverloads, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "update").length > 0) alias update = org_allbinary_game_input_PlayerGameInput.PlayerGameInput.update;
    

    this(AllBinaryGameCanvas gameCanvas)
    {
        super(new BasicArrayListD(), new BasicArrayListD(), -1);
        this.jfields_CheatGameInputProcessor();
        this.gameCanvas = gameCanvas;
    }
    

    override void update()
    {
        try {
            AllBinaryGameLayerManager gameLayerManager = this.gameCanvas.getLayerManager();
            BasicArrayList list = this.getGameKeyEventList();
            int size = list.size();
            for (int index = 0; index < size; index++) {
                JObject anyType = list.objectArray[index];
                int key = GameKeyEventUtil.getKey(anyType);
                if (key == this.gameKeyFactory.LEVEL_DOWN.getId()) {
                    CheatGameInputProcessor.inputProcessor.strafeLeft();
                    break;
                } else if (key == this.gameKeyFactory.LEVEL_UP.getId()) {
                    CheatGameInputProcessor.inputProcessor.strafeRight();
                    break;
                }
                if (key == this.gameKeyFactory.LEFT.getId()) {
                    CheatGameInputProcessor.inputProcessor.left();
                    break;
                } else if (key == this.gameKeyFactory.RIGHT.getId()) {
                    CheatGameInputProcessor.inputProcessor.right();
                    break;
                } else if (key == this.gameKeyFactory.UP.getId()) {
                    CheatGameInputProcessor.inputProcessor.up();
                    break;
                } else if (key == this.gameKeyFactory.DOWN.getId()) {
                    CheatGameInputProcessor.inputProcessor.down();
                    break;
                } else if (key == this.gameKeyFactory.KEY_NUM1.getId()) {
                    CheatGameInputProcessor.inputProcessor.special1(gameLayerManager, GameKeyEvent.NONE);
                    break;
                } else if (key == this.gameKeyFactory.KEY_NUM3.getId()) {
                    CheatGameInputProcessor.inputProcessor.special2(gameLayerManager, GameKeyEvent.NONE);
                    break;
                }
            }
            list.clear();
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
        }
    }
}

