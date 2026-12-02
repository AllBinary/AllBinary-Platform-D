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
module org_allbinary_game_input_mapping_InputToGameKeyMapping;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_input_GameKey;
static import org_allbinary_game_input_GameKeyFactory;
static import org_allbinary_game_input_Input;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_input_mapping_InputMapping;

class InputToGameKeyMapping : org_allbinary_game_input_mapping_InputMapping.InputMapping
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias GameKey = org_allbinary_game_input_GameKey.GameKey;
    alias GameKeyFactory = org_allbinary_game_input_GameKeyFactory.GameKeyFactory;
    alias Input = org_allbinary_game_input_Input.Input;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias InputMapping = org_allbinary_game_input_mapping_InputMapping.InputMapping;
    private GameKeyFactory gameKeyFactory;
    private GameKey[] mappedGameKeys;
    private GameKey[] platformToGameKeyMapping;
    GameKey[] negativePlatformToGameKeyMapping;
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_InputToGameKeyMapping()
{
    this.gameKeyFactory = GameKeyFactory.getInstance();
    this.mappedGameKeys = jtyped(cast(GameKey[])[this.gameKeyFactory.UP, this.gameKeyFactory.DOWN, this.gameKeyFactory.LEFT, this.gameKeyFactory.RIGHT]);
    this.platformToGameKeyMapping = new GameKey[](InputFactory.getInstance().MAX);
    this.negativePlatformToGameKeyMapping = new GameKey[](0);
}
    static if (__traits(hasMember, org_allbinary_game_input_mapping_InputMapping.InputMapping, "removeAll") && __traits(getOverloads, org_allbinary_game_input_mapping_InputMapping.InputMapping, "removeAll").length > 0) alias removeAll = org_allbinary_game_input_mapping_InputMapping.InputMapping.removeAll;
    static if (__traits(hasMember, org_allbinary_game_input_mapping_InputMapping.InputMapping, "addMapping") && __traits(getOverloads, org_allbinary_game_input_mapping_InputMapping.InputMapping, "addMapping").length > 0) alias addMapping = org_allbinary_game_input_mapping_InputMapping.InputMapping.addMapping;
    static if (__traits(hasMember, org_allbinary_game_input_mapping_InputMapping.InputMapping, "add") && __traits(getOverloads, org_allbinary_game_input_mapping_InputMapping.InputMapping, "add").length > 0) alias add = org_allbinary_game_input_mapping_InputMapping.InputMapping.add;
    static if (__traits(hasMember, org_allbinary_game_input_mapping_InputMapping.InputMapping, "remove") && __traits(getOverloads, org_allbinary_game_input_mapping_InputMapping.InputMapping, "remove").length > 0) alias remove = org_allbinary_game_input_mapping_InputMapping.InputMapping.remove;
    

    static InputToGameKeyMapping getNullInstance()
    {
        if (InputToGameKeyMapping.instance is NullUtil.getInstance().NULL_OBJECT) {
            InputToGameKeyMapping.instance = new InputToGameKeyMapping();
        }
        return jcast!(InputToGameKeyMapping)(InputToGameKeyMapping.instance);
    }
    

    this()
    {
        this.jfields_InputToGameKeyMapping();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.clear();
    }
    

    private void clear()
    {
        for (int index = cast(int) this.platformToGameKeyMapping.length - 1; index >= 0; index--) {
            this.platformToGameKeyMapping[index] = this.gameKeyFactory.NONE;
        }
    }
    

    override void removeAll()
    {
        super.removeAll();
        this.clear();
    }
    

    override void addMapping(InputToGameKeyMapping inputToGameKeyMapping)
    {
        for (int index = inputToGameKeyMapping.getMaxMappable() - 1; index >= 0; index--) {
            Input input = inputToGameKeyMapping.getInstance(index);
            if (input !is this.gameKeyFactory.NONE) {
                this.addAll(input, inputToGameKeyMapping.getMappedInput(input));
            }
        }
    }
    

    private void addAll(Input input, BasicArrayList list)
    {
        for (int index = list.size() - 1; index >= 0; index--) {
            Input mappedToInput = jcast!(Input)(list.objectArray[index]);
            this.add(input, mappedToInput);
        }
    }
    

    override void add(Input input, Input mappedToInput)
    {
        super.add(input, mappedToInput);
        this.set(input, mappedToInput);
    }
    

    override void remove(Input input, Input mappedToInput)
    {
        this.logUtil.putF(jstr(new StringMaker().append(CommonLabels.getInstance().START_LABEL).append(StringUtil.getInstance().toString(input)).append(" == ").append(StringUtil.getInstance().toString(mappedToInput))), this, "InputToGameKeyMapping::remove");
        super.remove(input, mappedToInput);
        this.set(input, this.gameKeyFactory.NONE);
    }
    

    private void set(Input input, Input mappedToInput)
    {
        int id = mappedToInput.getId();
        if (id >= 0 && id < cast(int) this.platformToGameKeyMapping.length) {
            this.platformToGameKeyMapping[id] = jcast!(GameKey)(input);
        }
    }
    

    int getMaxMappable()
    {
        return cast(int) this.platformToGameKeyMapping.length;
    }
    

    BasicArrayList getReverseInstance(int id)
    {
        BasicArrayList list = new BasicArrayListD();
        InputFactory inputFactory = InputFactory.getInstance();
        for (int index = 0; index < cast(int) this.platformToGameKeyMapping.length; index++) {
            if (this.platformToGameKeyMapping[index].getId() == id) {
                Input input = inputFactory.getInstanceById(index);
                if (input !is null) {
                    list.add(input);
                }
            }
        }
        return list;
    }
    

    private void initGameKey(Canvas canvas, GameKey gameKey)
    {
        int key = canvas.getKeyCode(gameKey.getId());
        if (key < 0 && -key < cast(int) this.negativePlatformToGameKeyMapping.length) {
            this.negativePlatformToGameKeyMapping[-key] = gameKey;
        } else if (key > 0) {
            if (this.platformToGameKeyMapping[key] is this.gameKeyFactory.NONE) {
                this.platformToGameKeyMapping[key] = gameKey;
            }
        } else {
            PreLogUtil.putOE(jstr(new StringMaker().append(jstr(gameKey)).append(CommonSeps.getInstance().COLON_SEP).appendint(key)), this, this.commonStrings.INIT, new JException());
        }
    }
    

    private int getSmallestCanvasGameKeyCode(Canvas canvas)
    {
        int nextKey = 0;
        int smallestKey = 0;
        for (int index = cast(int) this.mappedGameKeys.length; --index >= 0; ) {
            nextKey = canvas.getKeyCode(this.mappedGameKeys[index].getId());
            if (nextKey < smallestKey) {
                smallestKey = nextKey;
            }
        }
        return smallestKey;
    }
    

    void init_(Canvas canvas)
    {
        try {
            GameKey[] negativePlatformToGameKeyMapping = new GameKey[](0);
            int smallestKey = this.getSmallestCanvasGameKeyCode(canvas);
            if (smallestKey < 0) {
                smallestKey--;
                if (smallestKey < -256) {
                    smallestKey = -256;
                }
                negativePlatformToGameKeyMapping = new GameKey[](-smallestKey);
                for (int index = cast(int) negativePlatformToGameKeyMapping.length; --index >= 0; ) {
                    negativePlatformToGameKeyMapping[index] = this.gameKeyFactory.NONE;
                }
                this.negativePlatformToGameKeyMapping = negativePlatformToGameKeyMapping;
            }
            for (int index = cast(int) this.mappedGameKeys.length; --index >= 0; ) {
                this.initGameKey(canvas, this.mappedGameKeys[index]);
            }
        } catch (JThrowable t) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, t);
        }
    }
    

    GameKey getInstanceForCanvas(Canvas canvas, int id)
    {
        if (id >= 0 && id < cast(int) this.platformToGameKeyMapping.length) {
            return this.platformToGameKeyMapping[id];
        } else if (id < 0 && -id < cast(int) this.negativePlatformToGameKeyMapping.length) {
            return this.negativePlatformToGameKeyMapping[-id];
        } else {
            return this.gameKeyFactory.NONE;
        }
        return null;
    }
    

    GameKey getInstance(int id)
    {
        if (id >= 0 && id < cast(int) this.platformToGameKeyMapping.length) {
            return this.platformToGameKeyMapping[id];
        } else if (id < 0 && -id < cast(int) this.negativePlatformToGameKeyMapping.length) {
            return this.negativePlatformToGameKeyMapping[-id];
        } else {
            return this.gameKeyFactory.NONE;
        }
        return null;
    }
}

