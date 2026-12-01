// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasicTextEmailHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_BasicTextEmailHelperFactory METHOD jm1()
   METHOD jinit_BasicTextEmailHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS BasicTextEmailHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicTextEmailHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTextEmailHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTextEmailHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BasicTextEmailHelperFactory
   BasicTextEmailHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BasicTextEmailHelperFactory_0() CLASS BasicTextEmailHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_BasicTextEmailHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS BasicTextEmailHelperFactory
   LOCAL jvrv, jvx := "", jvcN68458, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := BasicTextEmailHelper():jinit_BasicTextEmailHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68458
            IF ValType( jvcN68458 ) != "C"
                jvcN68458 := JR_Caught( jvcN68458 )
                IF JR_InstanceOf( jvcN68458, "Exception" )
                l_e := jvcN68458
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68458 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



