// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS QuoteRequestHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   METHOD initFields_QuoteRequestHelperFactory()
   METHOD jinit_QuoteRequestHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS QuoteRequestHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION QuoteRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := QuoteRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS QuoteRequestHelperFactory_jstatics
   RETURN Self

METHOD initFields_QuoteRequestHelperFactory() CLASS QuoteRequestHelperFactory
   QuoteRequestHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_QuoteRequestHelperFactory_0() CLASS QuoteRequestHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_QuoteRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS QuoteRequestHelperFactory
   LOCAL jvrv, jvx := "", jvcN69479, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := QuoteRequestHelper():jinit_QuoteRequestHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69479
            IF ValType( jvcN69479 ) != "C"
                jvcN69479 := JR_Caught( jvcN69479 )
                IF JR_InstanceOf( jvcN69479, "Exception" )
                l_e := jvcN69479
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69479 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



