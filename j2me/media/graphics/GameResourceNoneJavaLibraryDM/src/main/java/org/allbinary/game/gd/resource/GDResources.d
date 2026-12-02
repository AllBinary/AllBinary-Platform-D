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
module org_allbinary_game_gd_resource_GDResources;

import jall;

class GDResources : JObjectBase
{
    string[] resourceStringArray;
    int currentLayoutRequiredTotal;
    private static __gshared GDResources jcell_instance;
    private static ref GDResources instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDResources();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDResources()
{
    this.resourceStringArray = jtyped(cast(string[])[]);
}

this()
{
    this.jfields_GDResources();
}
    

    static GDResources getInstance()
    {
        return GDResources.instance;
    }
}

