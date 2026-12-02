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
module org_allbinary_game_ag_ai_scroller_FlockingAI;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_ai_BasicAI;
static import org_allbinary_game_identification_BasicGroupFactory;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_game_layer_identification_GroupLayerManagerListener;
static import org_allbinary_game_layer_weapon_WeaponLayer;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_math_MathUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_ag_ai_scroller_BasePatrolAI;

class FlockingAI : org_allbinary_game_ai_BasicAI.BasicAI
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias BasicAI = org_allbinary_game_ai_BasicAI.BasicAI;
    alias BasicGroupFactory = org_allbinary_game_identification_BasicGroupFactory.BasicGroupFactory;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias GroupLayerManagerListener = org_allbinary_game_layer_identification_GroupLayerManagerListener.GroupLayerManagerListener;
    alias WeaponLayer = org_allbinary_game_layer_weapon_WeaponLayer.WeaponLayer;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias MathUtil = org_allbinary_logic_math_MathUtil.MathUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasePatrolAI = org_allbinary_game_ag_ai_scroller_BasePatrolAI.BasePatrolAI;
    private int allowedDistance;
    static if (__traits(hasMember, org_allbinary_game_ai_BasicAI.BasicAI, "processAI") && __traits(getOverloads, org_allbinary_game_ai_BasicAI.BasicAI, "processAI").length > 0) alias processAI = org_allbinary_game_ai_BasicAI.BasicAI.processAI;
    

    this(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        super(ownerLayerInterface, gameInput);
        Integer allowedDistance = jcast!(Integer)(hashtable.get(BasePatrolAI.MAX_DISTANCE));
        this.allowedDistance = allowedDistance.intValue();
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
        int maxDistance = 0;
        AllBinaryLayer farAllbinaryLayer = AllBinaryLayer.NULL_ALLBINARY_LAYER;
        GroupLayerManagerListener groupLayerManagerListener = GroupLayerManagerListener.getInstance();
        BasicArrayList list = groupLayerManagerListener.getList(BasicGroupFactory.getInstance().ENEMY);
        int size = list.size();
        AllBinaryLayer allBinaryLayer;
        AllBinaryLayer ownerLayerInterface;
        for (int index = 0; index < size; index++) {
            allBinaryLayer = jcast!(AllBinaryLayer)(list.get(index));
            if (allBinaryLayer.getType() != WeaponLayer.getStaticType()) {
                int distance = this.getXYDistance(allBinaryLayer);
                if (distance > maxDistance) {
                    maxDistance = distance;
                    farAllbinaryLayer = allBinaryLayer;
                    if (distance > this.allowedDistance) {
                        break;
                    }
                }
            }
        }
        if (maxDistance > this.allowedDistance) {
            if (farAllbinaryLayer !is AllBinaryLayer.NULL_ALLBINARY_LAYER) {
                ownerLayerInterface = this.getOwnerLayerInterface();
                if (farAllbinaryLayer.getXP() < ownerLayerInterface.getXP()) {
                    this.processKeyAI(Canvas.LEFT);
                } else if (farAllbinaryLayer.getXP() > ownerLayerInterface.getXP()) {
                    this.processKeyAI(Canvas.RIGHT);
                } else if (farAllbinaryLayer.getYP() > ownerLayerInterface.getYP()) {
                    this.processKeyAI(Canvas.UP);
                } else if (farAllbinaryLayer.getYP() < ownerLayerInterface.getYP()) {
                    this.processKeyAI(Canvas.DOWN);
                }
            }
        }
    }
    

    private int getXYDistance(AllBinaryLayer allBinaryLayer)
    {
        AllBinaryLayer ownerLayerInterface = this.getOwnerLayerInterface();
        int xTotalDistance = (allBinaryLayer.getXP() + allBinaryLayer.getHalfWidth()) - (ownerLayerInterface.getXP() + ownerLayerInterface.getHalfWidth());
        int yTotalDistance = (allBinaryLayer.getYP() + allBinaryLayer.getHalfHeight()) - (ownerLayerInterface.getYP() + ownerLayerInterface.getHalfHeight());
        MathUtil mathUtil = MathUtil.getInstance();
        int totalDistance = mathUtil.abs(xTotalDistance) + mathUtil.abs(yTotalDistance);
        return totalDistance;
    }
}

