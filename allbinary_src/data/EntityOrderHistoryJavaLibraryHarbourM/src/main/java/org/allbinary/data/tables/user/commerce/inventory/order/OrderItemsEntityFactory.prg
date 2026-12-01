// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.order
#include "hbclass.ch"

CREATE CLASS OrderItemsEntityFactory INHERIT JObject
   METHOD initFields_OrderItemsEntityFactory()
   METHOD jinit_OrderItemsEntityFactory_0()
ENDCLASS

CREATE CLASS OrderItemsEntityFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OrderItemsEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderItemsEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderItemsEntityFactory_jstatics
   RETURN Self

METHOD initFields_OrderItemsEntityFactory() CLASS OrderItemsEntityFactory
   OrderItemsEntityFactory_jcls()
   RETURN Self

    
METHOD jinit_OrderItemsEntityFactory_0() CLASS OrderItemsEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OrderItemsEntityFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS OrderItemsEntityFactory_jstatics
   LOCAL l_logUtil, jvrv, jvx := "", jvcN71278, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := OrderItemsEntity():jinit_OrderItemsEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71278
            IF ValType( jvcN71278 ) != "C"
                jvcN71278 := JR_Caught( jvcN71278 )
                IF JR_InstanceOf( jvcN71278, "Exception" )
                l_e := jvcN71278
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"OrderItemsEntityFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71278 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



