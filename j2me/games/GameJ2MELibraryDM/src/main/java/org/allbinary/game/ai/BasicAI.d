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
module org_allbinary_game_ai_BasicAI;

import jall;
static import org_allbinary_ai_ArtificialIntelligence;
static import org_allbinary_game_displayable_canvas_CanvasUtil;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_game_input_GameKeyEventSourceInterface;
static import org_allbinary_game_input_event_GameKeyEventFactory;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;

class BasicAI : org_allbinary_ai_ArtificialIntelligence.ArtificialIntelligence, org_allbinary_game_input_GameKeyEventSourceInterface.GameKeyEventSourceInterface
{
    alias ArtificialIntelligence = org_allbinary_ai_ArtificialIntelligence.ArtificialIntelligence;
    alias CanvasUtil = org_allbinary_game_displayable_canvas_CanvasUtil.CanvasUtil;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias GameKeyEventSourceInterface = org_allbinary_game_input_GameKeyEventSourceInterface.GameKeyEventSourceInterface;
    alias GameKeyEventFactory = org_allbinary_game_input_event_GameKeyEventFactory.GameKeyEventFactory;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    LogUtil logUtil;
    CommonStrings commonStrings;
    GameKeyEventFactory gameKeyEventFactory;
    private AllBinaryLayer ownerLayerInterface;
    private GameInput gameInput;
    private int lastKey = -1;
    private static __gshared Integer jcell_AI_VISITOR;
    static ref Integer AI_VISITOR() { jclinit(); return jcell_AI_VISITOR; }
    private static __gshared Integer jcell_ID;
    static ref Integer ID() { jclinit(); return jcell_ID; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_AI_VISITOR = SmallIntegerSingletonFactory.getInstance().getAt(2);
    jcell_ID = SmallIntegerSingletonFactory.getInstance().getAt(1);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicAI()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.gameKeyEventFactory = GameKeyEventFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_ai_ArtificialIntelligence.ArtificialIntelligence, "processAI") && __traits(getOverloads, org_allbinary_ai_ArtificialIntelligence.ArtificialIntelligence, "processAI").length > 0) alias processAI = org_allbinary_ai_ArtificialIntelligence.ArtificialIntelligence.processAI;
    

    this(AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        this.jfields_BasicAI();
        this.ownerLayerInterface = ownerLayerInterface;
        this.gameInput = gameInput;
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    void processKeyAI(int key)
    {
        if (key != -1) {
            this.gameInput.add(this.gameKeyEventFactory.getInstanceForKey(this, key));
        }
    }
    

    void setLastKey(int lastKey)
    {
        this.lastKey = lastKey;
    }
    

    int getLastKey()
    {
        return this.lastKey;
    }
    

    AllBinaryLayer getOwnerLayerInterface()
    {
        return this.ownerLayerInterface;
    }
    

    GameInput getGameInput()
    {
        return this.gameInput;
    }
    

    string getName()
    {
        return jclassName(this);
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(CommonSeps.getInstance().NEW_LINE);
        stringBuffer.append(this.getName());
        stringBuffer.append(" LastKey: ");
        stringBuffer.append(CanvasUtil.getKeyName(this.getLastKey()));
        return jstr(stringBuffer);
    }
    

    int getSourceId()
    {
        return 1;
    }
}

