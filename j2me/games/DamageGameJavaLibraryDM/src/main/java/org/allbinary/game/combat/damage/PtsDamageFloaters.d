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
module org_allbinary_game_combat_damage_PtsDamageFloaters;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_rand_MyRandomFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorArrayIndexer;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_BasicColorSetUtil;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_java_character_CharArrayFactory;
static import org_allbinary_logic_math_PrimitiveLongUtil;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_game_combat_damage_DamageFloaters;

class PtsDamageFloaters : org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias MyRandomFactory = org_allbinary_game_rand_MyRandomFactory.MyRandomFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorArrayIndexer = org_allbinary_graphics_color_BasicColorArrayIndexer.BasicColorArrayIndexer;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias BasicColorSetUtil = org_allbinary_graphics_color_BasicColorSetUtil.BasicColorSetUtil;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias CharArrayFactory = org_allbinary_logic_java_character_CharArrayFactory.CharArrayFactory;
    alias PrimitiveLongUtil = org_allbinary_logic_math_PrimitiveLongUtil.PrimitiveLongUtil;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias DamageFloaters = org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters;
    BasicColorSetUtil basicSetColorUtil;
    private AllBinaryLayer layerInterface;
    private int[] lastDamage;
    private wchar[][] lastDamageString;
    private int[] lastDamageStringSizeArray;
    private CircularIndexUtil circularIndexUtil;
    private PrimitiveLongUtil primitiveLongUtil;
    private MyRandomFactory myRandomFactory;
    private static __gshared BasicColorArrayIndexer jcell_basicColorArrayIndexer;
    private static ref BasicColorArrayIndexer basicColorArrayIndexer() { jclinit(); return jcell_basicColorArrayIndexer; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_basicColorArrayIndexer = new BasicColorArrayIndexer(jtyped(cast(BasicColor[])[BasicColorFactory.getInstance().WHITE, BasicColorFactory.getInstance().RED, BasicColorFactory.getInstance().YELLOW, BasicColorFactory.getInstance().BLUE]));
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PtsDamageFloaters()
{
    this.basicSetColorUtil = BasicColorSetUtil.getInstance();
    this.lastDamage = new int[](5);
    this.lastDamageString = jnewArray!(wchar[][])(5, 0);
    this.lastDamageStringSizeArray = new int[](5);
    this.circularIndexUtil = CircularIndexUtil.createInstance(5);
    this.myRandomFactory = MyRandomFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters, "add") && __traits(getOverloads, org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters, "add").length > 0) alias add = org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters.add;
    static if (__traits(hasMember, org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters, "paint") && __traits(getOverloads, org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters, "paint").length > 0) alias paint = org_allbinary_game_combat_damage_DamageFloaters.DamageFloaters.paint;
    

    this(AllBinaryLayer layerInterface)
    {
        this.jfields_PtsDamageFloaters();
        this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(100000);
        this.layerInterface = layerInterface;
        wchar[] CHAR_ARRAY = CharArrayFactory.getInstance().getZeroCharArray();
        for (int index = cast(int) this.lastDamageString.length - 1; index >= 0; index--) {
            this.lastDamageString[index] = CHAR_ARRAY;
        }
    }
    

    override void add(int damage)
    {
        int index = this.circularIndexUtil.getIndex();
        this.lastDamage[index] = damage;
        this.lastDamageString[index] = this.primitiveLongUtil.getCharArray(this.lastDamage[index]);
        this.lastDamageStringSizeArray[index] = this.primitiveLongUtil.getCurrentTotalDigits();
        this.circularIndexUtil.next();
    }
    

    override void paint(Graphics graphics)
    {
        ViewPositionBase viewPosition = this.layerInterface.getViewPosition();
        int x = viewPosition.getX();
        int y = viewPosition.getY();
        for (int index = cast(int) this.lastDamage.length - 1; index >= 0; index--) {
            if (this.lastDamage[index] != 0) {
                int delta = 10 * (index + 2);
                this.basicSetColorUtil.setBasicColorP(graphics, PtsDamageFloaters.basicColorArrayIndexer.get());
                graphics.drawChars(this.lastDamageString[index], 0, this.lastDamageStringSizeArray[index], x - this.myRandomFactory.getNextInt(delta), y - delta, 0);
                PtsDamageFloaters.basicColorArrayIndexer.next();
            }
            this.lastDamage[index] = 0;
        }
    }
}

