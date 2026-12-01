// Generated Code Do Not Modify
// package org.allbinary.data.tables.context.module.storefronts
#include "hbclass.ch"

CREATE CLASS StoreFrontsEntityFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_StoreFrontsEntityFactory()
   METHOD jinit_StoreFrontsEntityFactory_0()
   METHOD getStoreFrontsEntityInstance_0()
ENDCLASS

CREATE CLASS StoreFrontsEntityFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StoreFrontsEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontsEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontsEntityFactory_jstatics
    ::f_instance := StoreFrontsEntityFactory():jinit_StoreFrontsEntityFactory_0()
   RETURN Self

METHOD initFields_StoreFrontsEntityFactory() CLASS StoreFrontsEntityFactory
   StoreFrontsEntityFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS StoreFrontsEntityFactory_jstatics
        RETURN StoreFrontsEntityFactory_jcls():f_instance

    
METHOD jinit_StoreFrontsEntityFactory_0() CLASS StoreFrontsEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontsEntityFactory()
   RETURN Self

    
METHOD getStoreFrontsEntityInstance_0() CLASS StoreFrontsEntityFactory
   LOCAL jvrv, jvx := "", jvcN72251, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := StoreFrontsEntity():jinit_StoreFrontsEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72251
            IF ValType( jvcN72251 ) != "C"
                jvcN72251 := JR_Caught( jvcN72251 )
                IF JR_InstanceOf( jvcN72251, "Exception" )
                l_e := jvcN72251
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN72251 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



