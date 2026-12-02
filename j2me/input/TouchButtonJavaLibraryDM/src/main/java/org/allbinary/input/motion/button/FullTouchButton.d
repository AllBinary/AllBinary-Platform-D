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
module org_allbinary_input_motion_button_FullTouchButton;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_graphics_CellPosition;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_input_motion_button_TouchButton;
static import org_allbinary_input_motion_button_TouchButtonInput;
static import org_allbinary_input_motion_button_TouchButtonResource;

class FullTouchButton : org_allbinary_input_motion_button_TouchButton.TouchButton
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias FeaturedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory.FeaturedAnimationInterfaceFactoryInterfaceFactory;
    alias CellPosition = org_allbinary_graphics_CellPosition.CellPosition;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias TouchButton = org_allbinary_input_motion_button_TouchButton.TouchButton;
    alias TouchButtonInput = org_allbinary_input_motion_button_TouchButtonInput.TouchButtonInput;
    alias TouchButtonResource = org_allbinary_input_motion_button_TouchButtonResource.TouchButtonResource;
    static if (__traits(hasMember, org_allbinary_input_motion_button_TouchButton.TouchButton, "createButton") && __traits(getOverloads, org_allbinary_input_motion_button_TouchButton.TouchButton, "createButton").length > 0) alias createButton = org_allbinary_input_motion_button_TouchButton.TouchButton.createButton;
    static if (__traits(hasMember, org_allbinary_input_motion_button_TouchButton.TouchButton, "updateRectangle") && __traits(getOverloads, org_allbinary_input_motion_button_TouchButton.TouchButton, "updateRectangle").length > 0) alias updateRectangle = org_allbinary_input_motion_button_TouchButton.TouchButton.updateRectangle;
    

    static FullTouchButton createButton(TouchButtonInput touchButtonInput, TouchButtonResource touchButtonResource, Rectangle rawRectangle, CellPosition cellPosition, int xBorder, int yBorder)
    {
        return new FullTouchButton(touchButtonInput, FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(touchButtonResource.RESOURCE).getInstance(0), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(touchButtonResource.HINT).getInstance(0), rawRectangle, cellPosition, xBorder, yBorder);
    }
    

    this(TouchButtonInput touchButtonInput, Animation animationInterface, Animation hintAnimationInterface, Rectangle rawRectangle, CellPosition cellPosition, int xBorder, int yBorder)
    {
        super(touchButtonInput, animationInterface, hintAnimationInterface, rawRectangle, cellPosition, xBorder, yBorder);
    }
    

    override void updateRectangle()
    {
        try {
            PointFactory pointFactory = PointFactory.getInstance();
            int x = this.rawRectangle.getWidth() * this.cellPositionP.getColumn();
            int y = this.rawRectangle.getHeight() * this.cellPositionP.getRow();
            this.rectangleP = new Rectangle(pointFactory.createXY(x, y), this.rawRectangle.getWidth() + (2 * this.xBorder), this.rawRectangle.getHeight() + (2 * this.yBorder));
            GPoint point = this.rectangleP.getPoint();
            this.animationX = point.getX() + this.xBorder;
            this.animationY = point.getY() + this.yBorder;
            this.hintAnimationY = this.animationY - this.rectangleP.getHeight() >> 1;
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "updateRectangle", e);
        }
    }
}

