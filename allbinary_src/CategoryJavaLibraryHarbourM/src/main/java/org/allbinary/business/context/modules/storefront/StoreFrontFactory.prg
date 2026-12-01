// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront
#include "hbclass.ch"

CREATE CLASS StoreFrontFactory INHERIT JObject
   METHOD initFields_StoreFrontFactory()
   METHOD jinit_StoreFrontFactory_0()
ENDCLASS

CREATE CLASS StoreFrontFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_1(l_storeName)
ENDCLASS

FUNCTION StoreFrontFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontFactory_jstatics
   RETURN Self

METHOD initFields_StoreFrontFactory() CLASS StoreFrontFactory
   StoreFrontFactory_jcls()
   RETURN Self

    
METHOD jinit_StoreFrontFactory_0() CLASS StoreFrontFactory
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontFactory()
   RETURN Self

    
METHOD getInstance_1(l_storeName) CLASS StoreFrontFactory_jstatics
   LOCAL l_logUtil, l_storeFronts, jvrv, jvx := "", jvcN72620, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_storeFronts := StoreFrontsEntityFactory_jcls():getInstance_0():getStoreFrontsEntityInstance_0()
            jvrv := l_storeFronts:getStoreFrontInterface_1( l_storeName )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72620
            IF ValType( jvcN72620 ) != "C"
                jvcN72620 := JR_Caught( jvcN72620 )
                IF JR_InstanceOf( jvcN72620, "Exception" )
                l_e := jvcN72620
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_FACTORYERROR )
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"StoreFrontFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN72620 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



