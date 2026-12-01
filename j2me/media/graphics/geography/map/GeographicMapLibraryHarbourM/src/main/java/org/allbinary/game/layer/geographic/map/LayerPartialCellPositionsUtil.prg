// Generated Code Do Not Modify
// package org.allbinary.game.layer.geographic.map
#include "hbclass.ch"

CREATE CLASS LayerPartialCellPositionsUtil INHERIT JObject
   MESSAGE initFields_LayerPartialCellPositionsUtil METHOD jm1()
   MESSAGE jinit_LayerPartialCellPositionsUtil_0 METHOD jm2()
   METHOD getAll_3(l_geographicMapInterface, l_layerInterface, l_reusableList)
   METHOD getAllDXY_5(l_geographicMapInterface, l_layerInterface, l_dx, l_dy, l_reusableList)
ENDCLASS

CREATE CLASS LayerPartialCellPositionsUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LayerPartialCellPositionsUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerPartialCellPositionsUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerPartialCellPositionsUtil_jstatics
    ::f_instance := LayerPartialCellPositionsUtil():jinit_LayerPartialCellPositionsUtil_0()
   RETURN Self

METHOD jm1() CLASS LayerPartialCellPositionsUtil
   LayerPartialCellPositionsUtil_jcls()
   RETURN Self

METHOD jm2() CLASS LayerPartialCellPositionsUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LayerPartialCellPositionsUtil()
   RETURN Self

    
METHOD getAll_3(l_geographicMapInterface, l_layerInterface, l_reusableList) CLASS LayerPartialCellPositionsUtil
   LOCAL l_topLeftGeographicMapCellPosition, l_topRightGeographicMapCellPosition, l_bottomLeftGeographicMapCellPosition, l_bottomRightGeographicMapCellPosition
        l_reusableList:clear_0()
        l_topLeftGeographicMapCellPosition := l_geographicMapInterface:getCellPositionAtXYNoThrow_2( l_layerInterface:getXP_0(), l_layerInterface:getYP_0() )
        l_topRightGeographicMapCellPosition := l_geographicMapInterface:getCellPositionAtXYNoThrow_2( JR_I32( l_layerInterface:getXP_0() + l_layerInterface:getWidth_0() ), l_layerInterface:getYP_0() )
        l_bottomLeftGeographicMapCellPosition := l_geographicMapInterface:getCellPositionAtXYNoThrow_2( l_layerInterface:getXP_0(), JR_I32( l_layerInterface:getYP_0() + l_layerInterface:getHeight_0() ) )
        l_bottomRightGeographicMapCellPosition := l_geographicMapInterface:getCellPositionAtXYNoThrow_2( JR_I32( l_layerInterface:getXP_0() + l_layerInterface:getWidth_0() ), JR_I32( l_layerInterface:getYP_0() + l_layerInterface:getHeight_0() ) )
        IF ( ! JR_Eq( l_topLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) )
            l_reusableList:add_1( l_topLeftGeographicMapCellPosition )
        ENDIF
        IF ( ( ! JR_Eq( l_topRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) ) .AND. ( ! JR_Eq( l_topLeftGeographicMapCellPosition, l_topRightGeographicMapCellPosition ) ) )
            l_reusableList:add_1( l_topRightGeographicMapCellPosition )
        ENDIF
        IF ( ( ! JR_Eq( l_bottomLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) ) .AND. ( ! l_reusableList:contains_1( l_bottomLeftGeographicMapCellPosition ) ) )
            l_reusableList:add_1( l_bottomLeftGeographicMapCellPosition )
        ENDIF
        IF ( ( ! JR_Eq( l_bottomRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) ) .AND. ( ! l_reusableList:contains_1( l_bottomRightGeographicMapCellPosition ) ) )
            l_reusableList:add_1( l_bottomRightGeographicMapCellPosition )
        ENDIF
        RETURN l_reusableList

    
METHOD getAllDXY_5(l_geographicMapInterface, l_layerInterface, l_dx, l_dy, l_reusableList) CLASS LayerPartialCellPositionsUtil
   LOCAL l_topLeftGeographicMapCellPosition, l_topRightGeographicMapCellPosition, l_bottomLeftGeographicMapCellPosition, l_bottomRightGeographicMapCellPosition
        l_reusableList:clear_0()
        l_topLeftGeographicMapCellPosition := l_geographicMapInterface:getCellPositionAtXYNoThrow_2( JR_I32( l_layerInterface:getXP_0() + l_dx ), JR_I32( l_layerInterface:getYP_0() + l_dy ) )
        l_topRightGeographicMapCellPosition := l_geographicMapInterface:getCellPositionAtXYNoThrow_2( JR_I32( JR_I32( l_layerInterface:getXP_0() + l_layerInterface:getWidth_0() ) + l_dx ), JR_I32( l_layerInterface:getYP_0() + l_dy ) )
        l_bottomLeftGeographicMapCellPosition := l_geographicMapInterface:getCellPositionAtXYNoThrow_2( JR_I32( l_layerInterface:getXP_0() + l_dx ), JR_I32( JR_I32( l_layerInterface:getYP_0() + l_layerInterface:getHeight_0() ) + l_dy ) )
        l_bottomRightGeographicMapCellPosition := l_geographicMapInterface:getCellPositionAtXYNoThrow_2( JR_I32( JR_I32( l_layerInterface:getXP_0() + l_layerInterface:getWidth_0() ) + l_dx ), JR_I32( JR_I32( l_layerInterface:getYP_0() + l_layerInterface:getHeight_0() ) + l_dy ) )
        IF ( ! JR_Eq( l_topLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) )
            l_reusableList:add_1( l_topLeftGeographicMapCellPosition )
        ENDIF
        IF ( ( ! JR_Eq( l_topRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) ) .AND. ( ! JR_Eq( l_topLeftGeographicMapCellPosition, l_topRightGeographicMapCellPosition ) ) )
            l_reusableList:add_1( l_topRightGeographicMapCellPosition )
        ENDIF
        IF ( ( ! JR_Eq( l_bottomLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) ) .AND. ( ! l_reusableList:contains_1( l_bottomLeftGeographicMapCellPosition ) ) )
            l_reusableList:add_1( l_bottomLeftGeographicMapCellPosition )
        ENDIF
        IF ( ( ! JR_Eq( l_bottomRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) ) .AND. ( ! l_reusableList:contains_1( l_bottomRightGeographicMapCellPosition ) ) )
            l_reusableList:add_1( l_bottomRightGeographicMapCellPosition )
        ENDIF
        RETURN l_reusableList

    
METHOD getInstance_0() CLASS LayerPartialCellPositionsUtil_jstatics
        RETURN LayerPartialCellPositionsUtil_jcls():f_instance



