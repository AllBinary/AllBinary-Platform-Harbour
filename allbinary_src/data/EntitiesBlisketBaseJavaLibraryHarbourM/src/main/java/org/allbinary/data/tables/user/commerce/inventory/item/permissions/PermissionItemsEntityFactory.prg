// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item.permissions
#include "hbclass.ch"

CREATE CLASS PermissionItemsEntityFactory INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_PermissionItemsEntityFactory METHOD jm1()
   MESSAGE jinit_PermissionItemsEntityFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS PermissionItemsEntityFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   MESSAGE getPermissionItemsEntityInstance_0 METHOD jm1()
ENDCLASS

FUNCTION PermissionItemsEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PermissionItemsEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PermissionItemsEntityFactory_jstatics
    ::f_instance := PermissionItemsEntityFactory():jinit_PermissionItemsEntityFactory_0()
   RETURN Self

METHOD jm1() CLASS PermissionItemsEntityFactory
   PermissionItemsEntityFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS PermissionItemsEntityFactory_jstatics
        RETURN PermissionItemsEntityFactory_jcls():f_instance

    
METHOD jm2() CLASS PermissionItemsEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PermissionItemsEntityFactory()
   RETURN Self

    
METHOD jm1() CLASS PermissionItemsEntityFactory_jstatics
   LOCAL l_logUtil, jvrv, jvx := "", jvcN71358, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := PermissionItemsEntity():jinit_PermissionItemsEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71358
            IF ValType( jvcN71358 ) != "C"
                jvcN71358 := JR_Caught( jvcN71358 )
                IF JR_InstanceOf( jvcN71358, "Exception" )
                l_e := jvcN71358
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"PermissionItemsEntityFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71358 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



