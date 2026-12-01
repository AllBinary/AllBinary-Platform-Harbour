// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item.options
#include "hbclass.ch"

CREATE CLASS BasicOptionItemsEntityFactory INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_BasicOptionItemsEntityFactory METHOD jm1()
   MESSAGE jinit_BasicOptionItemsEntityFactory_0 METHOD jm2()
   MESSAGE getBasicOptionItemsEntityInstance_0 METHOD jm3()
ENDCLASS

CREATE CLASS BasicOptionItemsEntityFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicOptionItemsEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicOptionItemsEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicOptionItemsEntityFactory_jstatics
    ::f_instance := BasicOptionItemsEntityFactory():jinit_BasicOptionItemsEntityFactory_0()
   RETURN Self

METHOD jm1() CLASS BasicOptionItemsEntityFactory
   BasicOptionItemsEntityFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicOptionItemsEntityFactory_jstatics
        RETURN BasicOptionItemsEntityFactory_jcls():f_instance

    
METHOD jm2() CLASS BasicOptionItemsEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicOptionItemsEntityFactory()
   RETURN Self

    
METHOD jm3() CLASS BasicOptionItemsEntityFactory
   LOCAL jvrv, jvx := "", jvcN71308, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := BasicOptionItemsEntity():jinit_BasicOptionItemsEntity_0()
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



