// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.event
#include "hbclass.ch"

CREATE CLASS GeographicMapCellPositionEventLi_4a7f3b8d96 INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_GeographicMapCellPositionE_5292f84702 METHOD jm1()
   MESSAGE onGeographicMapCellPositionEvent_1 METHOD jm2(l_geographicMapCellPositionEvent)
   MESSAGE onRemoveGeographicMapCellPositionEvent_1 METHOD jm3(l_geographicMapCellPositionEvent)
ENDCLASS

CREATE CLASS GeographicMapCellPositionEventLi_4a7f3b8d96_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapCellPositionEventLi_4a7f3b8d96_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellPositionEventLi_4a7f3b8d96_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellPositionEventLi_4a7f3b8d96_jstatics
   RETURN Self

METHOD jifaces() CLASS GeographicMapCellPositionEventLi_4a7f3b8d96
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS GeographicMapCellPositionEventLi_4a7f3b8d96
   RETURN Self

    
METHOD jm2(l_geographicMapCellPositionEvent) CLASS GeographicMapCellPositionEventLi_4a7f3b8d96
   Break( JR_AbstractMethod( "onGeographicMapCellPositionEvent" ) )
   RETURN NIL

    
METHOD jm3(l_geographicMapCellPositionEvent) CLASS GeographicMapCellPositionEventLi_4a7f3b8d96
   Break( JR_AbstractMethod( "onRemoveGeographicMapCellPositionEvent" ) )
   RETURN NIL



