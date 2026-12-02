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
module org_allbinary_graphics_form_item_LimitCommandsVisitor;

import jall;
static import javax_microedition_lcdui_Command;
static import org_allbinary_game_commands_GameCommandsFactory;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_form_ScreenInfo;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_logic_util_visitor_Visitor;

class LimitCommandsVisitor : org_allbinary_logic_util_visitor_Visitor.Visitor
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias ScreenInfo = org_allbinary_graphics_form_ScreenInfo.ScreenInfo;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    private bool isNotSmallDisplay;
    static if (__traits(hasMember, org_allbinary_logic_util_visitor_Visitor.Visitor, "visit") && __traits(getOverloads, org_allbinary_logic_util_visitor_Visitor.Visitor, "visit").length > 0) alias visit = org_allbinary_logic_util_visitor_Visitor.Visitor.visit;
    

    this()
    {
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        this.isNotSmallDisplay = (displayInfo.isPortrait() && displayInfo.getLastHeight() > ScreenInfo.getInstance().SMALL_WIDTH) || (!displayInfo.isPortrait() && displayInfo.getLastHeight() > ScreenInfo.getInstance().SMALL_HEIGHT);
    }
    

    override JObject visit(JObject anyType)
    {
        Command command = jcast!(Command)(anyType);
        BooleanFactory booleanFactory = BooleanFactory.getInstance();
        if (this.isNotSmallDisplay || command.getPriority() == 1 || command is GameCommandsFactory.getInstance().EXIT_COMMAND || command is GameCommandsFactory.getInstance().EXIT_WITHOUT_PROGRESS_COMMAND) {
            return jboxAny(booleanFactory.TRUE);
        } else {
            return jboxAny(booleanFactory.FALSE);
        }
        return null;
    }
}

