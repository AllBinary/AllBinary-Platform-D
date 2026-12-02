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
module org_allbinary_game_ag_layer_weapon_mine_MineWeaponResources;

import jall;
static import org_allbinary_game_layer_resources_BasicGameResources;
static import org_allbinary_logic_NullUtil;

class MineWeaponResources : org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources
{
    alias BasicGameResources = org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    string DROP_TEXT_RESOURCE = "/mine_drop_text_20_by_20.png";
    string DROP_RESOURCE = "/mine_drop_20_by_20.png";
    string DROP_ICON_RESOURCE = "/mine_drop_icon_20_by_20.png";
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}
    

    static MineWeaponResources getInstance()
    {
        if (MineWeaponResources.instance is NullUtil.getInstance().NULL_OBJECT) {
            MineWeaponResources.instance = new MineWeaponResources();
        }
        return jcast!(MineWeaponResources)(MineWeaponResources.instance);
    }
    

    this()
    {
        string ROOT = "/mine";
        string SMALL = "_20_by_20.png";
        string MEDIUM = SMALL;
        string SIZE_FOUR = SMALL;
        string SIZE_FIVE = SMALL;
        string SIZE_SIX = SMALL;
        string[] SIZE = jtyped(cast(string[])[SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX]);
        super.init_(ROOT, SIZE);
    }
}

