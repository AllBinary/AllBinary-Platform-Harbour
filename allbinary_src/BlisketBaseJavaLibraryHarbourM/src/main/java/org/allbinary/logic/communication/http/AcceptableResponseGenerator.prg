// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http
#include "hbclass.ch"

CREATE CLASS AcceptableResponseGenerator INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_AcceptableResponseGenerator METHOD jm1()
   METHOD jinit_AcceptableResponseGenerator_0()
   METHOD get_1(l_httpServletRequest)
ENDCLASS

CREATE CLASS AcceptableResponseGenerator_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AcceptableResponseGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AcceptableResponseGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AcceptableResponseGenerator_jstatics
    ::f_instance := AcceptableResponseGenerator():jinit_AcceptableResponseGenerator_0()
   RETURN Self

METHOD jm1() CLASS AcceptableResponseGenerator
   AcceptableResponseGenerator_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS AcceptableResponseGenerator_jstatics
        RETURN AcceptableResponseGenerator_jcls():f_instance

    
METHOD jinit_AcceptableResponseGenerator_0() CLASS AcceptableResponseGenerator
   ::JObject:jinit_JObject_0()
   ::initFields_AcceptableResponseGenerator()
   RETURN Self

    
METHOD get_1(l_httpServletRequest) CLASS AcceptableResponseGenerator
   LOCAL l_commonStrings, l_acceptableResponseUtil, l_acceptable, l_result, l_size, l_index, jvforN68748, jvrv, jvx := "", jvcN68410, l_e
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_acceptableResponseUtil := AcceptableResponseUtil_jcls():getInstance_0()
            l_acceptable := l_httpServletRequest:getHeader_1( e"accept" )
            l_result := l_acceptableResponseUtil:getTagName_1( 0 )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTP )
                Self:f_logUtil:putF_3( ( e"Request Type: " + l_acceptable ), Self, l_commonStrings:f_GET )
            ENDIF
            IF ( l_acceptable != NIL )
                l_size := l_acceptableResponseUtil:size_0()
                l_index := 0
                jvforN68748 := .T.
                DO WHILE IIF( jvforN68748, ( jvforN68748 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    IF ( l_acceptable:compareTo_1( l_acceptableResponseUtil:get_1( l_index ) ) == 0 )
                        l_result := l_acceptableResponseUtil:getTagName_1( l_index )
                    ENDIF
                ENDDO
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTP )
                Self:f_logUtil:putF_3( ( e"Response Type: " + l_result ), Self, l_commonStrings:f_GET )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68410
            IF ValType( jvcN68410 ) != "C"
                jvcN68410 := JR_Caught( jvcN68410 )
                IF JR_InstanceOf( jvcN68410, "Exception" )
                l_e := jvcN68410
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN68410 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



