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
module org_allbinary_graphics_color_SmallBasicColorCacheFactory;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;

class SmallBasicColorCacheFactory : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    private int SIZE = 255;
    private int[] INDEX_TO_COLOR;
    private BasicColor[] BASIC_COLOR_ARRAY;
    private int colorIndex = 0;
    private static __gshared SmallBasicColorCacheFactory jcell_instance;
    private static ref SmallBasicColorCacheFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new SmallBasicColorCacheFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SmallBasicColorCacheFactory()
{
    this.INDEX_TO_COLOR = new int[](this.SIZE);
    this.BASIC_COLOR_ARRAY = new BasicColor[](this.SIZE);
}
    

    static SmallBasicColorCacheFactory getInstance()
    {
        return SmallBasicColorCacheFactory.instance;
    }
    

    this()
    {
        this.jfields_SmallBasicColorCacheFactory();
    }
    

    void add(BasicColor basicDefaultColor)
    {
        this.BASIC_COLOR_ARRAY[this.colorIndex] = basicDefaultColor;
        this.INDEX_TO_COLOR[this.colorIndex] = basicDefaultColor.intValue();
        this.colorIndex++;
    }
    

    BasicColor getAndOrCreate(int colorAsInt)
    {
        BasicColor basicColor;
        for (int index = 0; index < this.SIZE; index++) {
            if (this.INDEX_TO_COLOR[index] == colorAsInt) {
                return this.BASIC_COLOR_ARRAY[index];
            }
        }
        int ALPHA_MASK = cast(int) 0xFF000000;
        basicColor = BasicColorFactory.getInstance().createInstanceAN(colorAsInt & ALPHA_MASK, colorAsInt & 0x00FFFFFF, StringUtil.getInstance().EMPTY_STRING);
        this.add(basicColor);
        return basicColor;
    }
}

