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
module org_allbinary_game_GameMode;

import jall;
static import org_allbinary_logic_string_StringUtil;

class GameMode : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    private string name;
    private static __gshared GameMode jcell_NONE;
    static ref GameMode NONE() { jclinit(); return jcell_NONE; }
    private static __gshared GameMode jcell_SERVER;
    static ref GameMode SERVER() { jclinit(); return jcell_SERVER; }
    private static __gshared GameMode jcell_CLIENT;
    static ref GameMode CLIENT() { jclinit(); return jcell_CLIENT; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NONE = new GameMode(StringUtil.getInstance().NULL_STRING);
    jcell_SERVER = new GameMode("Server");
    jcell_CLIENT = new GameMode("Client");
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameMode()
{
    this.name = StringUtil.getInstance().EMPTY_STRING;
}
    

    this(string name)
    {
        this.jfields_GameMode();
        this.setName(name);
    }
    

    private void setName(string name)
    {
        this.name = name;
    }
    

    string getName()
    {
        return this.name;
    }
    

    override string toString()
    {
        return this.getName();
    }
}

