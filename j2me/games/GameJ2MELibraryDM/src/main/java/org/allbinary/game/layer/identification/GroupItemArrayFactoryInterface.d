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
module org_allbinary_game_layer_identification_GroupItemArrayFactoryInterface;

import jall;
static import org_allbinary_game_identification_Group;
static import org_allbinary_graphics_form_item_ABCustomItem;

interface GroupItemArrayFactoryInterface : JObject
{
    alias Group = org_allbinary_game_identification_Group.Group;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    ABCustomItem[] getInstance(Group groupInterface);
}

