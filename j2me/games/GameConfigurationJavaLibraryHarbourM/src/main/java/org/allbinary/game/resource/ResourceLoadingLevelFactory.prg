// Generated Code Do Not Modify
// package org.allbinary.game.resource
#include "hbclass.ch"

CREATE CLASS ResourceLoadingLevelFactory INHERIT JObject
   VAR f_LOAD_EARLY
   VAR f_LOAD_TOUCH
   VAR f_LOAD_GAME
   VAR f_LEVEL
   VAR f_MAX_LEVEL
   VAR f_LOAD_ALL
   VAR f_RESOURCE_LOADING_LEVEL_ARRAY
   MESSAGE initFields_ResourceLoadingLevelFactory METHOD jm1()
   METHOD jinit_ResourceLoadingLevelFactory_0()
   METHOD getLevelString_1(l_level)
ENDCLASS

CREATE CLASS ResourceLoadingLevelFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ResourceLoadingLevelFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResourceLoadingLevelFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResourceLoadingLevelFactory_jstatics
    ::f_instance := ResourceLoadingLevelFactory():jinit_ResourceLoadingLevelFactory_0()
   RETURN Self

METHOD jm1() CLASS ResourceLoadingLevelFactory
   ResourceLoadingLevelFactory_jcls()
    ::f_LOAD_EARLY := ResourceLoadingLevel():jinit_ResourceLoadingLevel_2( e"Load Early", Integer_jcls():f_MAX_VALUE )
    ::f_LOAD_TOUCH := ResourceLoadingLevel():jinit_ResourceLoadingLevel_2( e"Load Touch", JR_I32( Integer_jcls():f_MAX_VALUE - 1 ) )
    ::f_LOAD_GAME := ResourceLoadingLevel():jinit_ResourceLoadingLevel_2( e"Load Game", JR_I32( Integer_jcls():f_MAX_VALUE - 2 ) )
    ::f_LEVEL := ResourceLoadingLevel():jinit_ResourceLoadingLevel_2( e"Level", JR_I32( Integer_jcls():f_MAX_VALUE - 99 ) )
    ::f_MAX_LEVEL := ResourceLoadingLevel():jinit_ResourceLoadingLevel_2( e"Max Level", JR_I32( Integer_jcls():f_MAX_VALUE - 100 ) )
    ::f_LOAD_ALL := ResourceLoadingLevel():jinit_ResourceLoadingLevel_2( e"Load All", JR_I32( - ( 1 ) ) )
    ::f_RESOURCE_LOADING_LEVEL_ARRAY := { Self:f_LOAD_ALL, Self:f_MAX_LEVEL, Self:f_LEVEL, Self:f_LOAD_GAME, Self:f_LOAD_TOUCH, Self:f_LOAD_EARLY }
   RETURN Self

METHOD jinit_ResourceLoadingLevelFactory_0() CLASS ResourceLoadingLevelFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ResourceLoadingLevelFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ResourceLoadingLevelFactory_jstatics
        RETURN ResourceLoadingLevelFactory_jcls():f_instance

    
METHOD getLevelString_1(l_level) CLASS ResourceLoadingLevelFactory
   LOCAL l_index, jvforN66742
        l_index := 0
        jvforN66742 := .T.
        DO WHILE IIF( jvforN66742, ( jvforN66742 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( Self:f_RESOURCE_LOADING_LEVEL_ARRAY ) ) )
            IF ( l_level == Self:f_RESOURCE_LOADING_LEVEL_ARRAY[ l_index + 1 ]:getLevel_0() )
                RETURN Self:f_RESOURCE_LOADING_LEVEL_ARRAY[ l_index + 1 ]:getName_0()
            ENDIF
        ENDDO
        RETURN Integer_jcls():toString_1( l_level )



