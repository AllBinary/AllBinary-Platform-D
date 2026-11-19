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
module org_allbinary_game_ag_ai_InputProbability;

import jall;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_util_ABHashtable;

class InputProbability : JObjectBase
{
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    private Integer[][] likelyhoodIntegerArray;
    private Integer[] repeatLikelyhoodIntegerArray;
    private int max;
    private TimeDelayHelper timeDelayHelper;
    private static __gshared Integer jcell_INPUT_PROBABILITY;
    static ref Integer INPUT_PROBABILITY() { jclinit(); return jcell_INPUT_PROBABILITY; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_INPUT_PROBABILITY = SmallIntegerSingletonFactory.getInstance().getAt(0);
}
    

    this(Integer[][] likelyhoodIntegerArray, Integer[] repeatLikelyhoodIntegerArray, int max, TimeDelayHelper timeDelayHelper)
    {
        this.likelyhoodIntegerArray = likelyhoodIntegerArray;
        this.repeatLikelyhoodIntegerArray = repeatLikelyhoodIntegerArray;
        this.max = max;
        this.timeDelayHelper = timeDelayHelper;
    }
    

    Integer[][] getLikelyhoodIntegerArray()
    {
        return this.likelyhoodIntegerArray;
    }
    

    Integer[] getRepeatLikelyhoodIntegerArray()
    {
        return this.repeatLikelyhoodIntegerArray;
    }
    

    int getMax()
    {
        return this.max;
    }
    

    TimeDelayHelper getTimeDelayHelper()
    {
        return this.timeDelayHelper;
    }
    

    ABHashtable toHashtable()
    {
        ABHashtable hashtable = StdUtil.getInstance().createHashtable();
        hashtable.put(InputProbability.INPUT_PROBABILITY, this);
        return hashtable;
    }
}

