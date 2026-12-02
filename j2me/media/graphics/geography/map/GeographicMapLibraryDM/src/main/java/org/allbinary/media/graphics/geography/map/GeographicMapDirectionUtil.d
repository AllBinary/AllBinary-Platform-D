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
module org_allbinary_media_graphics_geography_map_GeographicMapDirectionUtil;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_direction_Direction;
static import org_allbinary_direction_DirectionFactory;
static import org_allbinary_graphics_CellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;

class GeographicMapDirectionUtil : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias Direction = org_allbinary_direction_Direction.Direction;
    alias DirectionFactory = org_allbinary_direction_DirectionFactory.DirectionFactory;
    alias CellPosition = org_allbinary_graphics_CellPosition.CellPosition;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    private string MESSAGE = "Cell Position should have been cached!!!";
    private string ERROR = "Error: ";
    private string EQUAL = " == ";
    private static __gshared GeographicMapDirectionUtil jcell_instance;
    private static ref GeographicMapDirectionUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GeographicMapDirectionUtil();
}
    

    static GeographicMapDirectionUtil getInstance()
    {
        return GeographicMapDirectionUtil.instance;
    }
    

    this()
    {
    }
    

    Direction getDirectionFromCellPositionToAdjacentCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition)
    {
        int fromColumn = fromGeographicMapCellPosition.getColumn();
        int fromRow = fromGeographicMapCellPosition.getRow();
        int goColumn = toGeographicMapCellPosition.getColumn();
        int goRow = toGeographicMapCellPosition.getRow();
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        if (fromColumn - 1 == goColumn) {
            return directionFactory.LEFT;
        } else if (fromColumn + 1 == goColumn) {
            return directionFactory.RIGHT;
        } else if (fromRow - 1 == goRow) {
            return directionFactory.UP;
        } else if (fromRow + 1 == goRow) {
            return directionFactory.DOWN;
        } else if (fromGeographicMapCellPosition is toGeographicMapCellPosition) {
            return directionFactory.NO_DIRECTION;
        } else if (fromRow == goRow && fromColumn == goColumn) {
            throw jthrowable(new JException(this.MESSAGE));
        }
        return directionFactory.NOT_BORDERED_WITH;
    }
    

    Direction getEightDirectionFromCellPositionToAdjacentCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition)
    {
        int fromColumn = fromGeographicMapCellPosition.getColumn();
        int fromRow = fromGeographicMapCellPosition.getRow();
        int goColumn = toGeographicMapCellPosition.getColumn();
        int goRow = toGeographicMapCellPosition.getRow();
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        if (fromRow == goRow) {
            if (fromColumn - 1 == goColumn) {
                return directionFactory.LEFT;
            } else if (fromColumn + 1 == goColumn) {
                return directionFactory.RIGHT;
            }
        } else if (fromRow - 1 == goRow) {
            if (fromColumn == goColumn) {
                return directionFactory.UP;
            }
            if (fromColumn - 1 == goColumn) {
                return directionFactory.UP_LEFT;
            } else if (fromColumn + 1 == goColumn) {
                return directionFactory.UP_RIGHT;
            }
        } else if (fromRow + 1 == goRow) {
            if (fromColumn == goColumn) {
                return directionFactory.DOWN;
            }
            if (fromColumn - 1 == goColumn) {
                return directionFactory.DOWN_LEFT;
            } else if (fromColumn + 1 == goColumn) {
                return directionFactory.DOWN_RIGHT;
            }
        } else if (fromGeographicMapCellPosition is toGeographicMapCellPosition) {
            return directionFactory.NO_DIRECTION;
        } else if (fromRow == goRow && fromColumn == goColumn) {
            throw jthrowable(new JException(this.MESSAGE));
        }
        return directionFactory.NOT_BORDERED_WITH;
    }
    

    Direction getDirectionFromCellPositionToCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition)
    {
        int fromColumn = fromGeographicMapCellPosition.getColumn();
        int fromRow = fromGeographicMapCellPosition.getRow();
        int goColumn = toGeographicMapCellPosition.getColumn();
        int goRow = toGeographicMapCellPosition.getRow();
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        if (fromColumn > goColumn) {
            return directionFactory.LEFT;
        } else if (fromColumn < goColumn) {
            return directionFactory.RIGHT;
        } else if (fromRow > goRow) {
            return directionFactory.UP;
        } else if (fromRow < goRow) {
            return directionFactory.DOWN;
        }
        StringMaker stringMaker = new StringMaker();
        string string_ = jstr(stringMaker.append(CellPosition.toStringCellPosition(fromGeographicMapCellPosition)).append(" == ").append(CellPosition.toStringCellPosition(toGeographicMapCellPosition)));
        stringMaker.delete_(0, stringMaker.length());
        throw jthrowable(new JException(jstr(stringMaker.append("Error: ").append(string_))));
    }
    

    Direction getEightDirectionFromCellPositionToCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition)
    {
        int fromColumn = fromGeographicMapCellPosition.getColumn();
        int fromRow = fromGeographicMapCellPosition.getRow();
        int goColumn = toGeographicMapCellPosition.getColumn();
        int goRow = toGeographicMapCellPosition.getRow();
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        if (fromGeographicMapCellPosition is toGeographicMapCellPosition) {
            return directionFactory.NO_DIRECTION;
        } else if (fromRow == goRow) {
            if (fromColumn > goColumn) {
                return directionFactory.LEFT;
            } else if (fromColumn < goColumn) {
                return directionFactory.RIGHT;
            }
        } else if (fromRow > goRow) {
            if (fromColumn > goColumn) {
                return directionFactory.UP_LEFT;
            } else if (fromColumn < goColumn) {
                return directionFactory.UP_RIGHT;
            } else if (fromColumn == goColumn) {
                return directionFactory.UP;
            }
        } else if (fromRow < goRow) {
            if (fromColumn > goColumn) {
                return directionFactory.DOWN_LEFT;
            } else if (fromColumn < goColumn) {
                return directionFactory.DOWN_RIGHT;
            } else if (fromColumn == goColumn) {
                return directionFactory.DOWN;
            }
        }
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(this.ERROR);
        stringBuffer.append(CellPosition.toStringCellPosition(fromGeographicMapCellPosition));
        stringBuffer.append(this.EQUAL);
        stringBuffer.append(CellPosition.toStringCellPosition(toGeographicMapCellPosition));
        throw jthrowable(new JException(jstr(stringBuffer)));
    }
}

