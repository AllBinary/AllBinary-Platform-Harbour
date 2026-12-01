// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS ShippingHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   METHOD initFields_ShippingHelperFactory()
   METHOD jinit_ShippingHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS ShippingHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingHelperFactory_jstatics
   RETURN Self

METHOD initFields_ShippingHelperFactory() CLASS ShippingHelperFactory
   ShippingHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_ShippingHelperFactory_0() CLASS ShippingHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_ShippingHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS ShippingHelperFactory
   LOCAL jvrv, jvx := "", jvcN69211, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ShippingHelper():jinit_ShippingHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69211
            IF ValType( jvcN69211 ) != "C"
                jvcN69211 := JR_Caught( jvcN69211 )
                IF JR_InstanceOf( jvcN69211, "Exception" )
                l_e := jvcN69211
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69211 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



