// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.money.payment.transaction
#include "hbclass.ch"

CREATE CLASS TransactionResultEntityFactory INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_TransactionResultEntityFactory METHOD jm1()
   MESSAGE jinit_TransactionResultEntityFactory_0 METHOD jm2()
   MESSAGE getTransactionResultEntityInstance_0 METHOD jm3()
ENDCLASS

CREATE CLASS TransactionResultEntityFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransactionResultEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransactionResultEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransactionResultEntityFactory_jstatics
    ::f_instance := TransactionResultEntityFactory():jinit_TransactionResultEntityFactory_0()
   RETURN Self

METHOD jm1() CLASS TransactionResultEntityFactory
   TransactionResultEntityFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS TransactionResultEntityFactory_jstatics
        RETURN TransactionResultEntityFactory_jcls():f_instance

    
METHOD jm2() CLASS TransactionResultEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TransactionResultEntityFactory()
   RETURN Self

    
METHOD jm3() CLASS TransactionResultEntityFactory
   LOCAL jvrv, jvx := "", jvcN71285, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := TransactionResultEntity():jinit_TransactionResultEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71285
            IF ValType( jvcN71285 ) != "C"
                jvcN71285 := JR_Caught( jvcN71285 )
                IF JR_InstanceOf( jvcN71285, "Exception" )
                l_e := jvcN71285
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71285 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



