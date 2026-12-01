// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS AuthenticationHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_AuthenticationHelperFactory METHOD jm1()
   METHOD jinit_AuthenticationHelperFactory_0()
   METHOD getInstance_2_HashMap_PageContext(l_hashMap, l_pageContext)
   MESSAGE getInstance_2_HashMap_HttpServletRequest METHOD jm2(l_hashMap, l_httpServletRequest)
   METHOD getInstance_2(a1, a2)
ENDCLASS

CREATE CLASS AuthenticationHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AuthenticationHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AuthenticationHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AuthenticationHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AuthenticationHelperFactory
   AuthenticationHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_AuthenticationHelperFactory_0() CLASS AuthenticationHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_AuthenticationHelperFactory()
   RETURN Self

    
METHOD getInstance_2_HashMap_PageContext(l_hashMap, l_pageContext) CLASS AuthenticationHelperFactory
   LOCAL jvrv, jvx := "", jvcN69132, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := AuthenticationHelper():jinit_AuthenticationHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69132
            IF ValType( jvcN69132 ) != "C"
                jvcN69132 := JR_Caught( jvcN69132 )
                IF JR_InstanceOf( jvcN69132, "Exception" )
                l_e := jvcN69132
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69132 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD jm2(l_hashMap, l_httpServletRequest) CLASS AuthenticationHelperFactory
   LOCAL jvrv, jvx := "", jvcN69432, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := AuthenticationHelper():jinit_AuthenticationHelper_2( l_hashMap, l_httpServletRequest )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69432
            IF ValType( jvcN69432 ) != "C"
                jvcN69432 := JR_Caught( jvcN69432 )
                IF JR_InstanceOf( jvcN69432, "Exception" )
                l_e := jvcN69432
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69432 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD getInstance_2(a1, a2) CLASS AuthenticationHelperFactory
    IF JR_IsA(a1, "HashMap") .AND. JR_IsA(a2, "PageContext")
        RETURN ::getInstance_2_HashMap_PageContext(a1, a2)
    ENDIF
    IF JR_IsA(a1, "HashMap") .AND. JR_IsA(a2, "HttpServletRequest")
        RETURN ::getInstance_2_HashMap_HttpServletRequest(a1, a2)
    ENDIF
    RETURN ::getInstance_2_HashMap_PageContext(a1, a2)


