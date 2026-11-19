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
module org_allbinary_graphics_form_item_validation_UsernameValidator;

import jall;
static import org_allbinary_graphics_form_item_ABTextFieldItem;
static import org_allbinary_graphics_form_item_validation_TextFieldItemValidator;

class UsernameValidator : org_allbinary_graphics_form_item_validation_TextFieldItemValidator.TextFieldItemValidator
{
    alias ABTextFieldItem = org_allbinary_graphics_form_item_ABTextFieldItem.ABTextFieldItem;
    alias TextFieldItemValidator = org_allbinary_graphics_form_item_validation_TextFieldItemValidator.TextFieldItemValidator;
    

    this(ABTextFieldItem textFieldItem, int min, int max, bool allowOnEmpty)
    {
        super(textFieldItem, min, max, allowOnEmpty);
    }
}

