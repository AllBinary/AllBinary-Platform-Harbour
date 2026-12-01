// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS AuthenticationRequestHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_AuthenticationRequest_0806960236 METHOD jm1()
   MESSAGE jinit_AuthenticationRequestHelperFactory_0 METHOD jm2()
   MESSAGE getInstance_2_HashMap_PageContext METHOD jm3(l_hashMap, l_pageContext)
   MESSAGE getInstance_2_HashMap_HttpServletRequest METHOD jm4(l_hashMap, l_httpServletRequest)
   METHOD getInstance_2(a1, a2)
ENDCLASS

CREATE CLASS AuthenticationRequestHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AuthenticationRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AuthenticationRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AuthenticationRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AuthenticationRequestHelperFactory
   AuthenticationRequestHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS AuthenticationRequestHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_AuthenticationRequest_0806960236()
   RETURN Self

    
METHOD jm3(l_hashMap, l_pageContext) CLASS AuthenticationRequestHelperFactory
   LOCAL jvrv, jvx := "", jvcN68875, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := AuthenticationRequestHelper():jinit_AuthenticationRequestHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68875
            IF ValType( jvcN68875 ) != "C"
                jvcN68875 := JR_Caught( jvcN68875 )
                IF JR_InstanceOf( jvcN68875, "Exception" )
                l_e := jvcN68875
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68875 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD jm4(l_hashMap, l_httpServletRequest) CLASS AuthenticationRequestHelperFactory
   LOCAL jvrv, jvx := "", jvcN69175, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := AuthenticationRequestHelper():jinit_AuthenticationRequestHelper_2( l_hashMap, l_httpServletRequest )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69175
            IF ValType( jvcN69175 ) != "C"
                jvcN69175 := JR_Caught( jvcN69175 )
                IF JR_InstanceOf( jvcN69175, "Exception" )
                l_e := jvcN69175
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69175 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD getInstance_2(a1, a2) CLASS AuthenticationRequestHelperFactory
    IF JR_IsA(a1, "HashMap") .AND. JR_IsA(a2, "PageContext")
        RETURN ::getInstance_2_HashMap_PageContext(a1, a2)
    ENDIF
    IF JR_IsA(a1, "HashMap") .AND. JR_IsA(a2, "HttpServletRequest")
        RETURN ::getInstance_2_HashMap_HttpServletRequest(a1, a2)
    ENDIF
    RETURN ::getInstance_2_HashMap_PageContext(a1, a2)


