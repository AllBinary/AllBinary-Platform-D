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
module org_allbinary_canvas_GameStatisticsFactory;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_canvas_BaseGameStatistics;

//ActualPlatform
class GameStatisticsFactory : org_allbinary_canvas_BaseGameStatistics.BaseGameStatistics
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BaseGameStatistics = org_allbinary_canvas_BaseGameStatistics.BaseGameStatistics;
    private StringMaker stringBuffer;
    private static __gshared GameStatisticsFactory jcell_instance;
    private static ref GameStatisticsFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameStatisticsFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameStatisticsFactory()
{
    this.stringBuffer = new StringMaker();
}

this()
{
    this.jfields_GameStatisticsFactory();
}
    static if (__traits(hasMember, org_allbinary_canvas_BaseGameStatistics.BaseGameStatistics, "add") && __traits(getOverloads, org_allbinary_canvas_BaseGameStatistics.BaseGameStatistics, "add").length > 0) alias add = org_allbinary_canvas_BaseGameStatistics.BaseGameStatistics.add;
    static if (__traits(hasMember, org_allbinary_canvas_BaseGameStatistics.BaseGameStatistics, "toString") && __traits(getOverloads, org_allbinary_canvas_BaseGameStatistics.BaseGameStatistics, "toString").length > 0) alias toString = org_allbinary_canvas_BaseGameStatistics.BaseGameStatistics.toString;
    

    static GameStatisticsFactory getInstance()
    {
        return GameStatisticsFactory.instance;
    }
    

    override void add(string string_)
    {
        if (this.stringBuffer.length() > 12000) {
            this.stringBuffer.delete_(0, this.stringBuffer.length());
            this.stringBuffer.append("Old Stats Cleared");
        }
        this.stringBuffer.append(string_);
    }
    

    override string toString()
    {
        return jstr(new StringMaker().append(super.toString()).append(jstr(this.stringBuffer)));
    }
}

