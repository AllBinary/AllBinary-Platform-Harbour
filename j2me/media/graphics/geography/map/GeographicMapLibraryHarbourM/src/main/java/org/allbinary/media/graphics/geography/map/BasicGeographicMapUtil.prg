// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS BasicGeographicMapUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_BasicGeographicMapUtil()
   METHOD jinit_BasicGeographicMapUtil_0()
   METHOD getBorderingRow_2(l_direction, l_oldGeographicMapCellPosition)
   METHOD getBorderingColumn_2(l_direction, l_oldGeographicMapCellPosition)
   METHOD isSameCellPosition_2(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition)
   METHOD createAllBinaryTiledLayerArray_1(l_geographicMapInterfaceArray)
   METHOD getAllBinaryTiledLayerArray_3(l_geographicMapInterfaceArray, l_tiledLayerArray, l_startIndex)
   METHOD move_3(l_geographicMapInterfaceArray, l_dx, l_dy)
   METHOD setPosition_3(l_geographicMapInterfaceArray, l_x, l_y)
ENDCLASS

CREATE CLASS BasicGeographicMapUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicGeographicMapUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGeographicMapUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGeographicMapUtil_jstatics
    ::f_instance := BasicGeographicMapUtil():jinit_BasicGeographicMapUtil_0()
   RETURN Self

METHOD initFields_BasicGeographicMapUtil() CLASS BasicGeographicMapUtil
   BasicGeographicMapUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_BasicGeographicMapUtil_0() CLASS BasicGeographicMapUtil
   ::JObject:jinit_JObject_0()
   ::initFields_BasicGeographicMapUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicGeographicMapUtil_jstatics
        RETURN BasicGeographicMapUtil_jcls():f_instance

    
METHOD getBorderingRow_2(l_direction, l_oldGeographicMapCellPosition) CLASS BasicGeographicMapUtil
   LOCAL l_LOCATION_CHANGE, jvswN69726, jvsfN69726, jvsdN69726
        l_LOCATION_CHANGE := 1
        jvswN69726 := l_direction
        jvsfN69726 := .F.
        jvsdN69726 := ! ( ( jvswN69726 == 0 ) .OR. ( jvswN69726 == 1 ) .OR. ( jvswN69726 == 2 ) .OR. ( jvswN69726 == 3 ) )
        DO WHILE .T.
        IF jvsfN69726 .OR. ( jvswN69726 == 0 )
            jvsfN69726 := .T.
                RETURN l_oldGeographicMapCellPosition:getRow_0()
        ENDIF
        IF jvsfN69726 .OR. ( jvswN69726 == 1 )
            jvsfN69726 := .T.
                RETURN l_oldGeographicMapCellPosition:getRow_0()
        ENDIF
        IF jvsfN69726 .OR. ( jvswN69726 == 2 )
            jvsfN69726 := .T.
                RETURN JR_I32( l_oldGeographicMapCellPosition:getRow_0() + l_LOCATION_CHANGE )
        ENDIF
        IF jvsfN69726 .OR. ( jvswN69726 == 3 )
            jvsfN69726 := .T.
                RETURN JR_I32( l_oldGeographicMapCellPosition:getRow_0() - l_LOCATION_CHANGE )
        ENDIF
        IF jvsfN69726 .OR. jvsdN69726
            jvsfN69726 := .T.
                Break( JR_Throwable( Exception():jinit_Exception_1( e"Only Four Directions" ) ) )
        ENDIF
        EXIT
        ENDDO
    RETURN NIL

    
