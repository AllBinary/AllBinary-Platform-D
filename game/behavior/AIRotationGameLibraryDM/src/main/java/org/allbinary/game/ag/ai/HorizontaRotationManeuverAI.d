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
module org_allbinary_game_ag_ai_HorizontaRotationManeuverAI;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_ai_ArtificialIntelligence;
static import org_allbinary_ai_ArtificialIntelligenceTransitionInterface;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_RotationAnimationInterface;
static import org_allbinary_animation_RotationAnimationInterfaceCompositeInterface;
static import org_allbinary_game_ai_BasicAI;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_game_physics_velocity_BasicVelocityProperties;
static import org_allbinary_game_physics_velocity_VelocityInterface;
static import org_allbinary_game_physics_velocity_VelocityInterfaceCompositeInterface;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_math_AngleIncrementInfo;
static import org_allbinary_util_CircularIndexUtil;

class HorizontaRotationManeuverAI : org_allbinary_game_ai_BasicAI.BasicAI, org_allbinary_ai_ArtificialIntelligenceTransitionInterface.ArtificialIntelligenceTransitionInterface
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias ArtificialIntelligence = org_allbinary_ai_ArtificialIntelligence.ArtificialIntelligence;
    alias ArtificialIntelligenceTransitionInterface = org_allbinary_ai_ArtificialIntelligenceTransitionInterface.ArtificialIntelligenceTransitionInterface;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias RotationAnimationInterface = org_allbinary_animation_RotationAnimationInterface.RotationAnimationInterface;
    alias RotationAnimationInterfaceCompositeInterface = org_allbinary_animation_RotationAnimationInterfaceCompositeInterface.RotationAnimationInterfaceCompositeInterface;
    alias BasicAI = org_allbinary_game_ai_BasicAI.BasicAI;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias BasicVelocityProperties = org_allbinary_game_physics_velocity_BasicVelocityProperties.BasicVelocityProperties;
    alias VelocityInterface = org_allbinary_game_physics_velocity_VelocityInterface.VelocityInterface;
    alias VelocityInterfaceCompositeInterface = org_allbinary_game_physics_velocity_VelocityInterfaceCompositeInterface.VelocityInterfaceCompositeInterface;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias AngleIncrementInfo = org_allbinary_math_AngleIncrementInfo.AngleIncrementInfo;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    private CircularIndexUtil circularIndexUtil;
    private int currentSpeedDivisor = 5;
    private IndexedAnimation rotationAnimationInterface;
    private BasicVelocityProperties baseVelocityInterface;
    private VelocityInterface velocityInterface;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HorizontaRotationManeuverAI()
{
    this.circularIndexUtil = CircularIndexUtil.createInstanceAt(10, Integer.MAX_VALUE);
}
    static if (__traits(hasMember, org_allbinary_game_ai_BasicAI.BasicAI, "processAI") && __traits(getOverloads, org_allbinary_game_ai_BasicAI.BasicAI, "processAI").length > 0) alias processAI = org_allbinary_game_ai_BasicAI.BasicAI.processAI;
    static if (__traits(hasMember, org_allbinary_game_ai_BasicAI.BasicAI, "getId") && __traits(getOverloads, org_allbinary_game_ai_BasicAI.BasicAI, "getId").length > 0) alias getId = org_allbinary_game_ai_BasicAI.BasicAI.getId;
    

    this(AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        super(ownerLayerInterface, gameInput);
        this.jfields_HorizontaRotationManeuverAI();
        RotationAnimationInterfaceCompositeInterface rotationAnimationInterfaceCompositeInterface = jcast!(RotationAnimationInterfaceCompositeInterface)(this.getOwnerLayerInterface());
        this.rotationAnimationInterface = rotationAnimationInterfaceCompositeInterface.getRotationAnimationInterface();
        VelocityInterfaceCompositeInterface velocityInterfaceCompositeInterface = jcast!(VelocityInterfaceCompositeInterface)(this.getOwnerLayerInterface());
        this.baseVelocityInterface = velocityInterfaceCompositeInterface.getVelocityProperties();
        this.velocityInterface = jcast!(VelocityInterface)(this.baseVelocityInterface);
        RotationAnimationInterface rotationAnimationInterface = jcast!(RotationAnimationInterface)(this.rotationAnimationInterface);
        AngleIncrementInfo angleIncrementInfo = rotationAnimationInterface.getAngleInfoP().getAngleIncrementInfo();
        rotationAnimationInterfaceCompositeInterface.setFrame(angleIncrementInfo.RIGHT_FRAME.intValue());
    }
    

    void transition()
    {
        RotationAnimationInterface rotationAnimationInterface = jcast!(RotationAnimationInterface)(this.rotationAnimationInterface);
        AngleIncrementInfo angleIncrementInfo = rotationAnimationInterface.getAngleInfoP().getAngleIncrementInfo();
        RotationAnimationInterfaceCompositeInterface rotationAnimationInterfaceCompositeInterface = jcast!(RotationAnimationInterfaceCompositeInterface)(this.getOwnerLayerInterface());
        rotationAnimationInterfaceCompositeInterface.setFrame(angleIncrementInfo.RIGHT_FRAME.intValue());
        AllBinaryLayer allbinaryLayer = this.getOwnerLayerInterface();
        allbinaryLayer.setPosition(allbinaryLayer.getXP(), 1, allbinaryLayer.getZP());
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
        RotationAnimationInterface rotationAnimationInterface = (jcast!(RotationAnimationInterface)(this.rotationAnimationInterface));
        AngleIncrementInfo angleIncrementInfo = rotationAnimationInterface.getAngleInfoP().getAngleIncrementInfo();
        int frame = this.rotationAnimationInterface.getFrame();
        AllBinaryLayer ownerLayerInterface = this.getOwnerLayerInterface();
        if (ownerLayerInterface.getXP() - ownerLayerInterface.getWidth() <= 0 && frame == angleIncrementInfo.LEFT_FRAME.intValue()) {
            this.reverse();
            this.drop();
        }
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        if (ownerLayerInterface.getX2() + ownerLayerInterface.getWidth() > displayInfo.getLastWidth() && frame == angleIncrementInfo.RIGHT_FRAME.intValue()) {
            this.reverse();
            this.accelerate();
            this.drop();
        }
        int index = this.circularIndexUtil.getIndex();
        if (index % this.currentSpeedDivisor == 0 && index % 2 == 0) {
            super.processKeyAI(Canvas.UP);
            this.velocityInterface.limitMaxXYVelocity(this.velocityInterface.getMaxForwardVelocity() / this.currentSpeedDivisor);
        }
        this.circularIndexUtil.next();
        if (frame == angleIncrementInfo.LEFT_FRAME.intValue()) {
            super.processKeyAI(Canvas.KEY_NUM0);
        } else if (frame == angleIncrementInfo.RIGHT_FRAME.intValue()) {
            super.processKeyAI(Canvas.KEY_POUND);
        }
    }
    

    void reverse()
    {
        RotationAnimationInterface rotationAnimationInterface = jcast!(RotationAnimationInterface)(this.rotationAnimationInterface);
        AngleIncrementInfo angleIncrementInfo = rotationAnimationInterface.getAngleInfoP().getAngleIncrementInfo();
        int frame = this.rotationAnimationInterface.getFrame();
        if (frame == angleIncrementInfo.LEFT_FRAME.intValue()) {
            RotationAnimationInterfaceCompositeInterface rotationAnimationInterfaceCompositeInterface = jcast!(RotationAnimationInterfaceCompositeInterface)(this.getOwnerLayerInterface());
            rotationAnimationInterfaceCompositeInterface.setFrame(angleIncrementInfo.RIGHT_FRAME.intValue());
            this.baseVelocityInterface.zero();
        } else if (frame == angleIncrementInfo.RIGHT_FRAME.intValue()) {
            RotationAnimationInterfaceCompositeInterface rotationAnimationInterfaceCompositeInterface = jcast!(RotationAnimationInterfaceCompositeInterface)(this.getOwnerLayerInterface());
            rotationAnimationInterfaceCompositeInterface.setFrame(angleIncrementInfo.LEFT_FRAME.intValue());
            this.baseVelocityInterface.zero();
        }
    }
    

    private void accelerate()
    {
        if (this.currentSpeedDivisor > 1) {
            this.currentSpeedDivisor--;
        }
    }
    

    private void drop()
    {
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        AllBinaryLayer ownerLayerInterface = this.getOwnerLayerInterface();
        int y = ownerLayerInterface.getYP();
        if (ownerLayerInterface.getY2() + ownerLayerInterface.getHeight() > displayInfo.getLastHeight()) {
            y = 0;
        } else {
            y += ownerLayerInterface.getHeight() + 1;
        }
        ownerLayerInterface.setPosition(ownerLayerInterface.getXP(), y, ownerLayerInterface.getZP());
    }
    

    override int getId()
    {
        return ArtificialIntelligence.AI_ID;
    }
}

