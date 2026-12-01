// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS ShippingAddressHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_ShippingAddressHelperFactory METHOD jm1()
   MESSAGE jinit_ShippingAddressHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS ShippingAddressHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingAddressHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingAddressHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingAddressHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ShippingAddressHelperFactory
   ShippingAddressHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS ShippingAddressHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_ShippingAddressHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS ShippingAddressHelperFactory
   LOCAL jvrv, jvx := "", jvcN69213, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ShippingAddressHelper():jinit_ShippingAddressHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69213
            IF ValType( jvcN69213 ) != "C"
                jvcN69213 := JR_Caught( jvcN69213 )
                IF JR_InstanceOf( jvcN69213, "Exception" )
                l_e := jvcN69213
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69213 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



