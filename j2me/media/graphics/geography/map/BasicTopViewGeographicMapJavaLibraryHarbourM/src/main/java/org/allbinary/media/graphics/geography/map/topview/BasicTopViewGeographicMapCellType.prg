// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.topview
#include "hbclass.ch"

CREATE CLASS BasicTopViewGeographicMapCellType INHERIT JObject
   VAR f_logUtil
   VAR f_name
   VAR f_cost INIT 0
   VAR f_types
   MESSAGE initFields_BasicTopViewGeographicMapCellType METHOD jm1()
   MESSAGE jinit_BasicTopViewGeographicMapCellType_3 METHOD jm2(l_name, l_types, l_cost)
   METHOD isType_1(l_type)
   METHOD hasType_1(l_type)
   METHOD getTypes_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS BasicTopViewGeographicMapCellType_jstatics
   METHOD jclinit()
   METHOD createType_3(l_name, l_type, l_cost)
ENDCLASS

FUNCTION BasicTopViewGeographicMapCellType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTopViewGeographicMapCellType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTopViewGeographicMapCellType_jstatics
   RETURN Self

METHOD jm1() CLASS BasicTopViewGeographicMapCellType
   BasicTopViewGeographicMapCellType_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD createType_3(l_name, l_type, l_cost) CLASS BasicTopViewGeographicMapCellType_jstatics
   LOCAL l_types
        l_types := BasicArrayListS():jinit_BasicArrayListS_1( 1 )
        l_types:add_1( l_type )
        RETURN BasicTopViewGeographicMapCellType():jinit_BasicTopViewGeographicMapCellType_3( l_name, l_types, l_cost )

    
METHOD jm2(l_name, l_types, l_cost) CLASS BasicTopViewGeographicMapCellType
   LOCAL l_size, l_typeArray, l_typeAsInteger, l_type, l_index, jvforN68328
   ::JObject:jinit_JObject_0()
   ::initFields_BasicTopViewGeographicMapCellType()
        l_size := l_types:size_0()
        l_typeArray := JR_NewArray( l_size, 0 )
        l_typeAsInteger := NIL
        l_type := 0
        l_index := 0
        jvforN68328 := .T.
        DO WHILE IIF( jvforN68328, ( jvforN68328 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_typeAsInteger := (l_types:get_1( l_index ))
            l_type := l_typeAsInteger:intValue_0()
            IF ( GeographicMapCellTypeFactory_jcls():getInstance_0():getGeographicMapCellTypeArray_0()[ l_type + 1 ] == NIL )
                RaceTrackGeographicMapCellType():jinit_RaceTrackGeographicMapCellType_4( l_name, l_type, l_cost, 0 )
            ELSE
            ENDIF
            l_typeArray[ l_index + 1 ] := l_type
        ENDDO
        Self:f_name := l_name
        Self:f_cost := l_cost
        Self:f_types := l_typeArray
   RETURN Self

    
METHOD isType_1(l_type) CLASS BasicTopViewGeographicMapCellType
        RETURN ::hasType_1( l_type:getType_0() )

    
METHOD hasType_1(l_type) CLASS BasicTopViewGeographicMapCellType
   LOCAL l_size, l_index, jvforN68956
        l_size := Len( Self:f_types )
        l_index := 0
        jvforN68956 := .T.
        DO WHILE IIF( jvforN68956, ( jvforN68956 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            IF ( Self:f_types[ l_index + 1 ] == l_type )
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.

    
METHOD getTypes_0() CLASS BasicTopViewGeographicMapCellType
        RETURN Self:f_types

    
METHOD toString_0() CLASS BasicTopViewGeographicMapCellType
   LOCAL l_stringMaker, l_size, l_index, jvforN69285
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        l_size := Len( Self:f_types )
        l_index := 0
        jvforN69285 := .T.
        DO WHILE IIF( jvforN69285, ( jvforN69285 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_stringMaker:appendint_1( Self:f_types[ l_index + 1 ] ):append_1( CommonSeps_jcls():getInstance_0():f_COMMA )
        ENDDO
        RETURN l_stringMaker:toString_0()



