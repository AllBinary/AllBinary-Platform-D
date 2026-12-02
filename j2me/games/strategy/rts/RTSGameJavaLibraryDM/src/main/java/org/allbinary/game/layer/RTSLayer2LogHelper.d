/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_game_layer_RTSLayer2LogHelper;

import jall;
static import org_allbinary_game_layer_PathFindingLayerInterface;

class RTSLayer2LogHelper : JObjectBase
{
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    private static __gshared RTSLayer2LogHelper jcell_instance;
    private static ref RTSLayer2LogHelper instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new RTSLayer2LogHelper();
}
    

    static RTSLayer2LogHelper getInstance()
    {
        return RTSLayer2LogHelper.instance;
    }
    

    void steeringUp(PathFindingLayerInterface pathFindingLayerInterface)
    {
    }
    

    void steeringFireOrStop(PathFindingLayerInterface pathFindingLayerInterface)
    {
    }
    

    void buildingAbove(PathFindingLayerInterface pathFindingLayerInterface)
    {
    }
    

    void buildingChaseLeft(PathFindingLayerInterface pathFindingLayerInterface, int angle)
    {
    }
    

    void buildingChaseRight(PathFindingLayerInterface pathFindingLayerInterface, int angle)
    {
    }
    

    void buildingDown(PathFindingLayerInterface pathFindingLayerInterface)
    {
    }
    

    void buildingChaseDown(PathFindingLayerInterface pathFindingLayerInterface, int angle)
    {
    }
    

    void buildingChaseUp(PathFindingLayerInterface pathFindingLayerInterface, int angle)
    {
    }
    

    void buildingLeft()
    {
    }
    

    void buildingRight()
    {
    }
}

