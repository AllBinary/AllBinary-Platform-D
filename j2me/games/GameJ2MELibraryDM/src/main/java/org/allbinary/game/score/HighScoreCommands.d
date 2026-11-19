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
module org_allbinary_game_score_HighScoreCommands;

import jall;
static import javax_microedition_lcdui_Command;
static import org_allbinary_logic_string_StringUtil;

class HighScoreCommands : JObjectBase
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    Command DISPLAY;
    Command PERSONAL;
    Command WORLD;
    private static __gshared HighScoreCommands jcell_instance;
    private static ref HighScoreCommands instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new HighScoreCommands();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HighScoreCommands()
{
    this.DISPLAY = new Command("Scores", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
    this.PERSONAL = new Command("Personal", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
    this.WORLD = new Command("World", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
}

this()
{
    this.jfields_HighScoreCommands();
}
    

    static HighScoreCommands getInstance()
    {
        return HighScoreCommands.instance;
    }
}

