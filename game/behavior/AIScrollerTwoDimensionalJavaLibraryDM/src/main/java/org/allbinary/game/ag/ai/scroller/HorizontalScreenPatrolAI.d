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
module org_allbinary_game_ag_ai_scroller_HorizontalScreenPatrolAI;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_ai_BasicAI;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_rand_MyRandomFactory;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_media_audio_PlayerQueue;
static import org_allbinary_media_audio_SecondaryPlayerQueueFactory;
static import org_allbinary_media_audio_Sound;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_util_ABHashtable;

class HorizontalScreenPatrolAI : org_allbinary_game_ai_BasicAI.BasicAI
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias BasicAI = org_allbinary_game_ai_BasicAI.BasicAI;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias MyRandomFactory = org_allbinary_game_rand_MyRandomFactory.MyRandomFactory;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias PlayerQueue = org_allbinary_media_audio_PlayerQueue.PlayerQueue;
    alias SecondaryPlayerQueueFactory = org_allbinary_media_audio_SecondaryPlayerQueueFactory.SecondaryPlayerQueueFactory;
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    int keyDirection;
    private DisplayInfoSingleton displayInfoSingleton;
    private int firingX;
    private int firedIndex = 0;
    private int MAX_FIRE = 28;
    private TimeDelayHelper timeDelayHelper;
    private PlayerQueue secondaryPlayerQueue;
    private Sound sound;
    private static __gshared Integer jcell_SOUND;
    static ref Integer SOUND() { jclinit(); return jcell_SOUND; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SOUND = SmallIntegerSingletonFactory.getInstance().getAt(433);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HorizontalScreenPatrolAI()
{
    this.keyDirection = Canvas.LEFT;
    this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
    this.firingX = this.displayInfoSingleton.getLastHalfWidth();
    this.timeDelayHelper = new TimeDelayHelper(240);
    this.secondaryPlayerQueue = SecondaryPlayerQueueFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_ai_BasicAI.BasicAI, "processAI") && __traits(getOverloads, org_allbinary_game_ai_BasicAI.BasicAI, "processAI").length > 0) alias processAI = org_allbinary_game_ai_BasicAI.BasicAI.processAI;
    

    this(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        super(ownerLayerInterface, gameInput);
        this.jfields_HorizontalScreenPatrolAI();
        this.sound = jcast!(Sound)(hashtable.get(HorizontalScreenPatrolAI.SOUND));
        if (this.sound is null) {
            throw jthrowable(new JException("No Sound Provided!!"));
        }
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
        super.processKeyAI(this.keyDirection);
        if (this.timeDelayHelper.isTimeTNT()) {
            AllBinaryLayer layerInterface = this.getOwnerLayerInterface();
            int currentOwnerLayerX = layerInterface.getXP();
            if (currentOwnerLayerX < -layerInterface.getWidth()) {
                int y = MyRandomFactory.getInstance().getAbsoluteNextIntAllowZero(50);
                layerInterface.setPosition(this.displayInfoSingleton.getLastWidth() + layerInterface.getWidth() + 50, y, layerInterface.getZP());
                this.firedIndex = 0;
                this.firingX = this.displayInfoSingleton.getLastHalfWidth() + MyRandomFactory.getInstance().getNextInt(this.displayInfoSingleton.getLastHalfWidth());
                this.secondaryPlayerQueue.add(this.sound);
            }
            if (currentOwnerLayerX < this.firingX && currentOwnerLayerX > -layerInterface.getWidth()) {
                super.processKeyAI(Canvas.KEY_NUM1);
                AllBinaryGameLayerManager gameLayerManager = jcast!(AllBinaryGameLayerManager)(allBinaryLayerManager);
                int FIRE = (gameLayerManager.getGameInfo().getCurrentLevel() + 12) >> 2;
                if (FIRE > this.MAX_FIRE) {
                    FIRE = this.MAX_FIRE;
                }
                if (this.firedIndex > FIRE) {
                    this.firedIndex = 0;
                    this.firingX = Integer.MIN_VALUE;
                }
                this.firedIndex++;
            }
        }
    }
    

    void nextDirection()
    {
    }
}

