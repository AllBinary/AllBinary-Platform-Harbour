// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.order
#include "hbclass.ch"

CREATE CLASS OrderHistoryEntityFactory INHERIT JObject
   METHOD initFields_OrderHistoryEntityFactory()
   METHOD jinit_OrderHistoryEntityFactory_0()
ENDCLASS

CREATE CLASS OrderHistoryEntityFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OrderHistoryEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderHistoryEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderHistoryEntityFactory_jstatics
   RETURN Self

METHOD initFields_OrderHistoryEntityFactory() CLASS OrderHistoryEntityFactory
   OrderHistoryEntityFactory_jcls()
   RETURN Self

    
METHOD jinit_OrderHistoryEntityFactory_0() CLASS OrderHistoryEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OrderHistoryEntityFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS OrderHistoryEntityFactory_jstatics
   LOCAL l_logUtil, jvrv, jvx := "", jvcN71857, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := OrderHistoryEntity():jinit_OrderHistoryEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71857
            IF ValType( jvcN71857 ) != "C"
                jvcN71857 := JR_Caught( jvcN71857 )
                IF JR_InstanceOf( jvcN71857, "Exception" )
                l_e := jvcN71857
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"OrderHistoryEntityFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71857 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



