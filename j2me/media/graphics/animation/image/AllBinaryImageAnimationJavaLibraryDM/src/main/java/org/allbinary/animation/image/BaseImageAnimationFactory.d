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
module org_allbinary_animation_image_BaseImageAnimationFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_image_AnimationFactoryImageScaleUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_animation_image_AnimationFactoryInitializationVisitor;

class BaseImageAnimationFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias AnimationFactoryImageScaleUtil = org_allbinary_image_AnimationFactoryImageScaleUtil.AnimationFactoryImageScaleUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias AnimationFactoryInitializationVisitor = org_allbinary_animation_image_AnimationFactoryInitializationVisitor.AnimationFactoryInitializationVisitor;
    AnimationFactoryImageScaleUtil animationFactoryImageScaleUtil;
    private Image image;
    AnimationBehaviorFactory animationBehaviorFactory;
    private int[] sequenceArray;
    AnimationFactoryInitializationVisitor animationFactoryInitializationVisitor;
    ScaleProperties scaleProperties;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BaseImageAnimationFactory()
{
    this.animationFactoryImageScaleUtil = AnimationFactoryImageScaleUtil.getInstance();
    this.scaleProperties = ScaleProperties.instance;
}
    

    static BaseImageAnimationFactory createFactoryBase(Image image, int[] sequenceArray, int width, int height, AnimationBehaviorFactory animationBehaviorFactory)
    {
        return new BaseImageAnimationFactory(image, sequenceArray, width, height, 0, 0, animationBehaviorFactory);
    }
    

    this(Image image, int[] sequenceArray, int width, int height, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
    {
        this.jfields_BaseImageAnimationFactory();
        this.animationFactoryInitializationVisitor = new AnimationFactoryInitializationVisitor();
        this.image = image;
        this.animationFactoryInitializationVisitor.width = width;
        this.animationFactoryInitializationVisitor.height = height;
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.sequenceArray = sequenceArray;
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
    }
    

    Animation getInstance(int instanceId)
    {
        return NullAnimationFactory.getFactoryInstance().getInstance(instanceId);
    }
    

    Image getImage()
    {
        return this.image;
    }
    

    int[] getSequenceArray()
    {
        return this.sequenceArray;
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
        this.scaleProperties = scaleProperties;
        if (this.scaleProperties.shouldScale) {
            this.scaleProperties.scaleWidth = jdoubleToInt((cast(float) (this.animationFactoryInitializationVisitor.width) * this.scaleProperties.scaleX));
            this.scaleProperties.scaleHeight = jdoubleToInt((cast(float) (this.animationFactoryInitializationVisitor.height) * this.scaleProperties.scaleY));
        } else {
        }
    }
    

    AnimationFactoryInitializationVisitor getAnimationFactoryInitializationVisitorP()
    {
        return this.animationFactoryInitializationVisitor;
    }
    

    ScaleProperties getScalePropertiesP()
    {
        return this.scaleProperties;
    }
    

    override string toString()
    {
        CommonSeps commonSeps = CommonSeps.getInstance();
        CommonLabels commonLabels = CommonLabels.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(super.toString());
        stringBuffer.append(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.image.getHeight());
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(jstr(this.animationFactoryInitializationVisitor));
        return jstr(stringBuffer);
    }
}

