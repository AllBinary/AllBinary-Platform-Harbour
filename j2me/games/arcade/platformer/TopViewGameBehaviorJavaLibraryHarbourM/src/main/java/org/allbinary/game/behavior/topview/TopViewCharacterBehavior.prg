// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview
#include "hbclass.ch"

CREATE CLASS TopViewCharacterBehavior INHERIT JObject
   METHOD initFields_TopViewCharacterBehavior()
   METHOD jinit_TopViewCharacterBehavior_0()
   METHOD terrainEvent_6(l_layer, l_direction, l_x, l_y, l_geographicMapInterfaceArray, l_geographicMapCellPosition)
   METHOD terrainMove_4(l_layer, l_geographicMapInterfaceArray, l_x, l_y)
   METHOD hasSolidBlock_2(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray)
ENDCLASS

CREATE CLASS TopViewCharacterBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TopViewCharacterBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TopViewCharacterBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TopViewCharacterBehavior_jstatics
   RETURN Self

METHOD initFields_TopViewCharacterBehavior() CLASS TopViewCharacterBehavior
   TopViewCharacterBehavior_jcls()
   RETURN Self

METHOD jinit_TopViewCharacterBehavior_0() CLASS TopViewCharacterBehavior
   ::JObject:jinit_JObject_0()
   ::initFields_TopViewCharacterBehavior()
   RETURN Self

    
METHOD terrainEvent_6(l_layer, l_direction, l_x, l_y, l_geographicMapInterfaceArray, l_geographicMapCellPosition) CLASS TopViewCharacterBehavior
    RETURN NIL

    
METHOD terrainMove_4(l_layer, l_geographicMapInterfaceArray, l_x, l_y) CLASS TopViewCharacterBehavior
    RETURN NIL

    
METHOD hasSolidBlock_2(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray) CLASS TopViewCharacterBehavior
   LOCAL l_size, l_basicTopViewGeographicMapCellTypeFactory, l_index, jvforN70381
        l_size := Len( l_geographicMapInterfaceArray )
        l_basicTopViewGeographicMapCellTypeFactory := NIL
        l_index := 0
        jvforN70381 := .T.
        DO WHILE IIF( jvforN70381, ( jvforN70381 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_basicTopViewGeographicMapCellTypeFactory := l_geographicMapInterfaceArray[ l_index + 1 ]:getGeographicMapCellTypeFactory_0()
            IF l_basicTopViewGeographicMapCellTypeFactory:f_BLOCK_CELL_TYPE:isType_1( l_geographicMapCellTypeArray[ l_index + 1 ] )
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.



