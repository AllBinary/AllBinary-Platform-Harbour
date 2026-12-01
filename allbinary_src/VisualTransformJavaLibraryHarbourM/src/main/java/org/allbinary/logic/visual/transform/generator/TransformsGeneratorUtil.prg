// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.generator
#include "hbclass.ch"

CREATE CLASS TransformsGeneratorUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_TransformsGeneratorUtil()
   METHOD jinit_TransformsGeneratorUtil_0()
   METHOD generateComponentsFromObjectConfig_3(l_abeClientInformation, l_transformInfoInterface, l_group)
   METHOD generateComponentsFromObjectConfig_4(l_abeClientInformation, l_transformInfoObjectConfigInterface, l_transformInfoInterface, l_group)
ENDCLASS

CREATE CLASS TransformsGeneratorUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransformsGeneratorUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformsGeneratorUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformsGeneratorUtil_jstatics
    ::f_instance := TransformsGeneratorUtil():jinit_TransformsGeneratorUtil_0()
   RETURN Self

METHOD initFields_TransformsGeneratorUtil() CLASS TransformsGeneratorUtil
   TransformsGeneratorUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS TransformsGeneratorUtil_jstatics
        RETURN TransformsGeneratorUtil_jcls():f_instance

    
METHOD jinit_TransformsGeneratorUtil_0() CLASS TransformsGeneratorUtil
   ::JObject:jinit_JObject_0()
   ::initFields_TransformsGeneratorUtil()
   RETURN Self

    
METHOD generateComponentsFromObjectConfig_3(l_abeClientInformation, l_transformInfoInterface, l_group) CLASS TransformsGeneratorUtil
   LOCAL l_transformInfoObjectConfigInterface, l_result
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Started Group: " + l_group ), Self, e"generateComponentsFromObjectConfig(2)" )
        ENDIF
        l_transformInfoObjectConfigInterface := l_transformInfoInterface:getObjectConfigInterface_0()
        l_result := ::generateComponentsFromObjectConfig_4( l_abeClientInformation, l_transformInfoObjectConfigInterface, l_transformInfoInterface, l_group )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"End Group: " + l_group ), Self, e"generateComponentsFromObjectConfig(2)" )
        ENDIF
        RETURN l_result

    
METHOD generateComponentsFromObjectConfig_4(l_abeClientInformation, l_transformInfoObjectConfigInterface, l_transformInfoInterface, l_group) CLASS TransformsGeneratorUtil
   LOCAL l_transformInfoObjectConfigComponentVector, l_stringBuffer, l_size, l_index, jvforN70649, l_transformInfoObjectConfigComponent
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Started Group: " + l_group ), Self, e"generateComponentsFromObjectConfig()" )
        ENDIF
        l_transformInfoObjectConfigComponentVector := l_transformInfoObjectConfigInterface:getTransformsGroup_1( l_group )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Processing " )
            l_stringBuffer:appendint_1( l_transformInfoObjectConfigComponentVector:size_0() )
            l_stringBuffer:append_1( e" Components Group: " )
            l_stringBuffer:append_1( l_group )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"generateComponentsFromObjectConfig()" )
        ENDIF
        IF ( l_transformInfoObjectConfigComponentVector:size_0() < 1 )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No Pages Generated For Template." ) ) )
        ENDIF
        l_size := l_transformInfoObjectConfigComponentVector:size_0()
        l_index := 0
        jvforN70649 := .T.
        DO WHILE IIF( jvforN70649, ( jvforN70649 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_transformInfoObjectConfigComponent := l_transformInfoObjectConfigComponentVector:get_1( l_index )
            TransformGeneratorUtil_jcls():getInstance_0():generate_3( l_abeClientInformation, l_transformInfoObjectConfigComponent, l_transformInfoInterface )
        ENDDO
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Done Group: " + l_group ), Self, e"generateComponentsFromObjectConfig()" )
        ENDIF
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"<!-- Generated all template views successfully for View: " )
        l_stringBuffer:append_1( l_transformInfoInterface:getName_0() )
        l_stringBuffer:append_1( e"-->" )
        RETURN l_stringBuffer:toString_0()



