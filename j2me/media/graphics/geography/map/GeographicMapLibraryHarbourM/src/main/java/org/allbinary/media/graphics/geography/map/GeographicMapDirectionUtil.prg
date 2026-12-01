// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS GeographicMapDirectionUtil INHERIT JObject
   VAR f_MESSAGE
   VAR f_ERROR
   VAR f_EQUAL
   MESSAGE initFields_GeographicMapDirectionUtil METHOD jm1()
   METHOD jinit_GeographicMapDirectionUtil_0()
   MESSAGE getDirectionFromCellPositionToAd_ccbf9125be METHOD jm2(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition)
   MESSAGE getEightDirectionFromCellPositio_a0dc12a8f1 METHOD jm3(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition)
   MESSAGE getDirectionFromCellPositionToCellPosition_2 METHOD jm4(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition)
   MESSAGE getEightDirectionFromCellPositio_7b164ef00f METHOD jm5(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition)
ENDCLASS

CREATE CLASS GeographicMapDirectionUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GeographicMapDirectionUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapDirectionUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapDirectionUtil_jstatics
    ::f_instance := GeographicMapDirectionUtil():jinit_GeographicMapDirectionUtil_0()
   RETURN Self

METHOD jm1() CLASS GeographicMapDirectionUtil
   GeographicMapDirectionUtil_jcls()
    ::f_MESSAGE := e"Cell Position should have been cached!!!"
    ::f_ERROR := e"Error: "
    ::f_EQUAL := e" == "
   RETURN Self

    
METHOD getInstance_0() CLASS GeographicMapDirectionUtil_jstatics
        RETURN GeographicMapDirectionUtil_jcls():f_instance

    
METHOD jinit_GeographicMapDirectionUtil_0() CLASS GeographicMapDirectionUtil
   ::JObject:jinit_JObject_0()
   ::initFields_GeographicMapDirectionUtil()
   RETURN Self

    
METHOD jm2(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition) CLASS GeographicMapDirectionUtil
   LOCAL l_fromColumn, l_fromRow, l_goColumn, l_goRow, l_directionFactory
        l_fromColumn := l_fromGeographicMapCellPosition:getColumn_0()
        l_fromRow := l_fromGeographicMapCellPosition:getRow_0()
        l_goColumn := l_toGeographicMapCellPosition:getColumn_0()
        l_goRow := l_toGeographicMapCellPosition:getRow_0()
        l_directionFactory := DirectionFactory_jcls():getInstance_0()
        IF ( JR_I32( l_fromColumn - 1 ) == l_goColumn )
            RETURN l_directionFactory:f_LEFT
        ELSEIF ( JR_I32( l_fromColumn + 1 ) == l_goColumn )
            RETURN l_directionFactory:f_RIGHT
        ELSEIF ( JR_I32( l_fromRow - 1 ) == l_goRow )
            RETURN l_directionFactory:f_UP
        ELSEIF ( JR_I32( l_fromRow + 1 ) == l_goRow )
            RETURN l_directionFactory:f_DOWN
        ELSEIF ( JR_Eq( l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition ) )
            RETURN l_directionFactory:f_NO_DIRECTION
        ELSEIF ( ( l_fromRow == l_goRow ) .AND. ( l_fromColumn == l_goColumn ) )
            Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_MESSAGE ) ) )
        ENDIF
        RETURN l_directionFactory:f_NOT_BORDERED_WITH

    
METHOD jm3(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition) CLASS GeographicMapDirectionUtil
   LOCAL l_fromColumn, l_fromRow, l_goColumn, l_goRow, l_directionFactory
        l_fromColumn := l_fromGeographicMapCellPosition:getColumn_0()
        l_fromRow := l_fromGeographicMapCellPosition:getRow_0()
        l_goColumn := l_toGeographicMapCellPosition:getColumn_0()
        l_goRow := l_toGeographicMapCellPosition:getRow_0()
        l_directionFactory := DirectionFactory_jcls():getInstance_0()
        IF ( l_fromRow == l_goRow )
            IF ( JR_I32( l_fromColumn - 1 ) == l_goColumn )
                RETURN l_directionFactory:f_LEFT
            ELSEIF ( JR_I32( l_fromColumn + 1 ) == l_goColumn )
                RETURN l_directionFactory:f_RIGHT
            ENDIF
        ELSEIF ( JR_I32( l_fromRow - 1 ) == l_goRow )
            IF ( l_fromColumn == l_goColumn )
                RETURN l_directionFactory:f_UP
            ENDIF
            IF ( JR_I32( l_fromColumn - 1 ) == l_goColumn )
                RETURN l_directionFactory:f_UP_LEFT
            ELSEIF ( JR_I32( l_fromColumn + 1 ) == l_goColumn )
                RETURN l_directionFactory:f_UP_RIGHT
            ENDIF
        ELSEIF ( JR_I32( l_fromRow + 1 ) == l_goRow )
            IF ( l_fromColumn == l_goColumn )
                RETURN l_directionFactory:f_DOWN
            ENDIF
            IF ( JR_I32( l_fromColumn - 1 ) == l_goColumn )
                RETURN l_directionFactory:f_DOWN_LEFT
            ELSEIF ( JR_I32( l_fromColumn + 1 ) == l_goColumn )
                RETURN l_directionFactory:f_DOWN_RIGHT
            ENDIF
        ELSEIF ( JR_Eq( l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition ) )
            RETURN l_directionFactory:f_NO_DIRECTION
        ELSEIF ( ( l_fromRow == l_goRow ) .AND. ( l_fromColumn == l_goColumn ) )
            Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_MESSAGE ) ) )
        ENDIF
        RETURN l_directionFactory:f_NOT_BORDERED_WITH

    
