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
module org_allbinary_game_displayable_GameLevelDisplayChangeEventListenersFactory;

import jall;
static import org_allbinary_graphics_displayable_event_DisplayChangeEventHandler;
static import org_allbinary_graphics_displayable_event_DisplayChangeEventListener;
static import org_allbinary_logic_util_event_handler_BasicEventHandler;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class GameLevelDisplayChangeEventListenersFactory : JObjectBase
{
    alias DisplayChangeEventHandler = org_allbinary_graphics_displayable_event_DisplayChangeEventHandler.DisplayChangeEventHandler;
    alias DisplayChangeEventListener = org_allbinary_graphics_displayable_event_DisplayChangeEventListener.DisplayChangeEventListener;
    alias BasicEventHandler = org_allbinary_logic_util_event_handler_BasicEventHandler.BasicEventHandler;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    private BasicArrayList list;
    private static __gshared GameLevelDisplayChangeEventListenersFactory jcell_instance;
    private static ref GameLevelDisplayChangeEventListenersFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameLevelDisplayChangeEventListenersFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameLevelDisplayChangeEventListenersFactory()
{
    this.list = new BasicArrayListD();
}

this()
{
    this.jfields_GameLevelDisplayChangeEventListenersFactory();
}
    

    static GameLevelDisplayChangeEventListenersFactory getInstance()
    {
        return GameLevelDisplayChangeEventListenersFactory.instance;
    }
    

    final void add(DisplayChangeEventListener displayChangeEventListener)
    {
        this.list.add(displayChangeEventListener);
        DisplayChangeEventHandler.getInstance().addListenerInterface(displayChangeEventListener);
    }
    

    final void clear()
    {
        BasicEventHandler displayChangeEventHandler = DisplayChangeEventHandler.getInstance();
        DisplayChangeEventListener displayChangeEventListener;
        for (int index = this.list.size(); --index >= 0; ) {
            displayChangeEventListener = jcast!(DisplayChangeEventListener)(this.list.objectArray[index]);
            displayChangeEventHandler.removeListener(displayChangeEventListener);
        }
        this.list.clear();
    }
}

