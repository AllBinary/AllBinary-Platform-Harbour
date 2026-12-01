// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.money.payment
#include "hbclass.ch"

CREATE CLASS PaymentEntityFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_PaymentEntityFactory()
   METHOD jinit_PaymentEntityFactory_0()
   METHOD getPaymentEntityInstance_0()
ENDCLASS

CREATE CLASS PaymentEntityFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PaymentEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentEntityFactory_jstatics
    ::f_instance := PaymentEntityFactory():jinit_PaymentEntityFactory_0()
   RETURN Self

METHOD initFields_PaymentEntityFactory() CLASS PaymentEntityFactory
   PaymentEntityFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS PaymentEntityFactory_jstatics
        RETURN PaymentEntityFactory_jcls():f_instance

    
METHOD jinit_PaymentEntityFactory_0() CLASS PaymentEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentEntityFactory()
   RETURN Self

    
METHOD getPaymentEntityInstance_0() CLASS PaymentEntityFactory
   LOCAL jvrv, jvx := "", jvcN71268, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := PaymentEntity():jinit_PaymentEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71268
            IF ValType( jvcN71268 ) != "C"
                jvcN71268 := JR_Caught( jvcN71268 )
                IF JR_InstanceOf( jvcN71268, "Exception" )
                l_e := jvcN71268
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71268 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



