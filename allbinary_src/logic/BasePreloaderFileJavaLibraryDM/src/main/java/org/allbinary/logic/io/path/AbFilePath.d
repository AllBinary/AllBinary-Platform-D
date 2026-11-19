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
module org_allbinary_logic_io_path_AbFilePath;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_io_path_AbPath;
static import org_allbinary_logic_io_path_AbPathData;
static import org_allbinary_logic_io_path_PathUtil;

class AbFilePath : org_allbinary_logic_io_path_AbPath.AbPath
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AbPath = org_allbinary_logic_io_path_AbPath.AbPath;
    alias AbPathData = org_allbinary_logic_io_path_AbPathData.AbPathData;
    alias PathUtil = org_allbinary_logic_io_path_PathUtil.PathUtil;
    

    this(string aPath)
    {
        super(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING);
        AbPathData pathData = AbPathData.getInstance();
        PathUtil abPathUtil = PathUtil.getInstance();
        this.schema = this.getSchema(aPath);
        this.setName(pathData.getNameFromPath(aPath));
        this.setPath(abPathUtil.adjust(this.getPathFromPath(jstr(abPathUtil.removeNameFromPath(aPath)))));
    }
}

