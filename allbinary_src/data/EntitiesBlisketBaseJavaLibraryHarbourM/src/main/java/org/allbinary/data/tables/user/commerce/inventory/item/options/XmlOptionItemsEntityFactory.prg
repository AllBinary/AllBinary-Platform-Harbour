// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item.options
#include "hbclass.ch"

CREATE CLASS XmlOptionItemsEntityFactory INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_XmlOptionItemsEntityFactory METHOD jm1()
   METHOD jinit_XmlOptionItemsEntityFactory_0()
   METHOD getXmlOptionItemsEntityInstance_0()
ENDCLASS

CREATE CLASS XmlOptionItemsEntityFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION XmlOptionItemsEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XmlOptionItemsEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XmlOptionItemsEntityFactory_jstatics
    ::f_instance := XmlOptionItemsEntityFactory():jinit_XmlOptionItemsEntityFactory_0()
   RETURN Self

METHOD jm1() CLASS XmlOptionItemsEntityFactory
   XmlOptionItemsEntityFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS XmlOptionItemsEntityFactory_jstatics
        RETURN XmlOptionItemsEntityFactory_jcls():f_instance

    
METHOD jinit_XmlOptionItemsEntityFactory_0() CLASS XmlOptionItemsEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_XmlOptionItemsEntityFactory()
   RETURN Self

    
METHOD getXmlOptionItemsEntityInstance_0() CLASS XmlOptionItemsEntityFactory
   LOCAL jvrv, jvx := "", jvcN71308, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := XmlOptionItemsEntity():jinit_XmlOptionItemsEntity_0()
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



