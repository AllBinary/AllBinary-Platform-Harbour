// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS InitHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   METHOD initFields_InitHelperFactory()
   METHOD jinit_InitHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS InitHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InitHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitHelperFactory_jstatics
   RETURN Self

METHOD initFields_InitHelperFactory() CLASS InitHelperFactory
   InitHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_InitHelperFactory_0() CLASS InitHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_InitHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS InitHelperFactory
   LOCAL jvrv, jvx := "", jvcN68520, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := InitHelper():jinit_InitHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68520
            IF ValType( jvcN68520 ) != "C"
                jvcN68520 := JR_Caught( jvcN68520 )
                IF JR_InstanceOf( jvcN68520, "Exception" )
                l_e := jvcN68520
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68520 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



