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
module org_allbinary_game_ag_ai_NumberOnOwnGroupSequenceAIFactory;

import jall;
static import org_allbinary_ai_ArtificialIntelligenceInterface;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_ag_ai_NumberInSameGroupSequence;
static import org_allbinary_game_ag_ai_NumberOnOwnGroupSequenceAI;

class NumberOnOwnGroupSequenceAIFactory : JObjectBase
{
    alias ArtificialIntelligenceInterface = org_allbinary_ai_ArtificialIntelligenceInterface.ArtificialIntelligenceInterface;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias NumberInSameGroupSequence = org_allbinary_game_ag_ai_NumberInSameGroupSequence.NumberInSameGroupSequence;
    alias NumberOnOwnGroupSequenceAI = org_allbinary_game_ag_ai_NumberOnOwnGroupSequenceAI.NumberOnOwnGroupSequenceAI;
    LogUtil logUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_NumberOnOwnGroupSequenceAIFactory()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_NumberOnOwnGroupSequenceAIFactory();
}
    

    ArtificialIntelligenceInterface getInstance(ABHashtable hashtable, ArtificialIntelligenceInterface[] artificialIntelligenceInterface, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        Integer[] integerArray = NumberInSameGroupSequence.getInstance().NUMBER_ON_SAME_TEAM_SEQUENCE;
        BasicArrayList list = new BasicArrayListD();
        for (int index = 0; index < cast(int) integerArray.length; index++) {
            JObject integerCanBeNull = hashtable.get(integerArray[index]);
            if (integerCanBeNull is null) {
                break;
            }
            list.add(integerCanBeNull);
        }
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("Total AI Properties: ");
        stringBuffer.appendint(list.size());
        stringBuffer.append(" == Total AI: ");
        stringBuffer.appendint(cast(int) artificialIntelligenceInterface.length);
        stringBuffer.append(" + 1");
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(jstr(stringBuffer), this, commonStrings.GET_INSTANCE);
        if (cast(int) artificialIntelligenceInterface.length - 1 > list.size()) {
            throw jthrowable(new JException("Not enough AI properties."));
        }
        if (cast(int) artificialIntelligenceInterface.length - 1 < list.size()) {
            throw jthrowable(new JException("Too Many AI properties."));
        }
        Integer[] numberOnSameTeam = new Integer[](list.size());
        for (int index = 0; index < cast(int) numberOnSameTeam.length; index++) {
            numberOnSameTeam[index] = jcast!(Integer)(list.objectArray[index]);
        }
        return new NumberOnOwnGroupSequenceAI(numberOnSameTeam, artificialIntelligenceInterface, ownerLayerInterface, gameInput);
    }
}

