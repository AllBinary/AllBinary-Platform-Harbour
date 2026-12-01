// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.topview
#include "hbclass.ch"

CREATE CLASS BasicTopViewGeographicMapCellTypeFactory INHERIT GeographicMapCellTypeFactory
   VAR f_BLOCK_CELL_TYPE
   VAR f_OFF_MAP_CELL_TYPE
   VAR f_FLOOR_CELL_TYPE
   VAR f_DOOR_CELL_TYPE
   VAR f_STAIRS_UP_CELL_TYPE
   VAR f_STAIRS_DOWN_CELL_TYPE
   VAR f_OTHER_CELL_TYPE
   VAR f_maxTileId INIT 0
   MESSAGE initFields_BasicTopViewGeographi_ea1107c6e6 METHOD jm1()
   MESSAGE jinit_BasicTopViewGeographicMapC_0e5193a092 METHOD jm2(l_tileTypeToTileIdsMap, l_maxTileId)
   METHOD getStartType_0()
   METHOD getEndType_0()
   METHOD getEmptyType_0()
   METHOD isPath_1(l_cellType)
   METHOD toString_0()
ENDCLASS

CREATE CLASS BasicTopViewGeographicMapCellTypeFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicTopViewGeographicMapCellTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTopViewGeographicMapCellTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTopViewGeographicMapCellTypeFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BasicTopViewGeographicMapCellTypeFactory
   BasicTopViewGeographicMapCellTypeFactory_jcls()
   RETURN Self

    
