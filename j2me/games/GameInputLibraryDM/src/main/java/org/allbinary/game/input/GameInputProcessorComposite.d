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
module org_allbinary_game_input_GameInputProcessorComposite;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_input_PlayerGameInput;
static import org_allbinary_game_input_GameInputProcessorInterface;

class GameInputProcessorComposite : org_allbinary_game_input_PlayerGameInput.PlayerGameInput
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias PlayerGameInput = org_allbinary_game_input_PlayerGameInput.PlayerGameInput;
    alias GameInputProcessorInterface = org_allbinary_game_input_GameInputProcessorInterface.GameInputProcessorInterface;
    private string name;
    private GameInputProcessorInterface gameInputProcessorInterface;
    private string NAME_LABEL = " GameInputProcessorInterface: ";
    static if (__traits(hasMember, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "update") && __traits(getOverloads, org_allbinary_game_input_PlayerGameInput.PlayerGameInput, "update").length > 0) alias update = org_allbinary_game_input_PlayerGameInput.PlayerGameInput.update;
    

    this(string name, GameInputProcessorInterface gameInputProcessorInterface)
    {
        super(new BasicArrayListD(), new BasicArrayListD(), -1);
        this.name = name;
        this.gameInputProcessorInterface = gameInputProcessorInterface;
    }
    

    override void update()
    {
        try {
            BasicArrayList list = this.getGameKeyEventList();
            this.gameInputProcessorInterface.onInput(list);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
        }
    }
    

    override string toString()
    {
        return jstr(new StringMaker().append(super.toString()).append(this.NAME_LABEL).append(this.name));
    }
}

