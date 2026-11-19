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
module org_allbinary_game_displayable_canvas_GameLimitedCommandTextItemArrayFactory;

import jall;
static import org_allbinary_graphics_form_item_CommandTextItemArrayFactory;
static import org_allbinary_graphics_form_item_LimitCommandsVisitor;

class GameLimitedCommandTextItemArrayFactory : JObjectBase
{
    alias CommandTextItemArrayFactory = org_allbinary_graphics_form_item_CommandTextItemArrayFactory.CommandTextItemArrayFactory;
    alias LimitCommandsVisitor = org_allbinary_graphics_form_item_LimitCommandsVisitor.LimitCommandsVisitor;
    private CommandTextItemArrayFactory commandTextItemArrayFactory;
    private static __gshared GameLimitedCommandTextItemArrayFactory jcell_instance;
    private static ref GameLimitedCommandTextItemArrayFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameLimitedCommandTextItemArrayFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameLimitedCommandTextItemArrayFactory()
{
    this.commandTextItemArrayFactory = new CommandTextItemArrayFactory(new LimitCommandsVisitor());
}

this()
{
    this.jfields_GameLimitedCommandTextItemArrayFactory();
}
    

    static GameLimitedCommandTextItemArrayFactory getInstance()
    {
        return GameLimitedCommandTextItemArrayFactory.instance;
    }
    

    CommandTextItemArrayFactory getCommandTextItemArrayFactory()
    {
        return this.commandTextItemArrayFactory;
    }
}

