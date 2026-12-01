// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.platform
#include "hbclass.ch"

CREATE CLASS BasicPlatormGeographicMapCellTypeFactory INHERIT GeographicMapCellTypeFactory
   VAR f_enumerationUtil
   VAR f_BLOCK_CELL_TYPE
   VAR f_JUMP_THRU_CELL_TYPE
   VAR f_LADDER_CELL_TYPE
   VAR f_maxTileId INIT 0
   MESSAGE initFields_BasicPlatormGeographi_d53d636f27 METHOD jm1()
   MESSAGE jinit_BasicPlatormGeographicMapC_dfd5a63c93 METHOD jm2(l_tileTypeToTileIdsMap, l_maxTileId)
   METHOD getStartType_0()
   METHOD getEndType_0()
   METHOD getEmptyType_0()
   METHOD isPath_1(l_cellType)
ENDCLASS

CREATE CLASS BasicPlatormGeographicMapCellTypeFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicPlatormGeographicMapCellTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicPlatormGeographicMapCellTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicPlatormGeographicMapCellTypeFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BasicPlatormGeographicMapCellTypeFactory
   BasicPlatormGeographicMapCellTypeFactory_jcls()
    ::f_enumerationUtil := EnumerationUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_tileTypeToTileIdsMap, l_maxTileId) CLASS BasicPlatormGeographicMapCellTypeFactory
   LOCAL l_commonStrings, l_BLOCK_CELL_TYPE, l_JUMP_THRU_CELL_TYPE, l_LADDER_CELL_TYPE, l_PLATFORM, l_JUMP_TRHU, l_LADDER, l_enumeration, l_idsWithTypeList, l_key, l_basicPlatormGeographicMapCellType
   ::GeographicMapCellTypeFactory:jinit_GeographicMapCellTypeFactory_0()
   ::initFields_BasicPlatormGeographi_d53d636f27()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        Self:f_logUtil:putF_3( l_commonStrings:f_START, Self, l_commonStrings:f_INIT )
        Self:f_maxTileId := l_maxTileId
        GeographicMapCellType():jinit_GeographicMapCellType_2( 0, 0 )
        l_BLOCK_CELL_TYPE := BasicPlatormGeographicMapCellType_jcls():createType_1( 1 )
        l_JUMP_THRU_CELL_TYPE := l_BLOCK_CELL_TYPE
        l_LADDER_CELL_TYPE := l_BLOCK_CELL_TYPE
        l_PLATFORM := e"Platform"
        l_JUMP_TRHU := e"JumpThru"
        l_LADDER := e"Ladder"
        l_enumeration := l_tileTypeToTileIdsMap:keys_0()
        l_idsWithTypeList := NIL
        l_key := NIL
        l_basicPlatormGeographicMapCellType := NIL
        DO WHILE Self:f_enumerationUtil:hasMoreElements_1( l_enumeration )
            l_key := Self:f_enumerationUtil:nextElement_1( l_enumeration )
            Self:f_logUtil:putF_3( l_key, Self, l_commonStrings:f_INIT )
            l_idsWithTypeList := l_tileTypeToTileIdsMap:get_1( l_key )
            l_basicPlatormGeographicMapCellType := BasicPlatormGeographicMapCellType():jinit_BasicPlatormGeographicMapCellType_1( l_idsWithTypeList )
            IF l_key:equals_1( l_PLATFORM )
                l_BLOCK_CELL_TYPE := l_basicPlatormGeographicMapCellType
            ENDIF
            IF l_key:equals_1( l_JUMP_TRHU )
                l_JUMP_THRU_CELL_TYPE := l_basicPlatormGeographicMapCellType
            ENDIF
            IF l_key:equals_1( l_LADDER )
                l_LADDER_CELL_TYPE := l_basicPlatormGeographicMapCellType
            ENDIF
        ENDDO
        Self:f_BLOCK_CELL_TYPE := l_BLOCK_CELL_TYPE
        Self:f_JUMP_THRU_CELL_TYPE := l_JUMP_THRU_CELL_TYPE
        Self:f_LADDER_CELL_TYPE := l_LADDER_CELL_TYPE
        GeographicMapCellType():jinit_GeographicMapCellType_2( JR_I32( Self:f_maxTileId - 1 ), 0 )
        GeographicMapCellType():jinit_GeographicMapCellType_2( JR_I32( Self:f_maxTileId - 2 ), 0 )
   RETURN Self

    
METHOD getStartType_0() CLASS BasicPlatormGeographicMapCellTypeFactory
        RETURN JR_I32( Self:f_maxTileId - 1 )

    
METHOD getEndType_0() CLASS BasicPlatormGeographicMapCellTypeFactory
        RETURN JR_I32( Self:f_maxTileId - 2 )

    
METHOD getEmptyType_0() CLASS BasicPlatormGeographicMapCellTypeFactory
        RETURN 0

    
METHOD isPath_1(l_cellType) CLASS BasicPlatormGeographicMapCellTypeFactory
        IF ( l_cellType:getType_0() == 0 )
            RETURN .T.
        ENDIF
        RETURN .F.



