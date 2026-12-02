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
module org_allbinary_game_input_PreGameSelectionGameInputProcessor;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_logic_system_security_licensing_LockedFeatureNotificationUtil;
static import org_allbinary_logic_system_security_licensing_LockedUtil;
static import org_allbinary_canvas_Processor;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;
static import org_allbinary_game_displayable_canvas_PreGameSelectorPaintable;
static import org_allbinary_game_input_event_GameKeyEventHandler;
static import org_allbinary_game_input_event_GameKeyEventUtil;
static import org_allbinary_game_state_GameState;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_media_audio_SecondaryPlayerQueueFactory;
static import org_allbinary_media_audio_SelectSound;
static import org_allbinary_thread_ABRunnable;
static import org_allbinary_thread_ThreadObjectUtil;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_game_input_GameInputProcessorInterface;
static import org_allbinary_game_input_PlayerGameInputCompositeInterface;
static import org_allbinary_game_input_PlayerGameInput;
static import org_allbinary_game_input_GameInputProcessorComposite;

class PreGameSelectionGameInputProcessor : org_allbinary_canvas_Processor.Processor, org_allbinary_game_input_GameInputProcessorInterface.GameInputProcessorInterface, org_allbinary_game_input_PlayerGameInputCompositeInterface.PlayerGameInputCompositeInterface
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias LockedFeatureNotificationUtil = org_allbinary_logic_system_security_licensing_LockedFeatureNotificationUtil.LockedFeatureNotificationUtil;
    alias LockedUtil = org_allbinary_logic_system_security_licensing_LockedUtil.LockedUtil;
    alias Processor = org_allbinary_canvas_Processor.Processor;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    alias PreGameSelectorPaintable = org_allbinary_game_displayable_canvas_PreGameSelectorPaintable.PreGameSelectorPaintable;
    alias GameKeyEventHandler = org_allbinary_game_input_event_GameKeyEventHandler.GameKeyEventHandler;
    alias GameKeyEventUtil = org_allbinary_game_input_event_GameKeyEventUtil.GameKeyEventUtil;
    alias GameState = org_allbinary_game_state_GameState.GameState;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias SecondaryPlayerQueueFactory = org_allbinary_media_audio_SecondaryPlayerQueueFactory.SecondaryPlayerQueueFactory;
    alias SelectSound = org_allbinary_media_audio_SelectSound.SelectSound;
    alias ABRunnable = org_allbinary_thread_ABRunnable.ABRunnable;
    alias ThreadObjectUtil = org_allbinary_thread_ThreadObjectUtil.ThreadObjectUtil;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias GameInputProcessorInterface = org_allbinary_game_input_GameInputProcessorInterface.GameInputProcessorInterface;
    alias PlayerGameInputCompositeInterface = org_allbinary_game_input_PlayerGameInputCompositeInterface.PlayerGameInputCompositeInterface;
    alias PlayerGameInput = org_allbinary_game_input_PlayerGameInput.PlayerGameInput;
    alias GameInputProcessorComposite = org_allbinary_game_input_GameInputProcessorComposite.GameInputProcessorComposite;
    LogUtil logUtil;
    private AllBinaryGameCanvas gameCanvas;
    private PreGameSelectorPaintable preGameSelectorPaintable;
    private TimeDelayHelper inputTimeHelper;
    private GameState nextGameState;
    private PlayerGameInput playerGameInput;
    private int lockedIndex;
    private ABRunnable abRunnable;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PreGameSelectionGameInputProcessor()
{
    this.logUtil = LogUtil.getInstance();
    this.inputTimeHelper = new TimeDelayHelper(650);
    this.abRunnable = new PreGameSelectionGameInputProcessor.PreGameSelectionRunnable(this);
}
    static if (__traits(hasMember, org_allbinary_canvas_Processor.Processor, "process") && __traits(getOverloads, org_allbinary_canvas_Processor.Processor, "process").length > 0) alias process = org_allbinary_canvas_Processor.Processor.process;
    

    this(AllBinaryGameCanvas gameCanvas, PreGameSelectorPaintable preGameSelectorPaintable, GameState nextGameState, int lockedIndex)
    {
        this.jfields_PreGameSelectionGameInputProcessor();
        this.gameCanvas = gameCanvas;
        this.preGameSelectorPaintable = preGameSelectorPaintable;
        this.nextGameState = nextGameState;
        this.playerGameInput = new GameInputProcessorComposite("Pre Game Selection", this);
        this.lockedIndex = lockedIndex;
    }
    

    override void process()
    {
        this.getPlayerGameInput().update();
    }
    

    void onInput(BasicArrayList list)
    {
        int size = list.size();
        for (int index = 0; index < size; index++) {
            JObject anyType = list.get(index);
            int key = GameKeyEventUtil.getKey(anyType);
            if (key == Canvas.LEFT || key == Canvas.RIGHT || key == Canvas.UP || key == Canvas.DOWN) {
                if (this.inputTimeHelper.isTimeTNT()) {
                    SecondaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance());
                    this.getPreGameSelectorPaintable().getPreGameSelectionForm().processInputKey(key);
                    break;
                }
            } else if (key == Canvas.KEY_NUM0) {
                int selectedIndex = this.preGameSelectorPaintable.getPreGameSelectionForm().getSelectedIndex();
                if (selectedIndex < this.lockedIndex || !LockedUtil.getInstance().isLocked()) {
                    if (!abRunnable.isRunning()) {
                        abRunnable.setRunning(true);
                        ThreadObjectUtil.getInstance().processThread(abRunnable);
                    }
                    break;
                } else {
                    LockedFeatureNotificationUtil.getInstance().fire();
                }
            }
        }
        list.clear();
    }
    

    PreGameSelectorPaintable getPreGameSelectorPaintable()
    {
        return this.preGameSelectorPaintable;
    }
    

    void processInput(AllBinaryLayerManager layerManager)
    {
    }
    

    void initInputProcessors()
    {
    }
    

    string getName()
    {
        return this.toString();
    }
    

    PlayerGameInput getPlayerGameInput()
    {
        return this.playerGameInput;
    }

    class PreGameSelectionRunnable : org_allbinary_thread_ABRunnable.ABRunnable
    {
        private PreGameSelectionGameInputProcessor inputProcessor;
        static if (__traits(hasMember, org_allbinary_thread_ABRunnable.ABRunnable, "run") && __traits(getOverloads, org_allbinary_thread_ABRunnable.ABRunnable, "run").length > 0) alias run = org_allbinary_thread_ABRunnable.ABRunnable.run;
        

        this(PreGameSelectionGameInputProcessor inputProcessor)
        {
            this.inputProcessor = inputProcessor;
        }
        

        override void run()
        {
            try {
                this.setRunning(true);
                SecondaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance());
                this.inputProcessor.gameCanvas.setGameState(this.inputProcessor.nextGameState);
                GameKeyEventHandler.getInstance().removeListener(this.inputProcessor.getPlayerGameInput());
                this.setRunning(false);
            } catch (JException e) {
                this.setRunning(false);
                LogUtil logUtil = LogUtil.getInstance();
                CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            }
        }
    }
}

