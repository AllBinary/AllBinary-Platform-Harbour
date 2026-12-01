// Generated Code Do Not Modify
// package org.allbinary.data.tables.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoEntityFactory INHERIT JObject
   MESSAGE initFields_TransformInfoEntityFactory METHOD jm1()
   METHOD jinit_TransformInfoEntityFactory_0()
ENDCLASS

CREATE CLASS TransformInfoEntityFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_3(l_transformInfoObjectConfigGener_98a4e4a7df, l_transformInfoObjectConfigAndMa_369bde2549, l_transformInfoFactoryInterface)
ENDCLASS

FUNCTION TransformInfoEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoEntityFactory_jstatics
   RETURN Self

METHOD jm1() CLASS TransformInfoEntityFactory
   TransformInfoEntityFactory_jcls()
   RETURN Self

    
METHOD jinit_TransformInfoEntityFactory_0() CLASS TransformInfoEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoEntityFactory()
   RETURN Self

    
METHOD getInstance_3(l_transformInfoObjectConfigGener_98a4e4a7df, l_transformInfoObjectConfigAndMa_369bde2549, l_transformInfoFactoryInterface) CLASS TransformInfoEntityFactory_jstatics
   LOCAL l_logUtil, jvrv, jvx := "", jvcN71584, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := TransformInfoEntity():jinit_TransformInfoEntity_3( l_transformInfoObjectConfigGener_98a4e4a7df, l_transformInfoObjectConfigAndMa_369bde2549, l_transformInfoFactoryInterface )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71584
            IF ValType( jvcN71584 ) != "C"
                jvcN71584 := JR_Caught( jvcN71584 )
                IF JR_InstanceOf( jvcN71584, "Exception" )
                l_e := jvcN71584
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"TransformInfoEntityFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71584 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



