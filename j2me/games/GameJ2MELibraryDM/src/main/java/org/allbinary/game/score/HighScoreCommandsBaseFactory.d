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
module org_allbinary_game_score_HighScoreCommandsBaseFactory;

import jall;
static import javax_microedition_lcdui_Command;
static import org_allbinary_logic_communication_log_LogUtil;

class HighScoreCommandsBaseFactory : JObjectBase
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    LogUtil logUtil;
    Command[] HIGH_SCORE_COMMANDS;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HighScoreCommandsBaseFactory()
{
    this.logUtil = LogUtil.getInstance();
}
    

    this(Command[] HIGH_SCORE_COMMANDS)
    {
        this.jfields_HighScoreCommandsBaseFactory();
        this.HIGH_SCORE_COMMANDS = HIGH_SCORE_COMMANDS;
    }
    

    bool isHighScoreCommand(Command command)
    {
        for (int index = cast(int) this.HIGH_SCORE_COMMANDS.length - 1; index >= 0; index--) {
            if (command is this.HIGH_SCORE_COMMANDS[index]) {
                return true;
            }
        }
        return false;
    }
    

    int getIndex(Command command)
    {
        for (int index = cast(int) this.HIGH_SCORE_COMMANDS.length - 1; index >= 0; index--) {
            if (command is this.HIGH_SCORE_COMMANDS[index]) {
                return index;
            }
        }
        throw jthrowable(new JException("No Such Command"));
    }
}

