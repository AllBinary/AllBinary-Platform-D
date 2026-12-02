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
module org_allbinary_game_input_SelectAdvancedRTSLayerVisitor;

import jall;
static import org_allbinary_game_input_form_AssignWaypointsUtil;
static import org_allbinary_game_layer_AdvancedRTSGameLayer;
static import org_allbinary_game_layer_RTSLayer;
static import org_allbinary_game_layer_building_BuildingLayer;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_game_layer_unit_UnitLayer;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_logic_util_visitor_Visitor;
static import org_allbinary_game_input_SelectedRTSLayersPlayerGameInput;

class SelectAdvancedRTSLayerVisitor : org_allbinary_logic_util_visitor_Visitor.Visitor
{
    alias AssignWaypointsUtil = org_allbinary_game_input_form_AssignWaypointsUtil.AssignWaypointsUtil;
    alias AdvancedRTSGameLayer = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    alias BuildingLayer = org_allbinary_game_layer_building_BuildingLayer.BuildingLayer;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias UnitLayer = org_allbinary_game_layer_unit_UnitLayer.UnitLayer;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    alias SelectedRTSLayersPlayerGameInput = org_allbinary_game_input_SelectedRTSLayersPlayerGameInput.SelectedRTSLayersPlayerGameInput;
    private SelectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput;
    static if (__traits(hasMember, org_allbinary_logic_util_visitor_Visitor.Visitor, "visit") && __traits(getOverloads, org_allbinary_logic_util_visitor_Visitor.Visitor, "visit").length > 0) alias visit = org_allbinary_logic_util_visitor_Visitor.Visitor.visit;
    

    this(SelectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput)
    {
        this.selectedRTSLayersPlayerGameInput = selectedRTSLayersPlayerGameInput;
    }
    

    override JObject visit(JObject anyType)
    {
        CollidableDestroyableDamageableLayer selectedLayer = jcast!(CollidableDestroyableDamageableLayer)(anyType);
        if (selectedLayer !is CollidableDestroyableDamageableLayer.getNullInstance() && selectedLayer.getType() == BuildingLayer.getStaticType()) {
            AdvancedRTSGameLayer rtsGameLayer = jcast!(AdvancedRTSGameLayer)(selectedLayer);
            AssignWaypointsUtil assignWaypointsUtil = AssignWaypointsUtil.getInstance();
            BasicArrayList list = this.selectedRTSLayersPlayerGameInput.getSelectedBasicArrayList();
            RTSLayer currentRTSLayer;
            UnitLayer unitLayer;
            for (int index = list.size() - 1; index >= 0; index--) {
                currentRTSLayer = jcast!(RTSLayer)(list.get(index));
                if (currentRTSLayer.getType() == UnitLayer.getStaticType()) {
                    unitLayer = jcast!(UnitLayer)(currentRTSLayer);
                    unitLayer.setParentLayer(rtsGameLayer);
                    assignWaypointsUtil.set(unitLayer, rtsGameLayer);
                }
            }
        }
        return jboxAny(NullUtil.getInstance().NULL_OBJECT);
    }
}

