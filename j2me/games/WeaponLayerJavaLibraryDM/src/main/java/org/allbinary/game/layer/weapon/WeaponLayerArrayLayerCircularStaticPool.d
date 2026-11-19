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
module org_allbinary_game_layer_weapon_WeaponLayerArrayLayerCircularStaticPool;

import jall;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_game_layer_weapon_WeaponLayer;

class WeaponLayerArrayLayerCircularStaticPool : JObjectBase
{
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias WeaponLayer = org_allbinary_game_layer_weapon_WeaponLayer.WeaponLayer;
    private int MAX = 5;
    private CircularIndexUtil circularIndexUtil;
    private WeaponLayer[][] WEAPONLAYER_ARRAY;
    private WeaponLayer[][] TWO_WEAPONLAYER_ARRAY;
    private WeaponLayer[][] THREE_WEAPONLAYER_ARRAY;
    private static __gshared WeaponLayerArrayLayerCircularStaticPool jcell_instance;
    private static ref WeaponLayerArrayLayerCircularStaticPool instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new WeaponLayerArrayLayerCircularStaticPool();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_WeaponLayerArrayLayerCircularStaticPool()
{
    this.circularIndexUtil = CircularIndexUtil.createInstance(this.MAX);
    this.WEAPONLAYER_ARRAY = new WeaponLayer[][](this.MAX * 2);
    this.TWO_WEAPONLAYER_ARRAY = new WeaponLayer[][](this.MAX);
    this.THREE_WEAPONLAYER_ARRAY = new WeaponLayer[][](this.MAX);
}

this()
{
    this.jfields_WeaponLayerArrayLayerCircularStaticPool();
}
    

    static WeaponLayerArrayLayerCircularStaticPool getInstance()
    {
        return WeaponLayerArrayLayerCircularStaticPool.instance;
    }
    

    void init_()
    {
        for (int index = 0; index < this.MAX; index++) {
            this.WEAPONLAYER_ARRAY[index] = new WeaponLayer[](1);
            this.TWO_WEAPONLAYER_ARRAY[index] = new WeaponLayer[](2);
            this.THREE_WEAPONLAYER_ARRAY[index] = new WeaponLayer[](3);
        }
        this.WEAPONLAYER_ARRAY = WEAPONLAYER_ARRAY;
        this.TWO_WEAPONLAYER_ARRAY = TWO_WEAPONLAYER_ARRAY;
        this.THREE_WEAPONLAYER_ARRAY = THREE_WEAPONLAYER_ARRAY;
    }
    

    private WeaponLayer[][] getWeaponLayerArrays(int size)
    {
        if (size == 1) {
            return this.WEAPONLAYER_ARRAY;
        } else if (size == 2) {
            return this.TWO_WEAPONLAYER_ARRAY;
        } else if (size == 3) {
            return this.THREE_WEAPONLAYER_ARRAY;
        }
        throw jthrowable(new JRuntimeException());
    }
    

    WeaponLayer[] getInstanceArray(int size)
    {
        WeaponLayer[] weaponLayerArray = this.getWeaponLayerArrays(size)[this.circularIndexUtil.getIndex()];
        this.circularIndexUtil.next();
        return weaponLayerArray;
    }
}

