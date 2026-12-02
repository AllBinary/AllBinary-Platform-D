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
module org_allbinary_game_score_HighScoreCommandsFactory;

import jall;
static import javax_microedition_lcdui_Command;
static import org_allbinary_game_score_HighScoreCommandsBaseFactory;
static import org_allbinary_game_score_HighScoreCommands;

class HighScoreCommandsFactory : org_allbinary_game_score_HighScoreCommandsBaseFactory.HighScoreCommandsBaseFactory
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias HighScoreCommandsBaseFactory = org_allbinary_game_score_HighScoreCommandsBaseFactory.HighScoreCommandsBaseFactory;
    alias HighScoreCommands = org_allbinary_game_score_HighScoreCommands.HighScoreCommands;
    private static __gshared HighScoreCommandsFactory jcell_instance;
    private static ref HighScoreCommandsFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new HighScoreCommandsFactory();
}
    

    static HighScoreCommandsFactory getInstance()
    {
        return HighScoreCommandsFactory.instance;
    }
    

    this()
    {
        super(jtyped(cast(Command[])[HighScoreCommands.getInstance().PERSONAL, HighScoreCommands.getInstance().WORLD]));
    }
}