METHOD jm4(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition) CLASS GeographicMapDirectionUtil
   LOCAL l_fromColumn, l_fromRow, l_goColumn, l_goRow, l_directionFactory, l_stringMaker, l_string
        l_fromColumn := l_fromGeographicMapCellPosition:getColumn_0()
        l_fromRow := l_fromGeographicMapCellPosition:getRow_0()
        l_goColumn := l_toGeographicMapCellPosition:getColumn_0()
        l_goRow := l_toGeographicMapCellPosition:getRow_0()
        l_directionFactory := DirectionFactory_jcls():getInstance_0()
        IF ( l_fromColumn > l_goColumn )
            RETURN l_directionFactory:f_LEFT
        ELSEIF ( l_fromColumn < l_goColumn )
            RETURN l_directionFactory:f_RIGHT
        ELSEIF ( l_fromRow > l_goRow )
            RETURN l_directionFactory:f_UP
        ELSEIF ( l_fromRow < l_goRow )
            RETURN l_directionFactory:f_DOWN
        ENDIF
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        l_string := l_stringMaker:append_1( CellPosition_jcls():toStringCellPosition_1( l_fromGeographicMapCellPosition ) ):append_1( e" == " ):append_1( CellPosition_jcls():toStringCellPosition_1( l_toGeographicMapCellPosition ) ):toString_0()
        l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
        Break( JR_Throwable( Exception():jinit_Exception_1( l_stringMaker:append_1( e"Error: " ):append_1( l_string ):toString_0() ) ) )

    
METHOD jm5(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition) CLASS GeographicMapDirectionUtil
   LOCAL l_fromColumn, l_fromRow, l_goColumn, l_goRow, l_directionFactory, l_stringBuffer
        l_fromColumn := l_fromGeographicMapCellPosition:getColumn_0()
        l_fromRow := l_fromGeographicMapCellPosition:getRow_0()
        l_goColumn := l_toGeographicMapCellPosition:getColumn_0()
        l_goRow := l_toGeographicMapCellPosition:getRow_0()
        l_directionFactory := DirectionFactory_jcls():getInstance_0()
        IF ( JR_Eq( l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition ) )
            RETURN l_directionFactory:f_NO_DIRECTION
        ELSEIF ( l_fromRow == l_goRow )
            IF ( l_fromColumn > l_goColumn )
                RETURN l_directionFactory:f_LEFT
            ELSEIF ( l_fromColumn < l_goColumn )
                RETURN l_directionFactory:f_RIGHT
            ENDIF
        ELSEIF ( l_fromRow > l_goRow )
            IF ( l_fromColumn > l_goColumn )
                RETURN l_directionFactory:f_UP_LEFT
            ELSEIF ( l_fromColumn < l_goColumn )
                RETURN l_directionFactory:f_UP_RIGHT
            ELSEIF ( l_fromColumn == l_goColumn )
                RETURN l_directionFactory:f_UP
            ENDIF
        ELSEIF ( l_fromRow < l_goRow )
            IF ( l_fromColumn > l_goColumn )
                RETURN l_directionFactory:f_DOWN_LEFT
            ELSEIF ( l_fromColumn < l_goColumn )
                RETURN l_directionFactory:f_DOWN_RIGHT
            ELSEIF ( l_fromColumn == l_goColumn )
                RETURN l_directionFactory:f_DOWN
            ENDIF
        ENDIF
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_ERROR )
        l_stringBuffer:append_1( CellPosition_jcls():toStringCellPosition_1( l_fromGeographicMapCellPosition ) )
        l_stringBuffer:append_1( Self:f_EQUAL )
        l_stringBuffer:append_1( CellPosition_jcls():toStringCellPosition_1( l_toGeographicMapCellPosition ) )
        Break( JR_Throwable( Exception():jinit_Exception_1( l_stringBuffer:toString_0() ) ) )



