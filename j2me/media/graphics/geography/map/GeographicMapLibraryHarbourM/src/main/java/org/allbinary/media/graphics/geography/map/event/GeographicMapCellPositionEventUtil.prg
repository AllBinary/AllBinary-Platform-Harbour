// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.event
#include "hbclass.ch"

CREATE CLASS GeographicMapCellPositionEventUtil INHERIT JObject
   VAR f_geographicMapCellPositionEvent
   VAR f_geographicMapCellPositionEventHandler
   MESSAGE initFields_GeographicMapCellPosi_198962c75d METHOD jm1()
   MESSAGE jinit_GeographicMapCellPositionEventUtil_1 METHOD jm2(l_anyType)
   METHOD update_1(l_geographicMapCellPositionTracking)
   METHOD remove_1(l_geographicMapCellPositionTracking)
ENDCLASS

CREATE CLASS GeographicMapCellPositionEventUtil_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapCellPositionEventUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellPositionEventUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellPositionEventUtil_jstatics
   RETURN Self

METHOD jm1() CLASS GeographicMapCellPositionEventUtil
   GeographicMapCellPositionEventUtil_jcls()
    ::f_geographicMapCellPositionEventHandler := GeographicMapCellPositionEventHandler_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_anyType) CLASS GeographicMapCellPositionEventUtil
   ::JObject:jinit_JObject_0()
   ::initFields_GeographicMapCellPosi_198962c75d()
        Self:f_geographicMapCellPositionEvent := GeographicMapCellPositionEvent():jinit_GeographicMapCellPositionEvent_2( l_anyType, CellPositionFactory_jcls():getInstance_0():f_NONE )
   RETURN Self

    
METHOD update_1(l_geographicMapCellPositionTracking) CLASS GeographicMapCellPositionEventUtil
        Self:f_geographicMapCellPositionEvent:setGeographicMapCellPosition_1( l_geographicMapCellPositionTracking:getCurrentGeographicMapCellPosition_0() )
        Self:f_geographicMapCellPositionEventHandler:fireEvent_1( Self:f_geographicMapCellPositionEvent )
    RETURN NIL

    
METHOD remove_1(l_geographicMapCellPositionTracking) CLASS GeographicMapCellPositionEventUtil
        Self:f_geographicMapCellPositionEvent:setGeographicMapCellPosition_1( l_geographicMapCellPositionTracking:getCurrentGeographicMapCellPosition_0() )
        Self:f_geographicMapCellPositionEventHandler:fireRemoveEvent_1( Self:f_geographicMapCellPositionEvent )
    RETURN NIL



