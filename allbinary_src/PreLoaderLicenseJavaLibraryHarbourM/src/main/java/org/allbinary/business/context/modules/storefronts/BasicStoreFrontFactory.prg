// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefronts
#include "hbclass.ch"

CREATE CLASS BasicStoreFrontFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_BasicStoreFrontFactory()
   METHOD jinit_BasicStoreFrontFactory_0()
   METHOD getInstance_1(l_storeName)
ENDCLASS

CREATE CLASS BasicStoreFrontFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicStoreFrontFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicStoreFrontFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicStoreFrontFactory_jstatics
    ::f_instance := BasicStoreFrontFactory():jinit_BasicStoreFrontFactory_0()
   RETURN Self

METHOD initFields_BasicStoreFrontFactory() CLASS BasicStoreFrontFactory
   BasicStoreFrontFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicStoreFrontFactory_jstatics
        RETURN BasicStoreFrontFactory_jcls():f_instance

    
METHOD jinit_BasicStoreFrontFactory_0() CLASS BasicStoreFrontFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicStoreFrontFactory()
   RETURN Self

    
METHOD getInstance_1(l_storeName) CLASS BasicStoreFrontFactory
   LOCAL l_storeFronts, jvrv, jvx := "", jvcN70845, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_storeFronts := BasicStoreFrontsEntity():jinit_BasicStoreFrontsEntity_0()
            jvrv := l_storeFronts:getStoreFrontInterface_1( l_storeName )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70845
            IF ValType( jvcN70845 ) != "C"
                jvcN70845 := JR_Caught( jvcN70845 )
                IF JR_InstanceOf( jvcN70845, "Exception" )
                l_e := jvcN70845
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_FACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN70845 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



