// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS StaticPathGenerator INHERIT JObject
   VAR f_logUtil
   VAR f_basicArrayListUtil
   METHOD initFields_StaticPathGenerator()
   METHOD jifaces()
   METHOD jinit_StaticPathGenerator_0()
   METHOD init_2(l_geographicMapInterface, l_totalPaths)
   METHOD getGeographicMapCellPositionList_ab5a3b671a(l_geographicMapCellPositionFactory, l_pathList)
   METHOD createList_4(l_geographicMapInterface, l_geographicMapCellHistory, l_pathFindingInfo, l_totalPaths)
ENDCLASS

CREATE CLASS StaticPathGenerator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StaticPathGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StaticPathGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StaticPathGenerator_jstatics
   RETURN Self

METHOD initFields_StaticPathGenerator() CLASS StaticPathGenerator
   StaticPathGenerator_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicArrayListUtil := BasicArrayListUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS StaticPathGenerator
   RETURN " PathGeneratorInterface " + ::JObject:jifaces()

    
METHOD jinit_StaticPathGenerator_0() CLASS StaticPathGenerator
   ::JObject:jinit_JObject_0()
   ::initFields_StaticPathGenerator()
        PreLogUtil_jcls():put_3( e"Using Static Path Finding", Self, CommonStrings_jcls():getInstance_0():f_CONSTRUCTOR )
   RETURN Self

    
METHOD init_2(l_geographicMapInterface, l_totalPaths) CLASS StaticPathGenerator
    RETURN NIL

    
METHOD getGeographicMapCellPositionList_ab5a3b671a(l_geographicMapCellPositionFactory, l_pathList) CLASS StaticPathGenerator
   LOCAL l_list, l_size, l_basicGeographicMapCellPosition, l_geographicMapCellPosition, l_index, jvforN71610
        l_list := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := l_pathList:size_0()
        l_basicGeographicMapCellPosition := NIL
        l_geographicMapCellPosition := NIL
        l_index := 0
        jvforN71610 := .T.
        DO WHILE IIF( jvforN71610, ( jvforN71610 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_basicGeographicMapCellPosition := l_pathList:get_1( l_index )
            l_geographicMapCellPosition := l_geographicMapCellPositionFactory:getAt_2( l_basicGeographicMapCellPosition:getColumn_0(), l_basicGeographicMapCellPosition:getRow_0() )
            l_list:add_1( l_geographicMapCellPosition )
        ENDDO
        RETURN l_list

    
METHOD createList_4(l_geographicMapInterface, l_geographicMapCellHistory, l_pathFindingInfo, l_totalPaths) CLASS StaticPathGenerator
   LOCAL l_commonStrings, l_pathCacheFactory, l_mapIdInteger, l_list, l_smallIntegerSingletonFactory, l_geographicMapCellPositionFactory, l_id, l_basicList, l_size, l_pathList, l_index, jvforN72565, jvrv, jvx := "", jvcN71998, l_e
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_pathCacheFactory := PathCacheFactory_jcls():getInstance_0()
            l_mapIdInteger := l_geographicMapInterface:getAllBinaryTiledLayer_0():getDataId_0()
            l_list := l_pathCacheFactory:getOrCreate_1( l_mapIdInteger )
            IF ( JR_Eq( l_list, Self:f_basicArrayListUtil:getImmutableInstance_0() ) )
                l_list := BasicArrayListD():jinit_BasicArrayListD_0()
                l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
                l_geographicMapCellPositionFactory := l_geographicMapInterface:getGeographicMapCellPositionFactory_0()
                l_id := JR_I32( PathData_jcls():getInstance_0():f_OFFSET + l_mapIdInteger:intValue_0() )
                l_basicList := l_pathCacheFactory:getOrCreate_1( l_smallIntegerSingletonFactory:getAt_1( l_id ) )
                l_size := l_basicList:size_0()
                l_pathList := NIL
                l_index := 0
                jvforN72565 := .T.
                DO WHILE IIF( jvforN72565, ( jvforN72565 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    l_pathList := ::getGeographicMapCellPositionList_ab5a3b671a( l_geographicMapCellPositionFactory, l_basicList:get_1( l_index ) )
                    l_list:add_1( l_pathList )
                ENDDO
                l_pathCacheFactory:add_2( l_mapIdInteger, l_list )
                l_pathCacheFactory:remove_1( l_smallIntegerSingletonFactory:getAt_1( l_id ) )
            ENDIF
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Using Cached Path(s): " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_list ) ):toString_0(), Self, l_commonStrings:f_GET_INSTANCE )
            jvrv := l_list
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71998
            IF ValType( jvcN71998 ) != "C"
                jvcN71998 := JR_Caught( jvcN71998 )
                IF JR_InstanceOf( jvcN71998, "Exception" )
                l_e := jvcN71998
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            RETURN BasicArrayListD():jinit_BasicArrayListD_0()
                ELSE
                    Break( jvcN71998 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



