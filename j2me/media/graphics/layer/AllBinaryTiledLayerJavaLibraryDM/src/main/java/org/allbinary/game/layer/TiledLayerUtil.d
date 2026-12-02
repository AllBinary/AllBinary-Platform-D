/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
module org_allbinary_game_layer_TiledLayerUtil;

import jall;
static import org_allbinary_game_layer_AllBinaryTiledLayer;

class TiledLayerUtil : JObjectBase
{
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    private static __gshared TiledLayerUtil jcell_instance;
    private static ref TiledLayerUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new TiledLayerUtil();
}
    

    static TiledLayerUtil getInstance()
    {
        return TiledLayerUtil.instance;
    }
    

    int keepOnBorderdMapX(AllBinaryTiledLayer terrainTiledLayer, int x, int width, int mapBorderBufferWidth)
    {
        int newX = x;
        int maxRight = terrainTiledLayer.getWidth() - width - mapBorderBufferWidth;
        if (x + width > maxRight) {
            newX = maxRight;
        }
        if (x < mapBorderBufferWidth) {
            newX = mapBorderBufferWidth;
        }
        return newX;
    }
    

    int keepOnBorderdMapY(AllBinaryTiledLayer terrainTiledLayer, int y, int height, int mapBorderBufferHeight)
    {
        int newY = y;
        int maxBottom = terrainTiledLayer.getHeight() - height - mapBorderBufferHeight;
        if (y + height > maxBottom) {
            newY = maxBottom;
        }
        if (y < mapBorderBufferHeight) {
            newY = mapBorderBufferHeight;
        }
        return newY;
    }
    

    int keepOnMapX(AllBinaryTiledLayer terrainTiledLayer, int x, int width)
    {
        int newX = x;
        int maxRight = terrainTiledLayer.getWidth() - width;
        if (x >= maxRight) {
            newX = maxRight;
        }
        if (x < 0) {
            newX = 0;
        }
        return newX;
    }
    

    int keepOnMapY(AllBinaryTiledLayer terrainTiledLayer, int y, int height)
    {
        int newY = y;
        int maxBottom = terrainTiledLayer.getHeight() - height;
        if (y >= maxBottom) {
            newY = maxBottom;
        }
        if (y < 0) {
            newY = 0;
        }
        return newY;
    }
}

