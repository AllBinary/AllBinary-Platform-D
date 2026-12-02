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
module org_allbinary_game_ag_ai_LurchRotationAI;

import jall;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_RotationAnimationInterface;
static import org_allbinary_animation_RotationAnimationInterfaceCompositeInterface;
static import org_allbinary_game_ag_ai_tactical_LurchAI;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_math_AngleIncrementInfo;

class LurchRotationAI : org_allbinary_game_ag_ai_tactical_LurchAI.LurchAI
{
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias RotationAnimationInterface = org_allbinary_animation_RotationAnimationInterface.RotationAnimationInterface;
    alias RotationAnimationInterfaceCompositeInterface = org_allbinary_animation_RotationAnimationInterfaceCompositeInterface.RotationAnimationInterfaceCompositeInterface;
    alias LurchAI = org_allbinary_game_ag_ai_tactical_LurchAI.LurchAI;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AngleIncrementInfo = org_allbinary_math_AngleIncrementInfo.AngleIncrementInfo;
    private IndexedAnimation rotationAnimationInterface;
    static if (__traits(hasMember, org_allbinary_game_ag_ai_tactical_LurchAI.LurchAI, "reverse") && __traits(getOverloads, org_allbinary_game_ag_ai_tactical_LurchAI.LurchAI, "reverse").length > 0) alias reverse = org_allbinary_game_ag_ai_tactical_LurchAI.LurchAI.reverse;
    

    this(AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        super(ownerLayerInterface, gameInput);
        RotationAnimationInterfaceCompositeInterface rotationAnimationInterfaceCompositeInterface = jcast!(RotationAnimationInterfaceCompositeInterface)(this.getOwnerLayerInterface());
        this.rotationAnimationInterface = rotationAnimationInterfaceCompositeInterface.getRotationAnimationInterface();
        this.update();
    }
    

    override void reverse()
    {
        super.reverse();
        this.update();
    }
    

    private void update()
    {
        if (this.currentRelativeAngle == 0) {
            RotationAnimationInterface rotationAnimationInterface = jcast!(RotationAnimationInterface)(this.rotationAnimationInterface);
            AngleIncrementInfo angleIncrementInfo = rotationAnimationInterface.getAngleInfoP().getAngleIncrementInfo();
            RotationAnimationInterfaceCompositeInterface rotationAnimationInterfaceCompositeInterface = jcast!(RotationAnimationInterfaceCompositeInterface)(this.getOwnerLayerInterface());
            rotationAnimationInterfaceCompositeInterface.setFrame(angleIncrementInfo.RIGHT_FRAME.intValue());
        } else if (this.currentRelativeAngle == 180) {
            RotationAnimationInterface rotationAnimationInterface = jcast!(RotationAnimationInterface)(this.rotationAnimationInterface);
            AngleIncrementInfo angleIncrementInfo = rotationAnimationInterface.getAngleInfoP().getAngleIncrementInfo();
            RotationAnimationInterfaceCompositeInterface rotationAnimationInterfaceCompositeInterface = jcast!(RotationAnimationInterfaceCompositeInterface)(this.getOwnerLayerInterface());
            rotationAnimationInterfaceCompositeInterface.setFrame(angleIncrementInfo.LEFT_FRAME.intValue());
        }
    }
}

