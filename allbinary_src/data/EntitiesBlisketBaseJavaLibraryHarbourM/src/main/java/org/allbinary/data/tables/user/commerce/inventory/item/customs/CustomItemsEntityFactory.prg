// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item.customs
#include "hbclass.ch"

CREATE CLASS CustomItemsEntityFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_CustomItemsEntityFactory()
   METHOD jinit_CustomItemsEntityFactory_0()
   METHOD getCustomItemsEntityInstance_0()
ENDCLASS

CREATE CLASS CustomItemsEntityFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CustomItemsEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomItemsEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomItemsEntityFactory_jstatics
    ::f_instance := CustomItemsEntityFactory():jinit_CustomItemsEntityFactory_0()
   RETURN Self

METHOD initFields_CustomItemsEntityFactory() CLASS CustomItemsEntityFactory
   CustomItemsEntityFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS CustomItemsEntityFactory_jstatics
        RETURN CustomItemsEntityFactory_jcls():f_instance

    
METHOD jinit_CustomItemsEntityFactory_0() CLASS CustomItemsEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CustomItemsEntityFactory()
   RETURN Self

    
METHOD getCustomItemsEntityInstance_0() CLASS CustomItemsEntityFactory
   LOCAL jvrv, jvx := "", jvcN71308, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := CustomItemsEntity():jinit_CustomItemsEntity_0()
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



