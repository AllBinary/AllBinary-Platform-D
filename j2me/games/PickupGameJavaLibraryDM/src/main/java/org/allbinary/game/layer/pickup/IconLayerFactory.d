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
module org_allbinary_game_layer_pickup_IconLayerFactory;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_game_layer_pickup_IconLayer;

class IconLayerFactory : JObjectBase
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias IconLayer = org_allbinary_game_layer_pickup_IconLayer.IconLayer;
    

    static IconLayer getInstance(Animation animationInterface, int width, int height)
    {
        return new IconLayer(animationInterface, width, height);
    }
}

