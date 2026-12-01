// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.money.payment.transaction
#include "hbclass.ch"

CREATE CLASS TransactionEntityFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_TransactionEntityFactory()
   METHOD jinit_TransactionEntityFactory_0()
   METHOD getTransactionEntityInstance_0()
ENDCLASS

CREATE CLASS TransactionEntityFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransactionEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransactionEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransactionEntityFactory_jstatics
    ::f_instance := TransactionEntityFactory():jinit_TransactionEntityFactory_0()
   RETURN Self

METHOD initFields_TransactionEntityFactory() CLASS TransactionEntityFactory
   TransactionEntityFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS TransactionEntityFactory_jstatics
        RETURN TransactionEntityFactory_jcls():f_instance

    
METHOD jinit_TransactionEntityFactory_0() CLASS TransactionEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TransactionEntityFactory()
   RETURN Self

    
METHOD getTransactionEntityInstance_0() CLASS TransactionEntityFactory
   LOCAL jvrv, jvx := "", jvcN71127, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := TransactionEntity():jinit_TransactionEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71127
            IF ValType( jvcN71127 ) != "C"
                jvcN71127 := JR_Caught( jvcN71127 )
                IF JR_InstanceOf( jvcN71127, "Exception" )
                l_e := jvcN71127
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71127 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



