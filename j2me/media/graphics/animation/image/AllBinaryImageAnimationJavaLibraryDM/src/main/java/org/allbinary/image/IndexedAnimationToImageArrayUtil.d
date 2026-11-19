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
module org_allbinary_image_IndexedAnimationToImageArrayUtil;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_image_AnimationFrameToImageUtil;

class IndexedAnimationToImageArrayUtil : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias AnimationFrameToImageUtil = org_allbinary_image_AnimationFrameToImageUtil.AnimationFrameToImageUtil;
    

    static Image[] getInstance(int width, int height, IndexedAnimation sequentialAnimationInterface)
    {
        int size = sequentialAnimationInterface.getAnimationSize();
        Image[] imageArray = new Image[](size);
        for (int index = 0; index < size; index++) {
            sequentialAnimationInterface.setFrame(index);
            imageArray[index] = AnimationFrameToImageUtil.getInstance().getInstanceWH(width, height, sequentialAnimationInterface);
        }
        return imageArray;
    }
}

