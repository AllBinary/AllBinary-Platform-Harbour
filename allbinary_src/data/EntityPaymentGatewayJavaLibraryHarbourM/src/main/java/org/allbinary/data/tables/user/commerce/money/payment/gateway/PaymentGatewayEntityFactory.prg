// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.money.payment.gateway
#include "hbclass.ch"

CREATE CLASS PaymentGatewayEntityFactory INHERIT JObject
   MESSAGE initFields_PaymentGatewayEntityFactory METHOD jm1()
   METHOD jinit_PaymentGatewayEntityFactory_0()
ENDCLASS

CREATE CLASS PaymentGatewayEntityFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PaymentGatewayEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayEntityFactory_jstatics
   RETURN Self

METHOD jm1() CLASS PaymentGatewayEntityFactory
   PaymentGatewayEntityFactory_jcls()
   RETURN Self

    
METHOD jinit_PaymentGatewayEntityFactory_0() CLASS PaymentGatewayEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentGatewayEntityFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS PaymentGatewayEntityFactory_jstatics
   LOCAL l_logUtil, jvrv, jvx := "", jvcN71492, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := PaymentGatewayEntity():jinit_PaymentGatewayEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71492
            IF ValType( jvcN71492 ) != "C"
                jvcN71492 := JR_Caught( jvcN71492 )
                IF JR_InstanceOf( jvcN71492, "Exception" )
                l_e := jvcN71492
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"PaymentGatewayEntityFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71492 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



