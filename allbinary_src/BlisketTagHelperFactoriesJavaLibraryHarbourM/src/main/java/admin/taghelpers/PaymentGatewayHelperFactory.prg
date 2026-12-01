// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS PaymentGatewayHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_PaymentGatewayHelperFactory METHOD jm1()
   METHOD jinit_PaymentGatewayHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS PaymentGatewayHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewayHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS PaymentGatewayHelperFactory
   PaymentGatewayHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_PaymentGatewayHelperFactory_0() CLASS PaymentGatewayHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_PaymentGatewayHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS PaymentGatewayHelperFactory
   LOCAL jvrv, jvx := "", jvcN68895, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := PaymentGatewayHelper():jinit_PaymentGatewayHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68895
            IF ValType( jvcN68895 ) != "C"
                jvcN68895 := JR_Caught( jvcN68895 )
                IF JR_InstanceOf( jvcN68895, "Exception" )
                l_e := jvcN68895
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68895 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



