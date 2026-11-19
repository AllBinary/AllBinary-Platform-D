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
module org_allbinary_game_layer_special_SpecialGameInputProcessor;

import jall;
static import org_allbinary_game_input_GameInputProcessor;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;

class SpecialGameInputProcessor : org_allbinary_game_input_GameInputProcessor.GameInputProcessor
{
    alias GameInputProcessor = org_allbinary_game_input_GameInputProcessor.GameInputProcessor;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer;
    

    this(CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer)
    {
        this.collidableDestroyableDamageableLayer = collidableDestroyableDamageableLayer;
    }
}

