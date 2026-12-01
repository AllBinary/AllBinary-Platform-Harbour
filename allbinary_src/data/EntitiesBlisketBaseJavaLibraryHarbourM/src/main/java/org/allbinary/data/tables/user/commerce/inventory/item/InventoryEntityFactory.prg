// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item
#include "hbclass.ch"

CREATE CLASS InventoryEntityFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_InventoryEntityFactory()
   METHOD jinit_InventoryEntityFactory_0()
   METHOD getInventoryEntityInstance_0()
ENDCLASS

CREATE CLASS InventoryEntityFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InventoryEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryEntityFactory_jstatics
    ::f_instance := InventoryEntityFactory():jinit_InventoryEntityFactory_0()
   RETURN Self

METHOD initFields_InventoryEntityFactory() CLASS InventoryEntityFactory
   InventoryEntityFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS InventoryEntityFactory_jstatics
        RETURN InventoryEntityFactory_jcls():f_instance

    
METHOD jinit_InventoryEntityFactory_0() CLASS InventoryEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_InventoryEntityFactory()
   RETURN Self

    
METHOD getInventoryEntityInstance_0() CLASS InventoryEntityFactory
   LOCAL jvrv, jvx := "", jvcN71733, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := InventoryEntity():jinit_InventoryEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71733
            IF ValType( jvcN71733 ) != "C"
                jvcN71733 := JR_Caught( jvcN71733 )
                IF JR_InstanceOf( jvcN71733, "Exception" )
                l_e := jvcN71733
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"getInventoryEntityInstance()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71733 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



