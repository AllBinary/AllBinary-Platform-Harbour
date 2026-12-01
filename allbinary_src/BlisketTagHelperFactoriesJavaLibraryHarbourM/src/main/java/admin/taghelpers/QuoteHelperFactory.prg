// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS QuoteHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   METHOD initFields_QuoteHelperFactory()
   METHOD jinit_QuoteHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS QuoteHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION QuoteHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := QuoteHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS QuoteHelperFactory_jstatics
   RETURN Self

METHOD initFields_QuoteHelperFactory() CLASS QuoteHelperFactory
   QuoteHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_QuoteHelperFactory_0() CLASS QuoteHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_QuoteHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS QuoteHelperFactory
   LOCAL jvrv, jvx := "", jvcN69312, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := QuoteHelper():jinit_QuoteHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69312
            IF ValType( jvcN69312 ) != "C"
                jvcN69312 := JR_Caught( jvcN69312 )
                IF JR_InstanceOf( jvcN69312, "Exception" )
                l_e := jvcN69312
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69312 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



