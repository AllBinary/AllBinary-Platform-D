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
module org_allbinary_game_layer_pickup_PickedUpLayerTypeFactory;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_game_layer_pickup_PickedUpLayerType;

class PickedUpLayerTypeFactory : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias PickedUpLayerType = org_allbinary_game_layer_pickup_PickedUpLayerType.PickedUpLayerType;
    PickedUpLayerType NONE;
    PickedUpLayerType BEAM;
    PickedUpLayerType MINE;
    PickedUpLayerType PROJECTILE;
    PickedUpLayerType ENHANCEMENT;
    PickedUpLayerType MORPH;
    PickedUpLayerType PART;
    PickedUpLayerType HEAL;
    PickedUpLayerType LIFE;
    PickedUpLayerType POINTS;
    private static __gshared PickedUpLayerTypeFactory jcell_instance;
    private static ref PickedUpLayerTypeFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PickedUpLayerTypeFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PickedUpLayerTypeFactory()
{
    this.NONE = new PickedUpLayerType(StringUtil.getInstance().NULL_STRING);
    this.BEAM = new PickedUpLayerType("BEAM");
    this.MINE = new PickedUpLayerType("MINE");
    this.PROJECTILE = new PickedUpLayerType("PROJECTILE");
    this.ENHANCEMENT = new PickedUpLayerType("Enhancement");
    this.MORPH = new PickedUpLayerType("Morph");
    this.PART = new PickedUpLayerType("Part");
    this.HEAL = new PickedUpLayerType("Heal");
    this.LIFE = new PickedUpLayerType("Life");
    this.POINTS = new PickedUpLayerType("Points");
}

this()
{
    this.jfields_PickedUpLayerTypeFactory();
}
    

    static PickedUpLayerTypeFactory getInstance()
    {
        return PickedUpLayerTypeFactory.instance;
    }
}

