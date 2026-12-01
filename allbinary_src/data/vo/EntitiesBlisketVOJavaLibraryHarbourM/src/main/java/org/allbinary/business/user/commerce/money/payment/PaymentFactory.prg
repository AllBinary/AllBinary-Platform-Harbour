// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment
#include "hbclass.ch"

CREATE CLASS PaymentFactory INHERIT JObject
   METHOD initFields_PaymentFactory()
   METHOD jinit_PaymentFactory_0()
ENDCLASS

CREATE CLASS PaymentFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_1(l_request)
ENDCLASS

FUNCTION PaymentFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentFactory_jstatics
   RETURN Self

METHOD initFields_PaymentFactory() CLASS PaymentFactory
   PaymentFactory_jcls()
   RETURN Self

    
METHOD jinit_PaymentFactory_0() CLASS PaymentFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentFactory()
   RETURN Self

    
METHOD getInstance_1(l_request) CLASS PaymentFactory_jstatics
   LOCAL l_logUtil, jvrv, jvx := "", jvcN68881, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := JPayment():jinit_JPayment_1( l_request )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68881
            IF ValType( jvcN68881 ) != "C"
                jvcN68881 := JR_Caught( jvcN68881 )
                IF JR_InstanceOf( jvcN68881, "Exception" )
                l_e := jvcN68881
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_FACTORYERROR )
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"PaymentFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68881 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



