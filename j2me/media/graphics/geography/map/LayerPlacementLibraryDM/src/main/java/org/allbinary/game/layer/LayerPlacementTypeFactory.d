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
module org_allbinary_game_layer_LayerPlacementTypeFactory;

import jall;
static import org_allbinary_direction_DirectionFactory;
static import org_allbinary_game_layer_LayerPlacementType;

class LayerPlacementTypeFactory : JObjectBase
{
    alias DirectionFactory = org_allbinary_direction_DirectionFactory.DirectionFactory;
    alias LayerPlacementType = org_allbinary_game_layer_LayerPlacementType.LayerPlacementType;
    LayerPlacementType MAP;
    LayerPlacementType LEFT;
    LayerPlacementType DOWN;
    LayerPlacementType UP;
    LayerPlacementType RIGHT;
    private static __gshared LayerPlacementTypeFactory jcell_instance;
    private static ref LayerPlacementTypeFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LayerPlacementTypeFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LayerPlacementTypeFactory()
{
    this.MAP = new LayerPlacementType(Integer.MAX_VALUE);
    this.LEFT = new LayerPlacementType(DirectionFactory.getInstance().LEFT.getValue());
    this.DOWN = new LayerPlacementType(DirectionFactory.getInstance().DOWN.getValue());
    this.UP = new LayerPlacementType(DirectionFactory.getInstance().UP.getValue());
    this.RIGHT = new LayerPlacementType(DirectionFactory.getInstance().RIGHT.getValue());
}

this()
{
    this.jfields_LayerPlacementTypeFactory();
}
    

    static LayerPlacementTypeFactory getInstance()
    {
        return LayerPlacementTypeFactory.instance;
    }
}