METHOD getBorderingColumn_2(l_direction, l_oldGeographicMapCellPosition) CLASS BasicGeographicMapUtil
   LOCAL l_LOCATION_CHANGE, jvswN70062, jvsfN70062, jvsdN70062
        l_LOCATION_CHANGE := 1
        jvswN70062 := l_direction
        jvsfN70062 := .F.
        jvsdN70062 := ! ( ( jvswN70062 == 0 ) .OR. ( jvswN70062 == 1 ) .OR. ( jvswN70062 == 2 ) .OR. ( jvswN70062 == 3 ) )
        DO WHILE .T.
        IF jvsfN70062 .OR. ( jvswN70062 == 0 )
            jvsfN70062 := .T.
                RETURN JR_I32( l_oldGeographicMapCellPosition:getColumn_0() - l_LOCATION_CHANGE )
        ENDIF
        IF jvsfN70062 .OR. ( jvswN70062 == 1 )
            jvsfN70062 := .T.
                RETURN JR_I32( l_oldGeographicMapCellPosition:getColumn_0() + l_LOCATION_CHANGE )
        ENDIF
        IF jvsfN70062 .OR. ( jvswN70062 == 2 )
            jvsfN70062 := .T.
                RETURN l_oldGeographicMapCellPosition:getColumn_0()
        ENDIF
        IF jvsfN70062 .OR. ( jvswN70062 == 3 )
            jvsfN70062 := .T.
                RETURN l_oldGeographicMapCellPosition:getColumn_0()
        ENDIF
        IF jvsfN70062 .OR. jvsdN70062
            jvsfN70062 := .T.
                Break( JR_Throwable( Exception():jinit_Exception_1( e"Only Four Directions" ) ) )
        ENDIF
        EXIT
        ENDDO
    RETURN NIL

    
METHOD isSameCellPosition_2(l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition) CLASS BasicGeographicMapUtil
   LOCAL l_fromColumn, l_fromRow, l_goColumn, l_goRow
        l_fromColumn := l_fromGeographicMapCellPosition:getColumn_0()
        l_fromRow := l_fromGeographicMapCellPosition:getRow_0()
        l_goColumn := l_toGeographicMapCellPosition:getColumn_0()
        l_goRow := l_toGeographicMapCellPosition:getRow_0()
        IF ( ( l_fromColumn == l_goColumn ) .AND. ( l_fromRow == l_goRow ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD createAllBinaryTiledLayerArray_1(l_geographicMapInterfaceArray) CLASS BasicGeographicMapUtil
   LOCAL l_tiledLayerArray
        l_tiledLayerArray := JR_NewArray( Len( l_geographicMapInterfaceArray ), NIL )
        RETURN ::getAllBinaryTiledLayerArray_3( l_geographicMapInterfaceArray, l_tiledLayerArray, 0 )

    
METHOD getAllBinaryTiledLayerArray_3(l_geographicMapInterfaceArray, l_tiledLayerArray, l_startIndex) CLASS BasicGeographicMapUtil
   LOCAL l_geographicMapInterface, l_size, l_count, l_index
        l_geographicMapInterface := NIL
        l_size := Len( l_geographicMapInterfaceArray )
        l_count := 0
        l_index := JR_I32( l_size + l_startIndex )
        DO WHILE ( ( ( --l_index ) >= l_startIndex ) )
            l_geographicMapInterface := l_geographicMapInterfaceArray[ l_index + 1 ]
            l_tiledLayerArray[ ( l_count++ ) + 1 ] := l_geographicMapInterface:getAllBinaryTiledLayer_0()
        ENDDO
        RETURN l_tiledLayerArray

    
METHOD move_3(l_geographicMapInterfaceArray, l_dx, l_dy) CLASS BasicGeographicMapUtil
   LOCAL l_geographicMapInterface, l_size, l_index
        l_geographicMapInterface := NIL
        l_size := Len( l_geographicMapInterfaceArray )
        l_index := l_size
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_geographicMapInterface := l_geographicMapInterfaceArray[ l_index + 1 ]
            l_geographicMapInterface:getAllBinaryTiledLayer_0():moveDXY_2( l_dx, l_dy )
        ENDDO
    RETURN NIL

    
METHOD setPosition_3(l_geographicMapInterfaceArray, l_x, l_y) CLASS BasicGeographicMapUtil
   LOCAL l_geographicMapInterface, l_size, l_index
        l_geographicMapInterface := NIL
        l_size := Len( l_geographicMapInterfaceArray )
        l_index := l_size
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_geographicMapInterface := l_geographicMapInterfaceArray[ l_index + 1 ]
            l_geographicMapInterface:getAllBinaryTiledLayer_0():setPosition_3( l_x, l_y, l_geographicMapInterface:getAllBinaryTiledLayer_0():getZP_0() )
        ENDDO
    RETURN NIL



