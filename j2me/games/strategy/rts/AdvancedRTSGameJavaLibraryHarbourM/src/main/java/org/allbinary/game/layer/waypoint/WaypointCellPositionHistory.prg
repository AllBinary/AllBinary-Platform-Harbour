// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS WaypointCellPositionHistory INHERIT JObject
   VAR f_positionList
   VAR f_layerList
   MESSAGE initFields_WaypointCellPositionHistory METHOD jm1()
   METHOD jinit_WaypointCellPositionHistory_0()
   METHOD add_2(l_cellPosition, l_layerInterface)
   METHOD addList_2(l_list, l_layerInterface)
   METHOD remove_1(l_cellPosition)
   METHOD removeLayer_1(l_layerInterface)
   METHOD clear_0()
   METHOD isCellPositionWithDrop_1(l_cellPosition)
   METHOD anyCellPositionWithDrop_1(l_list)
   METHOD getLayerInterface_1(l_cellPosition)
ENDCLASS

CREATE CLASS WaypointCellPositionHistory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION WaypointCellPositionHistory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WaypointCellPositionHistory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WaypointCellPositionHistory_jstatics
    ::f_SINGLETON := WaypointCellPositionHistory():jinit_WaypointCellPositionHistory_0()
   RETURN Self

METHOD jm1() CLASS WaypointCellPositionHistory
   WaypointCellPositionHistory_jcls()
    ::f_positionList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_layerList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jinit_WaypointCellPositionHistory_0() CLASS WaypointCellPositionHistory
   ::JObject:jinit_JObject_0()
   ::initFields_WaypointCellPositionHistory()
   RETURN Self

    
METHOD getInstance_0() CLASS WaypointCellPositionHistory_jstatics
        RETURN WaypointCellPositionHistory_jcls():f_SINGLETON

    
METHOD add_2(l_cellPosition, l_layerInterface) CLASS WaypointCellPositionHistory
        Self:f_positionList:add_1( l_cellPosition )
        Self:f_layerList:add_1( l_layerInterface )
    RETURN NIL

    
METHOD addList_2(l_list, l_layerInterface) CLASS WaypointCellPositionHistory
   LOCAL l_index, jvforN68967
        l_index := JR_I32( l_list:size_0() - 1 )
        jvforN68967 := .T.
        DO WHILE IIF( jvforN68967, ( jvforN68967 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            ::add_2( l_list:get_1( l_index ), l_layerInterface )
        ENDDO
    RETURN NIL

    
METHOD remove_1(l_cellPosition) CLASS WaypointCellPositionHistory
   LOCAL l_index
        l_index := Self:f_positionList:indexOf_1( l_cellPosition )
        IF ( l_index >= 0 )
            Self:f_positionList:removeAt_1( l_index )
            Self:f_layerList:removeAt_1( l_index )
        ENDIF
    RETURN NIL

    
METHOD removeLayer_1(l_layerInterface) CLASS WaypointCellPositionHistory
   LOCAL l_index
        l_index := 0
        DO WHILE ( l_index != JR_I32( - ( 1 ) ) )
            l_index := Self:f_layerList:indexOf_1( l_layerInterface )
            IF ( l_index >= 0 )
                Self:f_positionList:removeAt_1( l_index )
                Self:f_layerList:removeAt_1( l_index )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD clear_0() CLASS WaypointCellPositionHistory
        Self:f_positionList:clear_0()
        Self:f_layerList:clear_0()
    RETURN NIL

    
METHOD isCellPositionWithDrop_1(l_cellPosition) CLASS WaypointCellPositionHistory
        RETURN Self:f_positionList:contains_1( l_cellPosition )

    
METHOD anyCellPositionWithDrop_1(l_list) CLASS WaypointCellPositionHistory
   LOCAL l_index, jvforN69783
        l_index := JR_I32( l_list:size_0() - 1 )
        jvforN69783 := .T.
        DO WHILE IIF( jvforN69783, ( jvforN69783 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            IF ::isCellPositionWithDrop_1( l_list:get_1( l_index ) )
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.

    
METHOD getLayerInterface_1(l_cellPosition) CLASS WaypointCellPositionHistory
   LOCAL l_index
        l_index := Self:f_positionList:indexOf_1( l_cellPosition )
        IF ( l_index >= 0 )
            RETURN Self:f_layerList:get_1( l_index )
        ELSE
            RETURN AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER
        ENDIF
    RETURN NIL



