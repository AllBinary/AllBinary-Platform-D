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
module org_allbinary_game_paint_help_BasicInputMappingHelpPaintable;

import jall;
static import org_allbinary_game_input_GameKey;
static import org_allbinary_game_input_GameKeyFactory;
static import org_allbinary_game_input_Input;
static import org_allbinary_game_input_PlatformInputMappingFactory;
static import org_allbinary_game_input_mapping_GameInputMapping;
static import org_allbinary_game_input_mapping_PersistentInputMapping;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_paint_help_HelpPaintable;

class BasicInputMappingHelpPaintable : org_allbinary_game_paint_help_HelpPaintable.HelpPaintable
{
    alias GameKey = org_allbinary_game_input_GameKey.GameKey;
    alias GameKeyFactory = org_allbinary_game_input_GameKeyFactory.GameKeyFactory;
    alias Input = org_allbinary_game_input_Input.Input;
    alias PlatformInputMappingFactory = org_allbinary_game_input_PlatformInputMappingFactory.PlatformInputMappingFactory;
    alias GameInputMapping = org_allbinary_game_input_mapping_GameInputMapping.GameInputMapping;
    alias PersistentInputMapping = org_allbinary_game_input_mapping_PersistentInputMapping.PersistentInputMapping;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias HelpPaintable = org_allbinary_game_paint_help_HelpPaintable.HelpPaintable;
    private GameInputMapping[] gameInputMappingArray;
    private GameKey NONE;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicInputMappingHelpPaintable()
{
    this.NONE = GameKeyFactory.getInstance().NONE;
}
    

    this(GameInputMapping[] gameInputMappingArray, BasicColor basicColor)
    {
        super("Help Screen", BasicColorFactory.getInstance().BLACK, basicColor);
        this.jfields_BasicInputMappingHelpPaintable();
        this.gameInputMappingArray = gameInputMappingArray;
        this.update(this.NONE, this.NONE);
    }
    

    void update(GameKey selectedGameKey, Input selectedInput)
    {
        PersistentInputMapping gameKeyMapping = PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance();
        string EQUAL = " = ";
        StringMaker stringMaker = new StringMaker();
        int size = cast(int) this.gameInputMappingArray.length;
        string[] keyInfo = new string[](size);
        GameInputMapping gameInputMapping;
        GameKey gameKey;
        BasicArrayList list;
        for (int index = 0; index < size; index++) {
            gameInputMapping = this.gameInputMappingArray[index];
            gameKey = gameInputMapping.getGameKey();
            list = gameKeyMapping.getInputMapping().getMappedInput(gameKey);
            stringMaker.delete_(0, stringMaker.length());
            keyInfo[index] = jstr(stringMaker.append(gameInputMapping.getName()).append(EQUAL).append(this.get(list)));
        }
        super.setInputInfoP(keyInfo);
    }
    

    private string get(BasicArrayList keyList)
    {
        CommonSeps commonSeps = CommonSeps.getInstance();
        StringMaker stringBuffer = new StringMaker();
        string AND = "and ";
        Input key;
        int size = keyList.size();
        for (int index = 0; index < size; index++) {
            key = jcast!(Input)(keyList.objectArray[index]);
            stringBuffer.append(key.getName());
            if (index + 1 < keyList.size()) {
                if (keyList.size() == 2) {
                    stringBuffer.append(commonSeps.SPACE).append(AND);
                } else {
                    if (index + 2 == keyList.size()) {
                        stringBuffer.append(commonSeps.COMMA_SEP);
                        stringBuffer.append(AND);
                    } else {
                        stringBuffer.append(commonSeps.COMMA_SEP);
                    }
                }
            }
        }
        return jstr(stringBuffer);
    }
}