METHOD jm2(l_tileTypeToTileIdsMap, l_maxTileId) CLASS BasicTopViewGeographicMapCellTypeFactory
   LOCAL l_commonStrings, l_basicTopViewGeographicMapStrings, l_geographicMapCellTypeFactory, l_geographicMapCellTypeArray, l_type, l_BLOCK_CELL_TYPE, l_OFF_MAP_CELL_TYPE, l_FLOOR_CELL_TYPE, l_DOOR_CELL_TYPE, l_STAIRS_UP_CELL_TYPE, l_STAIRS_DOWN_CELL_TYPE, l_OTHER_CELL_TYPE, l_keyArray, l_size, l_idsWithTypeList, l_key, l_basicPlatormGeographicMapCellType, l_index, jvforN69314
   ::GeographicMapCellTypeFactory:jinit_GeographicMapCellTypeFactory_0()
   ::initFields_BasicTopViewGeographi_ea1107c6e6()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        Self:f_logUtil:putF_3( l_commonStrings:f_START, Self, l_commonStrings:f_CONSTRUCTOR )
        Self:f_maxTileId := l_maxTileId
        l_basicTopViewGeographicMapStrings := BasicTopViewGeographicMapStrings_jcls():getInstance_0()
        l_geographicMapCellTypeFactory := GeographicMapCellTypeFactory_jcls():getInstance_0()
        l_geographicMapCellTypeArray := l_geographicMapCellTypeFactory:getGeographicMapCellTypeArray_0()
        l_type := 0
        IF ( l_geographicMapCellTypeArray[ l_type + 1 ] == NIL )
            RaceTrackGeographicMapCellType():jinit_RaceTrackGeographicMapCellType_4( CommonStrings_jcls():getInstance_0():f_UNKNOWN, l_type, 999, 0 )
        ELSE
        ENDIF
        l_BLOCK_CELL_TYPE := BasicTopViewGeographicMapCellType_jcls():createType_3( l_basicTopViewGeographicMapStrings:f_DEFAULT, 1, 1 )
        l_OFF_MAP_CELL_TYPE := l_BLOCK_CELL_TYPE
        l_FLOOR_CELL_TYPE := l_BLOCK_CELL_TYPE
        l_DOOR_CELL_TYPE := l_BLOCK_CELL_TYPE
        l_STAIRS_UP_CELL_TYPE := l_BLOCK_CELL_TYPE
        l_STAIRS_DOWN_CELL_TYPE := l_BLOCK_CELL_TYPE
        l_OTHER_CELL_TYPE := l_BLOCK_CELL_TYPE
        l_keyArray := HashtableUtil_jcls():getInstance_0():getKeysAsArray_1( l_tileTypeToTileIdsMap )
        l_size := Len( l_keyArray )
        l_idsWithTypeList := NIL
        l_key := NIL
        l_basicPlatormGeographicMapCellType := NIL
        l_index := 0
        jvforN69314 := .T.
        DO WHILE IIF( jvforN69314, ( jvforN69314 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_key := l_keyArray[ l_index + 1 ]
            l_idsWithTypeList := l_tileTypeToTileIdsMap:get_1( l_key )
            IF l_key:equals_1( l_basicTopViewGeographicMapStrings:f_WALL )
                l_basicPlatormGeographicMapCellType := BasicTopViewGeographicMapCellType():jinit_BasicTopViewGeographicMapCellType_3( l_basicTopViewGeographicMapStrings:f_WALL, l_idsWithTypeList, 1000 )
                l_BLOCK_CELL_TYPE := l_basicPlatormGeographicMapCellType
            ELSEIF l_key:equals_1( l_basicTopViewGeographicMapStrings:f_OFF_MAP )
                l_basicPlatormGeographicMapCellType := BasicTopViewGeographicMapCellType():jinit_BasicTopViewGeographicMapCellType_3( l_basicTopViewGeographicMapStrings:f_OFF_MAP, l_idsWithTypeList, 1001 )
                l_OFF_MAP_CELL_TYPE := l_basicPlatormGeographicMapCellType
            ELSEIF l_key:equals_1( l_basicTopViewGeographicMapStrings:f_FLOOR )
                l_basicPlatormGeographicMapCellType := BasicTopViewGeographicMapCellType():jinit_BasicTopViewGeographicMapCellType_3( l_basicTopViewGeographicMapStrings:f_FLOOR, l_idsWithTypeList, 1 )
                l_FLOOR_CELL_TYPE := l_basicPlatormGeographicMapCellType
            ELSEIF l_key:equals_1( l_basicTopViewGeographicMapStrings:f_DOOR )
                l_basicPlatormGeographicMapCellType := BasicTopViewGeographicMapCellType():jinit_BasicTopViewGeographicMapCellType_3( l_basicTopViewGeographicMapStrings:f_DOOR, l_idsWithTypeList, 1 )
                l_DOOR_CELL_TYPE := l_basicPlatormGeographicMapCellType
            ELSEIF l_key:equals_1( l_basicTopViewGeographicMapStrings:f_STAIRS_UP )
                l_basicPlatormGeographicMapCellType := BasicTopViewGeographicMapCellType():jinit_BasicTopViewGeographicMapCellType_3( l_basicTopViewGeographicMapStrings:f_STAIRS_UP, l_idsWithTypeList, 1 )
                l_STAIRS_UP_CELL_TYPE := l_basicPlatormGeographicMapCellType
            ELSEIF l_key:equals_1( l_basicTopViewGeographicMapStrings:f_STAIRS_DOWN )
                l_basicPlatormGeographicMapCellType := BasicTopViewGeographicMapCellType():jinit_BasicTopViewGeographicMapCellType_3( l_basicTopViewGeographicMapStrings:f_STAIRS_DOWN, l_idsWithTypeList, 1 )
                l_STAIRS_DOWN_CELL_TYPE := l_basicPlatormGeographicMapCellType
            ELSEIF l_key:equals_1( l_basicTopViewGeographicMapStrings:f_OTHER )
                l_basicPlatormGeographicMapCellType := BasicTopViewGeographicMapCellType():jinit_BasicTopViewGeographicMapCellType_3( l_basicTopViewGeographicMapStrings:f_OTHER, l_idsWithTypeList, 1 )
                l_OTHER_CELL_TYPE := l_basicPlatormGeographicMapCellType
            ENDIF
        ENDDO
        Self:f_BLOCK_CELL_TYPE := l_BLOCK_CELL_TYPE
        Self:f_OFF_MAP_CELL_TYPE := l_OFF_MAP_CELL_TYPE
        Self:f_FLOOR_CELL_TYPE := l_FLOOR_CELL_TYPE
        Self:f_DOOR_CELL_TYPE := l_DOOR_CELL_TYPE
        Self:f_STAIRS_UP_CELL_TYPE := l_STAIRS_UP_CELL_TYPE
        Self:f_STAIRS_DOWN_CELL_TYPE := l_STAIRS_DOWN_CELL_TYPE
        Self:f_OTHER_CELL_TYPE := l_OTHER_CELL_TYPE
        l_type := JR_I32( Self:f_maxTileId - 1 )
        IF ( l_geographicMapCellTypeArray[ l_type + 1 ] == NIL )
            RaceTrackGeographicMapCellType():jinit_RaceTrackGeographicMapCellType_4( l_commonStrings:f_START, l_type, 1, 0 )
        ELSE
        ENDIF
        l_type := JR_I32( Self:f_maxTileId - 2 )
        IF ( l_geographicMapCellTypeArray[ l_type + 1 ] == NIL )
            RaceTrackGeographicMapCellType():jinit_RaceTrackGeographicMapCellType_4( l_commonStrings:f_START, l_type, 1, 0 )
        ELSE
        ENDIF
   RETURN Self

    
METHOD getStartType_0() CLASS BasicTopViewGeographicMapCellTypeFactory
        RETURN JR_I32( Self:f_maxTileId - 1 )

    
METHOD getEndType_0() CLASS BasicTopViewGeographicMapCellTypeFactory
        RETURN JR_I32( Self:f_maxTileId - 2 )

    
METHOD getEmptyType_0() CLASS BasicTopViewGeographicMapCellTypeFactory
        RETURN Self:f_FLOOR_CELL_TYPE:getTypes_0()[ 1 ]

    
METHOD isPath_1(l_cellType) CLASS BasicTopViewGeographicMapCellTypeFactory
        IF Self:f_FLOOR_CELL_TYPE:isType_1( l_cellType )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD toString_0() CLASS BasicTopViewGeographicMapCellTypeFactory
        RETURN StringMaker():jinit_StringMaker_0():append_1( e"key: WALL/BLOCK_CELL_TYPE: " ):append_1( Self:f_BLOCK_CELL_TYPE:toString_0() ):append_1( e"key: FLOOR_CELL_TYPE: " ):append_1( Self:f_FLOOR_CELL_TYPE:toString_0() ):append_1( e"key: OTHER_CELL_TYPE: " ):append_1( Self:f_OTHER_CELL_TYPE:toString_0() ):append_1( e"key: OFF_MAP_CELL_TYPE: " ):append_1( Self:f_OFF_MAP_CELL_TYPE:toString_0() ):append_1( e"key: DOOR_CELL_TYPE: " ):append_1( Self:f_DOOR_CELL_TYPE:toString_0() ):append_1( e"key: STAIRS_DOWN_CELL_TYPE: " ):append_1( Self:f_STAIRS_DOWN_CELL_TYPE:toString_0() ):append_1( e"key: STAIRS_UP_CELL_TYPE: " ):append_1( Self:f_STAIRS_UP_CELL_TYPE:toString_0() ):toString_0()



