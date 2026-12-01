// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS PathAnimation INHERIT Animation
   VAR f_logUtil
   VAR f_linePathAnimation
   VAR f_pathFindingLayer
   VAR f_allBinaryGameLayerManagerP
   VAR f_startColor
   VAR f_middleColor
   VAR f_endColor
   METHOD initFields_PathAnimation()
   METHOD jinit_PathAnimation_2(l_pathFindingLayer, l_linePathAnimation)
   METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
   METHOD nextFrame_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS PathAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PathAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathAnimation_jstatics
   RETURN Self

METHOD initFields_PathAnimation() CLASS PathAnimation
   PathAnimation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_allBinaryGameLayerManagerP := AllBinaryGameLayerManager_jcls():getNullInstance_0()
    ::f_startColor := BasicColorFactory_jcls():getInstance_0():f_RED
    ::f_middleColor := BasicColorFactory_jcls():getInstance_0():f_BLUE
    ::f_endColor := BasicColorFactory_jcls():getInstance_0():f_GREEN
   RETURN Self

    
METHOD jinit_PathAnimation_2(l_pathFindingLayer, l_linePathAnimation) CLASS PathAnimation
   ::Animation:jinit_Animation_0()
   ::initFields_PathAnimation()
        Self:f_pathFindingLayer := l_pathFindingLayer
        Self:f_linePathAnimation := l_linePathAnimation
   RETURN Self

    
METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) CLASS PathAnimation
        Self:f_allBinaryGameLayerManagerP := l_allBinaryGameLayerManager
    RETURN NIL

    
METHOD nextFrame_0() CLASS PathAnimation
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS PathAnimation
   LOCAL l_waypointBehaviorBase, l_geographicMapCellHistory, l_list, l_size, l_geographicMapCompositeInterface, l_geographicMapInterface, l_tiledLayer, l_geographicMapCellPosition, l_nextPoint, l_point, l_start, l_index, jvforN76930, jvcN76360, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_waypointBehaviorBase := Self:f_pathFindingLayer:getWaypointBehavior_0()
            IF ( l_waypointBehaviorBase != NIL )
                l_geographicMapCellHistory := l_waypointBehaviorBase:getCurrentGeographicMapCellHistory_0()
                l_list := l_geographicMapCellHistory:getTracked_0()
                l_size := l_list:size_0()
                IF ( l_size > 0 )
                    l_geographicMapCompositeInterface := Self:f_allBinaryGameLayerManagerP
                    l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
                    l_tiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
                    l_geographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    l_nextPoint := NIL
                    l_point := NIL
                    l_start := JR_I32( l_size - 2 )
                    l_index := 0
                    jvforN76930 := .T.
                    DO WHILE IIF( jvforN76930, ( jvforN76930 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < JR_I32( l_size - 1 ) ) )
                        IF ( l_index == l_start )
                            ::setBasicColorP_1( Self:f_startColor )
                            Self:f_basicSetColorUtil:setBasicColorP3_3( l_graphics, ::getBasicColorP_0(), ::getColor_0() )
                        ELSEIF l_geographicMapCellHistory:isVisited_1( l_geographicMapCellPosition )
                            ::setBasicColorP_1( Self:f_endColor )
                            Self:f_basicSetColorUtil:setBasicColorP3_3( l_graphics, ::getBasicColorP_0(), ::getColor_0() )
                        ELSE
                            ::setBasicColorP_1( Self:f_middleColor )
                            Self:f_basicSetColorUtil:setBasicColorP3_3( l_graphics, ::getBasicColorP_0(), ::getColor_0() )
                        ENDIF
                        l_geographicMapCellPosition := l_list:get_1( l_index )
                        l_point := l_geographicMapCellPosition:getMidPoint_0()
                        l_geographicMapCellPosition := l_list:get_1( JR_I32( l_index + 1 ) )
                        l_nextPoint := l_geographicMapCellPosition:getMidPoint_0()
                        Self:f_linePathAnimation:paint_4( l_graphics, l_point, l_nextPoint, l_tiledLayer )
                    ENDDO
                ENDIF
            ENDIF
        RECOVER USING jvcN76360
            IF ValType( jvcN76360 ) != "C"
                jvcN76360 := JR_Caught( jvcN76360 )
                IF JR_InstanceOf( jvcN76360, "Exception" )
                l_e := jvcN76360
            Self:f_logUtil:putF_3( e"Cleared Target", Self, CanvasStrings_jcls():getInstance_0():f_PAINT )
                ELSE
                    Break( jvcN76360 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



