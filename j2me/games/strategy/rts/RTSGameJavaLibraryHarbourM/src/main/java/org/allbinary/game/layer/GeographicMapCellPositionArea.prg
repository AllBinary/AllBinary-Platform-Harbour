// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS GeographicMapCellPositionArea INHERIT GeographicMapCellPositionAreaBase
   VAR f_cellPositionsUtil
   VAR f_layerCoveringCellPositionsUtil
   VAR f_reusableOccupyingGeographicMap_064d49a624
   VAR f_reusableSurroundingGeographicM_fa03087f53
   VAR f_surroundingCircularIndexUtil
   VAR f_layerInterface
   VAR f_LIST
   VAR f_occupyingGeographicMapCellPositionList
   VAR f_surroundingGeographicMapCellPositionList
   MESSAGE initFields_GeographicMapCellPositionArea METHOD jm1()
   MESSAGE jinit_GeographicMapCellPositionArea_1 METHOD jm2(l_layerInterface)
   METHOD update_1(l_geographicMapInterface)
   MESSAGE getOccupyingGeographicMapCellPositionList_0 METHOD jm3()
   MESSAGE getSurroundingGeographicMapCellP_bc9e72174c METHOD jm4()
   MESSAGE getNextSurroundingGeographicMapC_063f1d48e1 METHOD jm5()
ENDCLASS

CREATE CLASS GeographicMapCellPositionArea_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapCellPositionArea_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellPositionArea_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellPositionArea_jstatics
   RETURN Self

METHOD jm1() CLASS GeographicMapCellPositionArea
   GeographicMapCellPositionArea_jcls()
    ::f_cellPositionsUtil := CellPositionsUtil_jcls():getInstance_0()
    ::f_layerCoveringCellPositionsUtil := LayerCoveringCellPositionsUtil_jcls():getInstance_0()
    ::f_reusableOccupyingGeographicMap_064d49a624 := BasicArrayListS():jinit_BasicArrayListS_1( 4 )
    ::f_reusableSurroundingGeographicM_fa03087f53 := BasicArrayListS():jinit_BasicArrayListS_1( 12 )
    ::f_surroundingCircularIndexUtil := CircularIndexUtil_jcls():createInstance_1( 0 )
    ::f_LIST := BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
    ::f_occupyingGeographicMapCellPositionList := Self:f_LIST
    ::f_surroundingGeographicMapCellPositionList := Self:f_LIST
   RETURN Self

    
METHOD jm2(l_layerInterface) CLASS GeographicMapCellPositionArea
   ::GeographicMapCellPositionAreaBase:jinit_GeographicMapCellPositionAreaBase_0()
   ::initFields_GeographicMapCellPositionArea()
        Self:f_layerInterface := l_layerInterface
   RETURN Self

    
METHOD update_1(l_geographicMapInterface) CLASS GeographicMapCellPositionArea
        Self:f_occupyingGeographicMapCellPositionList := Self:f_layerCoveringCellPositionsUtil:getAllXY_5( l_geographicMapInterface, Self:f_layerInterface, Self:f_layerInterface:getXP_0(), Self:f_layerInterface:getYP_0(), Self:f_reusableOccupyingGeographicMap_064d49a624 )
        Self:f_surroundingGeographicMapCellPositionList := Self:f_cellPositionsUtil:getAllSurrounding_3( l_geographicMapInterface, Self:f_occupyingGeographicMapCellPositionList, Self:f_reusableSurroundingGeographicM_fa03087f53 )
        Self:f_surroundingCircularIndexUtil:setSize_1( Self:f_surroundingGeographicMapCellPositionList:size_0() )
    RETURN NIL

    
METHOD jm3() CLASS GeographicMapCellPositionArea
        RETURN Self:f_occupyingGeographicMapCellPositionList

    
METHOD jm4() CLASS GeographicMapCellPositionArea
        RETURN Self:f_surroundingGeographicMapCellPositionList

    
METHOD jm5() CLASS GeographicMapCellPositionArea
   LOCAL l_geographicMapCellPosition
        l_geographicMapCellPosition := Self:f_surroundingGeographicMapCellPositionList:get_1( Self:f_surroundingCircularIndexUtil:getIndex_0() )
        Self:f_surroundingCircularIndexUtil:next_0()
        RETURN l_geographicMapCellPosition



