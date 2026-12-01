// Generated Code Do Not Modify
// package org.allbinary.game.input.form
#include "hbclass.ch"

CREATE CLASS VisibleCellPositionsSingleton INHERIT JObject
   VAR f_stationaryVisibleCellPositions
   VAR f_visibleCellPositions
   VAR f_currentlyVisibleCellPositions
   VAR f_ALL_VISIBLE_TILEDLAYER
   VAR f_simpleTiledLayer
   VAR f_paintSimpleTiledLayer
   VAR f_currentIndex INIT 0
   MESSAGE initFields_VisibleCellPositionsSingleton METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_VisibleCellPositionsSingleton_0 METHOD jm2()
   METHOD init_1(l_simpleTiledLayer)
   METHOD onEvent_1(l_eventObject)
   METHOD onBuildingEvent_1(l_event)
   METHOD onMoveEvent_1(l_scrollMapEvent)
   METHOD addStationaryCellPositions_1(l_list)
   METHOD removeStationaryCellPositions_1(l_list)
   METHOD update_0()
   METHOD shouldProcess_0()
   METHOD addCellPositions_1(l_list)
   METHOD isVisible_1(l_cellPosition)
   METHOD move_2(l_dx, l_dy)
   METHOD paint_1(l_graphics)
   METHOD setSimpleTiledLayer_1(l_simpleTiledLayer)
   METHOD getSimpleTiledLayer_0()
ENDCLASS

CREATE CLASS VisibleCellPositionsSingleton_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION VisibleCellPositionsSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VisibleCellPositionsSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VisibleCellPositionsSingleton_jstatics
    ::f_instance := VisibleCellPositionsSingleton():jinit_VisibleCellPositionsSingleton_0()
   RETURN Self

METHOD jm1() CLASS VisibleCellPositionsSingleton
   VisibleCellPositionsSingleton_jcls()
    ::f_stationaryVisibleCellPositions := NullUtil_jcls():getInstance_0():f_NULL_SHORT_ARRAY_ARRAY
    ::f_visibleCellPositions := NullUtil_jcls():getInstance_0():f_NULL_SHORT_ARRAY_ARRAY
    ::f_currentlyVisibleCellPositions := NullUtil_jcls():getInstance_0():f_NULL_SHORT_ARRAY_ARRAY
    ::f_ALL_VISIBLE_TILEDLAYER := SimpleTiledLayer():jinit_SimpleTiledLayer_4( 0, 0, 0, 0 )
    ::f_simpleTiledLayer := Self:f_ALL_VISIBLE_TILEDLAYER
    ::f_paintSimpleTiledLayer := Self:f_ALL_VISIBLE_TILEDLAYER
   RETURN Self

METHOD jifaces() CLASS VisibleCellPositionsSingleton
   RETURN " BuildingEventListenerInterface ScrollMapEventListenerInterface " + ::JObject:jifaces()

    
METHOD getInstance_0() CLASS VisibleCellPositionsSingleton_jstatics
        RETURN VisibleCellPositionsSingleton_jcls():f_instance

    
METHOD jm2() CLASS VisibleCellPositionsSingleton
   ::JObject:jinit_JObject_0()
   ::initFields_VisibleCellPositionsSingleton()
        LocalPlayerBuildingEventHandler_jcls():getInstance_0():addListenerInterface_1( Self )
        ScrollMapEventHandler_jcls():getInstance_0():addListenerInterface_1( Self )
   RETURN Self

    
METHOD init_1(l_simpleTiledLayer) CLASS VisibleCellPositionsSingleton
   LOCAL l_rows, l_columns
        Self:f_paintSimpleTiledLayer := Self:f_ALL_VISIBLE_TILEDLAYER
        Self:f_currentIndex := 0
        l_rows := l_simpleTiledLayer:getRows_0()
        l_columns := l_simpleTiledLayer:getColumns_0()
        Self:f_stationaryVisibleCellPositions := JR_NewArray2( l_rows, l_columns, 0 )
        Self:f_visibleCellPositions := JR_NewArray2( l_rows, l_columns, 0 )
        Self:f_currentlyVisibleCellPositions := JR_NewArray2( l_rows, l_columns, 0 )
        ::setSimpleTiledLayer_1( l_simpleTiledLayer )
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS VisibleCellPositionsSingleton
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onBuildingEvent_1(l_event) CLASS VisibleCellPositionsSingleton
        Self:f_paintSimpleTiledLayer := Self:f_simpleTiledLayer
    RETURN NIL

    
