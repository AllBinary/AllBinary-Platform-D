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
module org_allbinary_game_ag_ai_sequence_SequenceAI;

import jall;
static import org_allbinary_ai_ArtificialIntelligence;
static import org_allbinary_ai_ArtificialIntelligenceInterface;
static import org_allbinary_ai_ArtificialIntelligenceTransitionInterface;
static import org_allbinary_game_ag_ai_ArrayAI;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;

class SequenceAI : org_allbinary_game_ag_ai_ArrayAI.ArrayAI
{
    alias ArtificialIntelligence = org_allbinary_ai_ArtificialIntelligence.ArtificialIntelligence;
    alias ArtificialIntelligenceInterface = org_allbinary_ai_ArtificialIntelligenceInterface.ArtificialIntelligenceInterface;
    alias ArtificialIntelligenceTransitionInterface = org_allbinary_ai_ArtificialIntelligenceTransitionInterface.ArtificialIntelligenceTransitionInterface;
    alias ArrayAI = org_allbinary_game_ag_ai_ArrayAI.ArrayAI;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    private int index;
    enum string SEQUENCE_AI = "Sequence AI";
    static if (__traits(hasMember, org_allbinary_game_ag_ai_ArrayAI.ArrayAI, "processAI") && __traits(getOverloads, org_allbinary_game_ag_ai_ArrayAI.ArrayAI, "processAI").length > 0) alias processAI = org_allbinary_game_ag_ai_ArrayAI.ArrayAI.processAI;
    static if (__traits(hasMember, org_allbinary_game_ag_ai_ArrayAI.ArrayAI, "getName") && __traits(getOverloads, org_allbinary_game_ag_ai_ArrayAI.ArrayAI, "getName").length > 0) alias getName = org_allbinary_game_ag_ai_ArrayAI.ArrayAI.getName;
    static if (__traits(hasMember, org_allbinary_game_ag_ai_ArrayAI.ArrayAI, "toString") && __traits(getOverloads, org_allbinary_game_ag_ai_ArrayAI.ArrayAI, "toString").length > 0) alias toString = org_allbinary_game_ag_ai_ArrayAI.ArrayAI.toString;
    

    this(ArtificialIntelligenceInterface[] artificialIntelligenceInterfaceArray, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        super(artificialIntelligenceInterfaceArray, ownerLayerInterface, gameInput);
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
        this.getArtificialIntelligenceInterface()[this.index].processAI(allBinaryLayerManager);
    }
    

    void next()
    {
        this.index++;
        ArtificialIntelligenceInterface artificialIntelligenceInterface = this.getSelectedArtificialIntelligenceInterface();
        if (artificialIntelligenceInterface.getId() == ArtificialIntelligence.AI_ID) {
            ArtificialIntelligenceTransitionInterface artificialIntelligenceTransitionInterface = jcast!(ArtificialIntelligenceTransitionInterface)(artificialIntelligenceInterface);
            artificialIntelligenceTransitionInterface.transition();
        }
    }
    

    int getIndex()
    {
        return this.index;
    }
    

    void setIndex(int index)
    {
        this.index = index;
    }
    

    ArtificialIntelligenceInterface getSelectedArtificialIntelligenceInterface()
    {
        return this.getArtificialIntelligenceInterface()[this.index];
    }
    

    override string getName()
    {
        return SequenceAI.SEQUENCE_AI;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(super.toString());
        stringBuffer.append(" Selected AI: ");
        stringBuffer.append(StringUtil.getInstance().toString(this.getSelectedArtificialIntelligenceInterface()));
        return jstr(stringBuffer);
    }
}

