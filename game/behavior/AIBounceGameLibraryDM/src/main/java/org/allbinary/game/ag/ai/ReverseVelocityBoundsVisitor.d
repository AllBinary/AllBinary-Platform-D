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
module org_allbinary_game_ag_ai_ReverseVelocityBoundsVisitor;

import jall;
static import org_allbinary_bounds_BoundsVisitorInterface;
static import org_allbinary_game_physics_velocity_VelocityInterface;
static import org_allbinary_game_physics_velocity_VelocityInterfaceCompositeInterface;
static import org_allbinary_layer_LayerInterface;
static import org_allbinary_logic_communication_log_LogUtil;

class ReverseVelocityBoundsVisitor : JObjectBase, org_allbinary_bounds_BoundsVisitorInterface.BoundsVisitorInterface
{
    alias BoundsVisitorInterface = org_allbinary_bounds_BoundsVisitorInterface.BoundsVisitorInterface;
    alias VelocityInterface = org_allbinary_game_physics_velocity_VelocityInterface.VelocityInterface;
    alias VelocityInterfaceCompositeInterface = org_allbinary_game_physics_velocity_VelocityInterfaceCompositeInterface.VelocityInterfaceCompositeInterface;
    alias LayerInterface = org_allbinary_layer_LayerInterface.LayerInterface;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    LogUtil logUtil;
    VelocityInterface velocityInterface;
    private LayerInterface layerInterface;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ReverseVelocityBoundsVisitor()
{
    this.logUtil = LogUtil.getInstance();
}
    

    this(LayerInterface layerInterface)
    {
        this.jfields_ReverseVelocityBoundsVisitor();
        this.layerInterface = layerInterface;
        VelocityInterfaceCompositeInterface velocityInterfaceCompositeInterface = jcast!(VelocityInterfaceCompositeInterface)(layerInterface);
        this.velocityInterface = jcast!(VelocityInterface)(velocityInterfaceCompositeInterface.getVelocityProperties());
    }
    

    int getX()
    {
        return this.layerInterface.getXP();
    }
    

    int getY()
    {
        return this.layerInterface.getYP();
    }
    

    void minX()
    {
        if (this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled() < 0L) {
            this.velocityInterface.getVelocityXBasicDecimalP().multiplyint(-1);
        }
    }
    

    void maxX()
    {
        if (this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled() > 0L) {
            this.velocityInterface.getVelocityXBasicDecimalP().multiplyint(-1);
        }
    }
    

    void minY()
    {
        if (this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled() < 0L) {
            this.velocityInterface.getVelocityYBasicDecimalP().multiplyint(-1);
        }
    }
    

    void maxY()
    {
        if (this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled() > 0L) {
            this.velocityInterface.getVelocityYBasicDecimalP().multiplyint(-1);
        }
    }
}

