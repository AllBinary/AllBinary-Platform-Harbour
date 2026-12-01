// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview
#include "hbclass.ch"

CREATE CLASS GeographicMapTopViewLayerBehavior INHERIT TopViewGameLayerBehavior
   MESSAGE initFields_GeographicMapTopViewLayerBehavior METHOD jm1()
   MESSAGE jinit_GeographicMapTopViewLayerBehavior_1 METHOD jm2(l_maxGravityActionIndex)
   MESSAGE getGeographicMapCellPositionIfNo_60fa03eab5 METHOD jm3(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y)
   MESSAGE getGeographicMapCellPositionIfNo_02b6ff011f METHOD jm4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer)
   MESSAGE getGeographicMapCellPositionFrom_0e17a4bd97 METHOD jm5(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPositionList, l_velocityProperties, l_layer)
   METHOD gravity_4(l_velocityProperties, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition)
   METHOD left_4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer)
   METHOD move_6(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y)
   METHOD moveAndLand_7(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer, l_x, l_y)
   METHOD right_4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer)
   METHOD hasSolidBlock_2(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray)
   METHOD isOffMap_2(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray)
ENDCLASS

CREATE CLASS GeographicMapTopViewLayerBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapTopViewLayerBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapTopViewLayerBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapTopViewLayerBehavior_jstatics
   RETURN Self

METHOD jm1() CLASS GeographicMapTopViewLayerBehavior
   GeographicMapTopViewLayerBehavior_jcls()
   RETURN Self

    
METHOD jm2(l_maxGravityActionIndex) CLASS GeographicMapTopViewLayerBehavior
        ::TopViewGameLayerBehavior:jinit_TopViewGameLayerBehavior_1( l_maxGravityActionIndex )
        ::initFields_GeographicMapTopViewLayerBehavior()
   RETURN Self

    
METHOD jm3(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y) CLASS GeographicMapTopViewLayerBehavior
        RETURN SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION

    
METHOD jm4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer) CLASS GeographicMapTopViewLayerBehavior
        RETURN SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION

    
METHOD jm5(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPositionList, l_velocityProperties, l_layer) CLASS GeographicMapTopViewLayerBehavior
        RETURN SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION

    
METHOD gravity_4(l_velocityProperties, l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition) CLASS GeographicMapTopViewLayerBehavior
    RETURN NIL

    
METHOD left_4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer) CLASS GeographicMapTopViewLayerBehavior
    RETURN NIL

    
METHOD move_6(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y) CLASS GeographicMapTopViewLayerBehavior
        RETURN .F.

    
METHOD moveAndLand_7(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer, l_x, l_y) CLASS GeographicMapTopViewLayerBehavior
    RETURN NIL

    
METHOD right_4(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer) CLASS GeographicMapTopViewLayerBehavior
    RETURN NIL

    
METHOD hasSolidBlock_2(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray) CLASS GeographicMapTopViewLayerBehavior
   LOCAL l_size, l_basicTopViewGeographicMapCellTypeFactory, l_index, jvforN72570
        l_size := Len( l_geographicMapInterfaceArray )
        l_basicTopViewGeographicMapCellTypeFactory := NIL
        l_index := 0
        jvforN72570 := .T.
        DO WHILE IIF( jvforN72570, ( jvforN72570 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_basicTopViewGeographicMapCellTypeFactory := l_geographicMapInterfaceArray[ l_index + 1 ]:getGeographicMapCellTypeFactory_0()
            IF l_basicTopViewGeographicMapCellTypeFactory:f_BLOCK_CELL_TYPE:isType_1( l_geographicMapCellTypeArray[ l_index + 1 ] )
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.

    
METHOD isOffMap_2(l_geographicMapInterfaceArray, l_geographicMapCellTypeArray) CLASS GeographicMapTopViewLayerBehavior
   LOCAL l_size, l_basicTopViewGeographicMapCellTypeFactory, l_index, jvforN72936
        l_size := Len( l_geographicMapInterfaceArray )
        l_basicTopViewGeographicMapCellTypeFactory := NIL
        l_index := 0
        jvforN72936 := .T.
        DO WHILE IIF( jvforN72936, ( jvforN72936 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_basicTopViewGeographicMapCellTypeFactory := l_geographicMapInterfaceArray[ l_index + 1 ]:getGeographicMapCellTypeFactory_0()
            IF l_basicTopViewGeographicMapCellTypeFactory:f_OFF_MAP_CELL_TYPE:isType_1( l_geographicMapCellTypeArray[ l_index + 1 ] )
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.



