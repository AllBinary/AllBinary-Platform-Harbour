// Generated Code Do Not Modify
// package org.allbinary.game.layer.geographic.map
#include "hbclass.ch"

CREATE CLASS LayerCoveringCellPositionsUtil INHERIT JObject
   VAR f_cellPositionsUtil
   MESSAGE initFields_LayerCoveringCellPositionsUtil METHOD jm1()
   MESSAGE jinit_LayerCoveringCellPositionsUtil_0 METHOD jm2()
   METHOD getAllXY_5(l_geographicMapInterface, l_layerInterface, l_x, l_y, l_reusableList)
   METHOD getAll_4(l_geographicMapInterface, l_topLeftGeographicMapCellPosition, l_layerInterface, l_reusableList)
ENDCLASS

CREATE CLASS LayerCoveringCellPositionsUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LayerCoveringCellPositionsUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerCoveringCellPositionsUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerCoveringCellPositionsUtil_jstatics
    ::f_instance := LayerCoveringCellPositionsUtil():jinit_LayerCoveringCellPositionsUtil_0()
   RETURN Self

METHOD jm1() CLASS LayerCoveringCellPositionsUtil
   LayerCoveringCellPositionsUtil_jcls()
    ::f_cellPositionsUtil := CellPositionsUtil_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS LayerCoveringCellPositionsUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LayerCoveringCellPositionsUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS LayerCoveringCellPositionsUtil_jstatics
        RETURN LayerCoveringCellPositionsUtil_jcls():f_instance

    
METHOD getAllXY_5(l_geographicMapInterface, l_layerInterface, l_x, l_y, l_reusableList) CLASS LayerCoveringCellPositionsUtil
   LOCAL l_topLeftGeographicMapCellPosition
        l_topLeftGeographicMapCellPosition := l_geographicMapInterface:getCellPositionAtXY_2( l_x, l_y )
        RETURN ::getAll_4( l_geographicMapInterface, l_topLeftGeographicMapCellPosition, l_layerInterface, l_reusableList )

    
METHOD getAll_4(l_geographicMapInterface, l_topLeftGeographicMapCellPosition, l_layerInterface, l_reusableList) CLASS LayerCoveringCellPositionsUtil
   LOCAL l_columns, l_rows
        l_reusableList:clear_0()
        l_columns := JR_IDiv( l_layerInterface:getWidth_0(), l_geographicMapInterface:getAllBinaryTiledLayer_0():getCellWidth_0() )
        l_rows := JR_IDiv( l_layerInterface:getHeight_0(), l_geographicMapInterface:getAllBinaryTiledLayer_0():getCellHeight_0() )
        IF ( l_columns == 0 )
            l_columns := 1
        ENDIF
        IF ( l_rows == 0 )
            l_rows := 1
        ENDIF
        RETURN Self:f_cellPositionsUtil:getAll_5( l_geographicMapInterface, l_topLeftGeographicMapCellPosition, l_columns, l_rows, l_reusableList )



