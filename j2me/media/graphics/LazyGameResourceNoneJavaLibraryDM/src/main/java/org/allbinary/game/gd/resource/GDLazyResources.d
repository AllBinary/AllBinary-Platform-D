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
module org_allbinary_game_gd_resource_GDLazyResources;

import jall;

class GDLazyResources : JObjectBase
{
    int[] imageResourceWidthArray;
    int[] imageResourceHeightArray;
    string[] requiredResourcesBeforeLoadingArray;
    private static __gshared GDLazyResources jcell_instance;
    private static ref GDLazyResources instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDLazyResources();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDLazyResources()
{
    this.imageResourceWidthArray = jtyped(cast(int[])[]);
    this.imageResourceHeightArray = jtyped(cast(int[])[]);
    this.requiredResourcesBeforeLoadingArray = jtyped(cast(string[])[]);
}

this()
{
    this.jfields_GDLazyResources();
}
    

    static GDLazyResources getInstance()
    {
        return GDLazyResources.instance;
    }
}