METHOD onMoveEvent_1(l_scrollMapEvent) CLASS VisibleCellPositionsSingleton
        ::move_2( l_scrollMapEvent:getDx_0(), l_scrollMapEvent:getDy_0() )
    RETURN NIL

    
METHOD addStationaryCellPositions_1(l_list) CLASS VisibleCellPositionsSingleton
   LOCAL l_index, jvforN71102, l_cellPosition
        l_index := JR_I32( l_list:size_0() - 1 )
        jvforN71102 := .T.
        DO WHILE IIF( jvforN71102, ( jvforN71102 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_cellPosition := l_list:get_1( l_index )
            Self:f_stationaryVisibleCellPositions[ l_cellPosition:getRow_0() + 1 ][ l_cellPosition:getColumn_0() + 1 ]++
        ENDDO
    RETURN NIL

    
METHOD removeStationaryCellPositions_1(l_list) CLASS VisibleCellPositionsSingleton
   LOCAL l_index, jvforN71365, l_cellPosition
        l_index := JR_I32( l_list:size_0() - 1 )
        jvforN71365 := .T.
        DO WHILE IIF( jvforN71365, ( jvforN71365 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_cellPosition := l_list:get_1( l_index )
            Self:f_stationaryVisibleCellPositions[ l_cellPosition:getRow_0() + 1 ][ l_cellPosition:getColumn_0() + 1 ]--
        ENDDO
    RETURN NIL

    
METHOD update_0() CLASS VisibleCellPositionsSingleton
   LOCAL l_temp, l_index, jvforN71766, l_index2, jvforN71774
        IF ( Self:f_currentIndex == 0 )
            l_temp := Self:f_currentlyVisibleCellPositions
            Self:f_currentlyVisibleCellPositions := Self:f_visibleCellPositions
            Self:f_visibleCellPositions := l_temp
            l_index := JR_I32( Len( Self:f_visibleCellPositions ) - 1 )
            jvforN71766 := .T.
            DO WHILE IIF( jvforN71766, ( jvforN71766 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
                l_index2 := JR_I32( Len( Self:f_visibleCellPositions[ 1 ] ) - 1 )
                jvforN71774 := .T.
                DO WHILE IIF( jvforN71774, ( jvforN71774 := .F., .T. ), ( l_index2--, .T. ) ) .AND. ( ( l_index2 >= 0 ) )
                    Self:f_visibleCellPositions[ l_index + 1 ][ l_index2 + 1 ] := Self:f_stationaryVisibleCellPositions[ l_index + 1 ][ l_index2 + 1 ]
                ENDDO
            ENDDO
        ENDIF
        Self:f_currentIndex++
        IF ( Self:f_currentIndex > 10 )
            Self:f_currentIndex := 0
        ENDIF
    RETURN NIL

    
METHOD shouldProcess_0() CLASS VisibleCellPositionsSingleton
        IF ( Self:f_currentIndex == 0 )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD addCellPositions_1(l_list) CLASS VisibleCellPositionsSingleton
   LOCAL l_index, jvforN72230, l_cellPosition
        l_index := JR_I32( l_list:size_0() - 1 )
        jvforN72230 := .T.
        DO WHILE IIF( jvforN72230, ( jvforN72230 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_cellPosition := l_list:get_1( l_index )
            Self:f_visibleCellPositions[ l_cellPosition:getRow_0() + 1 ][ l_cellPosition:getColumn_0() + 1 ]++
        ENDDO
    RETURN NIL

    
METHOD isVisible_1(l_cellPosition) CLASS VisibleCellPositionsSingleton
        IF ( Self:f_visibleCellPositions[ l_cellPosition:getRow_0() + 1 ][ l_cellPosition:getColumn_0() + 1 ] > 0 )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD move_2(l_dx, l_dy) CLASS VisibleCellPositionsSingleton
        ::getSimpleTiledLayer_0():moveDXY_2( l_dx, l_dy )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS VisibleCellPositionsSingleton
        Self:f_paintSimpleTiledLayer:paint_2( l_graphics, Self:f_currentlyVisibleCellPositions )
    RETURN NIL

    
METHOD setSimpleTiledLayer_1(l_simpleTiledLayer) CLASS VisibleCellPositionsSingleton
        Self:f_simpleTiledLayer := l_simpleTiledLayer
    RETURN NIL

    
METHOD getSimpleTiledLayer_0() CLASS VisibleCellPositionsSingleton
        RETURN Self:f_simpleTiledLayer



