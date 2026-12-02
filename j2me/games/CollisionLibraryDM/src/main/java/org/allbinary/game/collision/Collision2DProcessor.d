// Generated Code Do Not Modify
module org_allbinary_game_collision_Collision2DProcessor;

import jall;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_game_collision_CollisionProcessor;

class Collision2DProcessor : org_allbinary_game_collision_CollisionProcessor.CollisionProcessor
{
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias CollisionProcessor = org_allbinary_game_collision_CollisionProcessor.CollisionProcessor;
    static if (__traits(hasMember, org_allbinary_game_collision_CollisionProcessor.CollisionProcessor, "isCollision") && __traits(getOverloads, org_allbinary_game_collision_CollisionProcessor.CollisionProcessor, "isCollision").length > 0) alias isCollision = org_allbinary_game_collision_CollisionProcessor.CollisionProcessor.isCollision;
    

    override bool isCollision(AllBinaryLayer myLayer, AllBinaryLayer myLayer2)
    {
        if (myLayer2.getXP() >= myLayer.getX2() || myLayer2.getYP() >= myLayer.getY2() || myLayer2.getX2() <= myLayer.getXP() || myLayer2.getY2() <= myLayer.getYP()) {
            return false;
        } else {
            return true;
        }
        return false;
    }
}

