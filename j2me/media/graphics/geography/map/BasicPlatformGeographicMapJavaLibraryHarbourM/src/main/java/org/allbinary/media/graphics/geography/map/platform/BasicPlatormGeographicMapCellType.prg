// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.platform
#include "hbclass.ch"

CREATE CLASS BasicPlatormGeographicMapCellType INHERIT JObject
   VAR f_types
   MESSAGE initFields_BasicPlatormGeographicMapCellType METHOD jm1()
   MESSAGE jinit_BasicPlatormGeographicMapCellType_1 METHOD jm2(l_types)
   METHOD isType_1(l_type)
   METHOD hasType_1(l_type)
ENDCLASS

CREATE CLASS BasicPlatormGeographicMapCellType_jstatics
   METHOD jclinit()
   METHOD createType_1(l_type)
ENDCLASS

FUNCTION BasicPlatormGeographicMapCellType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicPlatormGeographicMapCellType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicPlatormGeographicMapCellType_jstatics
   RETURN Self

METHOD jm1() CLASS BasicPlatormGeographicMapCellType
   BasicPlatormGeographicMapCellType_jcls()
   RETURN Self

    
METHOD createType_1(l_type) CLASS BasicPlatormGeographicMapCellType_jstatics
   LOCAL l_types, l_basicPlatormGeographicMapCellType
        l_types := BasicArrayListS():jinit_BasicArrayListS_1( 1 )
        l_types:add_1( SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( l_type ) )
        l_basicPlatormGeographicMapCellType := BasicPlatormGeographicMapCellType():jinit_BasicPlatormGeographicMapCellType_1( l_types )
        RETURN l_basicPlatormGeographicMapCellType

    
METHOD jm2(l_types) CLASS BasicPlatormGeographicMapCellType
   LOCAL l_size, l_typeArray, l_typeAsInteger, l_type, l_index, jvforN67213
   ::JObject:jinit_JObject_0()
   ::initFields_BasicPlatormGeographicMapCellType()
        l_size := l_types:size_0()
        l_typeArray := JR_NewArray( l_size, 0 )
        l_typeAsInteger := NIL
        l_type := 0
        l_index := 0
        jvforN67213 := .T.
        DO WHILE IIF( jvforN67213, ( jvforN67213 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_typeAsInteger := (l_types:get_1( l_index ))
            l_type := l_typeAsInteger:intValue_0()
            GeographicMapCellType():jinit_GeographicMapCellType_2( l_type, 0 )
            l_typeArray[ l_index + 1 ] := l_type
        ENDDO
        Self:f_types := l_typeArray
   RETURN Self

    
METHOD isType_1(l_type) CLASS BasicPlatormGeographicMapCellType
        RETURN ::hasType_1( l_type:getType_0() )

    
METHOD hasType_1(l_type) CLASS BasicPlatormGeographicMapCellType
   LOCAL l_size, l_index, jvforN67664
        l_size := Len( ::f_types )
        l_index := 0
        jvforN67664 := .T.
        DO WHILE IIF( jvforN67664, ( jvforN67664 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            IF ( Self:f_types[ l_index + 1 ] == l_type )
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.



