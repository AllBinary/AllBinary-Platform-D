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
module org_allbinary_graphics_displayable_command_MyCommandInterface;

import jall;
static import javax_microedition_lcdui_Command;

interface MyCommandInterface : JObject
{
    alias Command = javax_microedition_lcdui_Command.Command;
    void addCommand(Command command);
    void removeAllCommands();
}

