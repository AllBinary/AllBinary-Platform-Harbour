// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.event
#include "hbclass.ch"

CREATE CLASS GeographicMapCellPositionEvent INHERIT AllBinaryEventObject
   VAR f_geographicMapCellPosition
   MESSAGE initFields_GeographicMapCellPositionEvent METHOD jm1()
   MESSAGE jinit_GeographicMapCellPositionEvent_2 METHOD jm2(l_anyType, l_geographicMapCellPosition)
   METHOD init_1(l_anyType)
   METHOD setGeographicMapCellPosition_1(l_geographicMapCellPosition)
   METHOD getGeographicMapCellPosition_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS GeographicMapCellPositionEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapCellPositionEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellPositionEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellPositionEvent_jstatics
   RETURN Self

METHOD jm1() CLASS GeographicMapCellPositionEvent
   GeographicMapCellPositionEvent_jcls()
    ::f_geographicMapCellPosition := CellPositionFactory_jcls():getInstance_0():f_NONE
   RETURN Self

    
METHOD jm2(l_anyType, l_geographicMapCellPosition) CLASS GeographicMapCellPositionEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_anyType )
        ::initFields_GeographicMapCellPositionEvent()
        Self:f_geographicMapCellPosition := l_geographicMapCellPosition
   RETURN Self

    
METHOD init_1(l_anyType) CLASS GeographicMapCellPositionEvent
        ::setSource_1( l_anyType )
    RETURN NIL

    
METHOD setGeographicMapCellPosition_1(l_geographicMapCellPosition) CLASS GeographicMapCellPositionEvent
        Self:f_geographicMapCellPosition := l_geographicMapCellPosition
    RETURN NIL

    
METHOD getGeographicMapCellPosition_0() CLASS GeographicMapCellPositionEvent
        RETURN Self:f_geographicMapCellPosition

    
METHOD toString_0() CLASS GeographicMapCellPositionEvent
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"CellPositionEvent: " )
        l_stringBuffer:append_1( e"\nGeographicMapCellPosition: " )
        l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( ::getGeographicMapCellPosition_0() ) )
        RETURN l_stringBuffer:toString_0()



