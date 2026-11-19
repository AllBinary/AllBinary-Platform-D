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
module org_allbinary_game_midlet_DemoGameMidletStateFactory;

import jall;
static import org_allbinary_game_midlet_DemoGameMidletState;

class DemoGameMidletStateFactory : JObjectBase
{
    alias DemoGameMidletState = org_allbinary_game_midlet_DemoGameMidletState.DemoGameMidletState;
    DemoGameMidletState NONE;
    DemoGameMidletState START_DEMO;
    DemoGameMidletState START_GAME;
    DemoGameMidletState START_INPUT_MAPPING;
    private static __gshared DemoGameMidletStateFactory jcell_STATE;
    private static ref DemoGameMidletStateFactory STATE() { jclinit(); return jcell_STATE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_STATE = new DemoGameMidletStateFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DemoGameMidletStateFactory()
{
    this.NONE = new DemoGameMidletState();
    this.START_DEMO = new DemoGameMidletState();
    this.START_GAME = new DemoGameMidletState();
    this.START_INPUT_MAPPING = new DemoGameMidletState();
}
    

    this()
    {
        this.jfields_DemoGameMidletStateFactory();
    }
    

    static DemoGameMidletStateFactory getInstance()
    {
        return DemoGameMidletStateFactory.STATE;
    }
}

