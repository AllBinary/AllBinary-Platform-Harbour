// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.order
#include "hbclass.ch"

CREATE CLASS OrderHistoryFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_OrderHistoryFactory()
   METHOD jinit_OrderHistoryFactory_0()
ENDCLASS

CREATE CLASS OrderHistoryFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_1(l_id)
ENDCLASS

FUNCTION OrderHistoryFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderHistoryFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderHistoryFactory_jstatics
   RETURN Self

METHOD initFields_OrderHistoryFactory() CLASS OrderHistoryFactory
   OrderHistoryFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_OrderHistoryFactory_0() CLASS OrderHistoryFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OrderHistoryFactory()
   RETURN Self

    
METHOD getInstance_1(l_id) CLASS OrderHistoryFactory_jstatics
   LOCAL l_logUtil, l_orderHistoryEntityInterface, jvrv, jvx := "", jvcN73004, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_orderHistoryEntityInterface := OrderHistoryEntity():jinit_OrderHistoryEntity_0()
            jvrv := l_orderHistoryEntityInterface:getOrder_1( l_id )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73004
            IF ValType( jvcN73004 ) != "C"
                jvcN73004 := JR_Caught( jvcN73004 )
                IF JR_InstanceOf( jvcN73004, "Exception" )
                l_e := jvcN73004
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_FACTORYERROR )
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"OrderHistoryFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN73004 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



