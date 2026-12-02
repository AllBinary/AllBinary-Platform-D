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
module org_allbinary_game_ag_ai_NumberInSameGroupSequence;

import jall;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;

class NumberInSameGroupSequence : JObjectBase
{
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    Integer NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO;
    Integer NUMBER_ON_SAME_TEAM_SEQUENCE_ONE;
    Integer NUMBER_ON_SAME_TEAM_SEQUENCE_TWO;
    Integer NUMBER_ON_SAME_TEAM_SEQUENCE_THREE;
    Integer NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR;
    Integer NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE;
    Integer NUMBER_ON_SAME_TEAM_SEQUENCE_SIX;
    Integer NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN;
    Integer NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT;
    Integer NUMBER_ON_SAME_TEAM_SEQUENCE_NINE;
    Integer[] NUMBER_ON_SAME_TEAM_SEQUENCE;
    

    static NumberInSameGroupSequence getInstance()
    {
        return new NumberInSameGroupSequence();
    }
    

    this()
    {
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO = smallIntegerSingletonFactory.getAt(100);
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE = smallIntegerSingletonFactory.getAt(101);
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_TWO = smallIntegerSingletonFactory.getAt(102);
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE = smallIntegerSingletonFactory.getAt(103);
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR = smallIntegerSingletonFactory.getAt(104);
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE = smallIntegerSingletonFactory.getAt(105);
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX = smallIntegerSingletonFactory.getAt(106);
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN = smallIntegerSingletonFactory.getAt(107);
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT = smallIntegerSingletonFactory.getAt(108);
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE = smallIntegerSingletonFactory.getAt(109);
        this.NUMBER_ON_SAME_TEAM_SEQUENCE = jtyped(cast(Integer[])[this.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO, this.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE, this.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE, this.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR, this.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE, this.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX, this.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN, this.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT, this.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE]);
    }
}

