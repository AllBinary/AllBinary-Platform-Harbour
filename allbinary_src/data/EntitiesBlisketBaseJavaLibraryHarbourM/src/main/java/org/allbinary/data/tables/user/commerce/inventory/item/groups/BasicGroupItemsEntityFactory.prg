// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item.groups
#include "hbclass.ch"

CREATE CLASS BasicGroupItemsEntityFactory INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_BasicGroupItemsEntityFactory METHOD jm1()
   MESSAGE jinit_BasicGroupItemsEntityFactory_0 METHOD jm2()
   METHOD getBasicGroupItemsEntityInstance_0()
ENDCLASS

CREATE CLASS BasicGroupItemsEntityFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicGroupItemsEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGroupItemsEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGroupItemsEntityFactory_jstatics
    ::f_instance := BasicGroupItemsEntityFactory():jinit_BasicGroupItemsEntityFactory_0()
   RETURN Self

METHOD jm1() CLASS BasicGroupItemsEntityFactory
   BasicGroupItemsEntityFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicGroupItemsEntityFactory_jstatics
        RETURN BasicGroupItemsEntityFactory_jcls():f_instance

    
METHOD jm2() CLASS BasicGroupItemsEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicGroupItemsEntityFactory()
   RETURN Self

    
METHOD getBasicGroupItemsEntityInstance_0() CLASS BasicGroupItemsEntityFactory
   LOCAL jvrv, jvx := "", jvcN71308, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := BasicGroupItemsEntity():jinit_BasicGroupItemsEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71308
            IF ValType( jvcN71308 ) != "C"
                jvcN71308 := JR_Caught( jvcN71308 )
                IF JR_InstanceOf( jvcN71308, "Exception" )
                l_e := jvcN71308
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71308 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



