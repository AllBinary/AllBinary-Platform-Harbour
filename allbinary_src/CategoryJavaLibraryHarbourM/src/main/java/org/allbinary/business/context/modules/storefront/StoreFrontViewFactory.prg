// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront
#include "hbclass.ch"

CREATE CLASS StoreFrontViewFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_StoreFrontViewFactory()
   METHOD jinit_StoreFrontViewFactory_0()
ENDCLASS

CREATE CLASS StoreFrontViewFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_1(l_storeName)
ENDCLASS

FUNCTION StoreFrontViewFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontViewFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontViewFactory_jstatics
   RETURN Self

METHOD initFields_StoreFrontViewFactory() CLASS StoreFrontViewFactory
   StoreFrontViewFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_StoreFrontViewFactory_0() CLASS StoreFrontViewFactory
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontViewFactory()
   RETURN Self

    
METHOD getInstance_1(l_storeName) CLASS StoreFrontViewFactory_jstatics
   LOCAL l_logUtil, l_storeFronts, jvrv, jvx := "", jvcN72533, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_storeFronts := StoreFrontsEntityFactory_jcls():getInstance_0():getStoreFrontsEntityInstance_0()
            jvrv := StoreFrontView():jinit_StoreFrontView_1( l_storeFronts:getStoreFrontInterface_1( l_storeName ) )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72533
            IF ValType( jvcN72533 ) != "C"
                jvcN72533 := JR_Caught( jvcN72533 )
                IF JR_InstanceOf( jvcN72533, "Exception" )
                l_e := jvcN72533
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_FACTORYERROR )
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"StoreFrontFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN72533 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



