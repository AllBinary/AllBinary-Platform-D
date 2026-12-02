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
module org_allbinary_game_layer_hud_LapInfo;

import jall;
static import org_allbinary_logic_string_StringMaker;

class LapInfo : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    private int numberOfLaps;
    private int totalLaps;
    private static __gshared LapInfo jcell_NULL_LAP_INFO;
    static ref LapInfo NULL_LAP_INFO() { jclinit(); return jcell_NULL_LAP_INFO; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_LAP_INFO = new LapInfo(-1);
}
    

    this(int totalLaps)
    {
        this.totalLaps = totalLaps;
        this.numberOfLaps = 1;
    }
    

    void add()
    {
        this.numberOfLaps++;
    }
    

    int getCurrentLap()
    {
        return this.numberOfLaps;
    }
    

    int getTotalLaps()
    {
        return this.totalLaps;
    }
    

    bool isDone()
    {
        if (this.numberOfLaps >= this.totalLaps) {
            return true;
        }
        return false;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("isDone: ");
        stringBuffer.appendboolean(this.isDone());
        stringBuffer.append(" CurrentLap: ");
        stringBuffer.appendint(this.getCurrentLap());
        stringBuffer.append(" Total Laps: ");
        stringBuffer.appendint(this.getTotalLaps());
        return jstr(stringBuffer);
    }
}

