// Generated Code Do Not Modify
// package org.allbinary.data.tables.workflow
#include "hbclass.ch"

CREATE CLASS WorkFlowEntityFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_WorkFlowEntityFactory()
   METHOD jinit_WorkFlowEntityFactory_0()
   METHOD create2_0()
ENDCLASS

CREATE CLASS WorkFlowEntityFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION WorkFlowEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkFlowEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkFlowEntityFactory_jstatics
    ::f_instance := WorkFlowEntityFactory():jinit_WorkFlowEntityFactory_0()
   RETURN Self

METHOD initFields_WorkFlowEntityFactory() CLASS WorkFlowEntityFactory
   WorkFlowEntityFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS WorkFlowEntityFactory_jstatics
        RETURN WorkFlowEntityFactory_jcls():f_instance

    
METHOD jinit_WorkFlowEntityFactory_0() CLASS WorkFlowEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_WorkFlowEntityFactory()
   RETURN Self

    
METHOD create2_0() CLASS WorkFlowEntityFactory
   LOCAL jvrv, jvx := "", jvcN71170, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := WorkFlowEntity():jinit_WorkFlowEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71170
            IF ValType( jvcN71170 ) != "C"
                jvcN71170 := JR_Caught( jvcN71170 )
                IF JR_InstanceOf( jvcN71170, "Exception" )
                l_e := jvcN71170
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71170 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



