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
module org_allbinary_game_layer_unit_UnitItemArrayFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_ImageItem;
static import org_allbinary_game_layer_RTSGameStrings;
static import org_allbinary_game_layer_item_LayerInterfaceFactoryImageItem;
static import org_allbinary_game_layer_item_RTSLayerTextAnimation;
static import org_allbinary_game_layer_resources_BasicGameResources;
static import org_allbinary_game_layer_waypoint_FlagGameResources;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_image_GameFeatureImageCacheFactory;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_animation_Animation;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_form_item_CustomItemUtil;
static import org_allbinary_graphics_form_item_ItemArraySingletonFactoryInterface;
static import org_allbinary_image_ImageCache;
static import org_allbinary_layer_LayerInterfaceFactoryInterface;

class UnitItemArrayFactory : JObjectBase, org_allbinary_graphics_form_item_ItemArraySingletonFactoryInterface.ItemArraySingletonFactoryInterface
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias ImageItem = javax_microedition_lcdui_ImageItem.ImageItem;
    alias RTSGameStrings = org_allbinary_game_layer_RTSGameStrings.RTSGameStrings;
    alias LayerInterfaceFactoryImageItem = org_allbinary_game_layer_item_LayerInterfaceFactoryImageItem.LayerInterfaceFactoryImageItem;
    alias RTSLayerTextAnimation = org_allbinary_game_layer_item_RTSLayerTextAnimation.RTSLayerTextAnimation;
    alias BasicGameResources = org_allbinary_game_layer_resources_BasicGameResources.BasicGameResources;
    alias FlagGameResources = org_allbinary_game_layer_waypoint_FlagGameResources.FlagGameResources;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias GameFeatureImageCacheFactory = org_allbinary_image_GameFeatureImageCacheFactory.GameFeatureImageCacheFactory;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias CustomItemUtil = org_allbinary_graphics_form_item_CustomItemUtil.CustomItemUtil;
    alias ItemArraySingletonFactoryInterface = org_allbinary_graphics_form_item_ItemArraySingletonFactoryInterface.ItemArraySingletonFactoryInterface;
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    alias LayerInterfaceFactoryInterface = org_allbinary_layer_LayerInterfaceFactoryInterface.LayerInterfaceFactoryInterface;
    private CommonSeps commonSeps;
    private BasicColor basicColor;
    private BasicGameResources[] resources;
    private static __gshared ABCustomItem[] jcell_ITEMS;
    private static ref ABCustomItem[] ITEMS() { jclinit(); return jcell_ITEMS; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_ITEMS = CustomItemUtil.getInstance().CUSTOM_ITEM_ARRAY;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_UnitItemArrayFactory()
{
    this.commonSeps = CommonSeps.getInstance();
    this.basicColor = BasicColorFactory.getInstance().WHITE;
}
    

    this(BasicGameResources[] resources)
    {
        this.jfields_UnitItemArrayFactory();
        this.resources = resources;
    }
    

    ABCustomItem createFlagItem(FlagGameResources flagResources, LayerInterfaceFactoryInterface layerInterfaceFactoryInterface)
    {
        string name = flagResources.NAME;
        int index = jstring_indexOf(name, this.commonSeps.SPACE);
        if (index >= 0) {
            name = jstring_substring(name, index);
        }
        return this.createNamedFlagItem(flagResources, name, layerInterfaceFactoryInterface);
    }
    

    ABCustomItem createNamedFlagItem(FlagGameResources flagResources, string name, LayerInterfaceFactoryInterface layerInterfaceFactoryInterface)
    {
        ImageCache IMAGE_CACHE = GameFeatureImageCacheFactory.getInstance();
        Image image = IMAGE_CACHE.getWithKey(jbox(flagResources.RESOURCE_ICON));
        ABCustomItem item = new LayerInterfaceFactoryImageItem(name, image, ImageItem.LAYOUT_DEFAULT, flagResources.NAME, this.basicColor, jtyped(cast(Animation[])[new RTSLayerTextAnimation(RTSGameStrings.getInstance().DRAGGABLE, image)]), layerInterfaceFactoryInterface);
        return item;
    }
    

    ABCustomItem[] getItems()
    {
        return UnitItemArrayFactory.ITEMS;
    }
    

    BasicGameResources[] getResources()
    {
        return this.resources;
    }
    

    int indexOf(BasicGameResources basicGameResources)
    {
        for (int index = cast(int) this.resources.length - 1; index >= 0; index--) {
            if (this.resources[index] is basicGameResources) {
                return index;
            }
        }
        return -1;
    }
}

