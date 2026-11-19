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
module org_allbinary_graphics_color_BasicColor;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_graphics_color_BasicColorUtil;

class BasicColor : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BasicColorUtil = org_allbinary_graphics_color_BasicColorUtil.BasicColorUtil;
    private string name;
    private int value;
    private float redComponent = 0;
    private float greenComponent = 0;
    private float blueComponent = 0;
    private float alphaComponent = 0;
    short red;
    short green;
    short blue;
    short alpha;
    

    this(int alphaValue, int value, string name)
    {
        this.name = name;
        int tempValue;
        BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();
        if (basicColorUtil.isAlpha) {
            if (basicColorUtil.ffOpaque) {
                tempValue = alphaValue | value;
            } else {
                tempValue = 0x00000000 | value;
            }
        } else {
            tempValue = value;
        }
        int alphaInt = ((tempValue >> 24) & 255);
        this.alpha = cast(short) (alphaInt);
        this.alphaComponent = (cast(float) (alphaInt)) / 255.0f;
        int redInt = ((tempValue >> 16) & 255);
        this.red = cast(short) (redInt);
        this.redComponent = (cast(float) (redInt)) / 255.0f;
        int greenInt = ((tempValue >> 8) & 255);
        this.green = cast(short) (greenInt);
        this.greenComponent = (cast(float) (greenInt)) / 255.0f;
        int blueInt = ((tempValue) & 255);
        this.blue = cast(short) (blueInt);
        this.blueComponent = (cast(float) (blueInt)) / 255.0f;
        this.value = tempValue;
    }
    

    int intValue()
    {
        return this.value;
    }
    

    int toInt()
    {
        return this.value;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("BasicColor: ");
        stringBuffer.append("Alpha: ");
        stringBuffer.appendshort(this.alpha);
        stringBuffer.append(" Red: ");
        stringBuffer.appendshort(this.red);
        stringBuffer.append(" Green: ");
        stringBuffer.appendshort(this.green);
        stringBuffer.append(" Blue: ");
        stringBuffer.appendshort(this.blue);
        stringBuffer.append(" Value: ");
        stringBuffer.appendint(this.value);
        return jstr(stringBuffer);
    }
    

    string getName()
    {
        return this.name;
    }
    

    float getRedComponent()
    {
        return this.redComponent;
    }
    

    float getGreenComponent()
    {
        return this.greenComponent;
    }
    

    float getBlueComponent()
    {
        return this.blueComponent;
    }
    

    float getAlphaComponent()
    {
        return this.alphaComponent;
    }
}

