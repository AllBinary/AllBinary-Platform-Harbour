// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BillingAddressHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_BillingAddressHelperFactory METHOD jm1()
   METHOD jinit_BillingAddressHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS BillingAddressHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BillingAddressHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BillingAddressHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BillingAddressHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BillingAddressHelperFactory
   BillingAddressHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BillingAddressHelperFactory_0() CLASS BillingAddressHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_BillingAddressHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS BillingAddressHelperFactory
   LOCAL jvrv, jvx := "", jvcN85845, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := BillingAddressHelper():jinit_BillingAddressHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN85845
            IF ValType( jvcN85845 ) != "C"
                jvcN85845 := JR_Caught( jvcN85845 )
                IF JR_InstanceOf( jvcN85845, "Exception" )
                l_e := jvcN85845
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN85845 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



