// Generated Code Do Not Modify
// package org.allbinary.data.tables.staticpages
#include "hbclass.ch"

CREATE CLASS StaticPagesEntityFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_StaticPagesEntityFactory()
   METHOD jinit_StaticPagesEntityFactory_0()
   METHOD getStaticPagesEntityInstance_0()
ENDCLASS

CREATE CLASS StaticPagesEntityFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StaticPagesEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StaticPagesEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StaticPagesEntityFactory_jstatics
    ::f_instance := StaticPagesEntityFactory():jinit_StaticPagesEntityFactory_0()
   RETURN Self

METHOD initFields_StaticPagesEntityFactory() CLASS StaticPagesEntityFactory
   StaticPagesEntityFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS StaticPagesEntityFactory_jstatics
        RETURN StaticPagesEntityFactory_jcls():f_instance

    
METHOD jinit_StaticPagesEntityFactory_0() CLASS StaticPagesEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_StaticPagesEntityFactory()
   RETURN Self

    
METHOD getStaticPagesEntityInstance_0() CLASS StaticPagesEntityFactory
   LOCAL jvrv, jvx := "", jvcN71300, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := StaticPagesEntity():jinit_StaticPagesEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71300
            IF ValType( jvcN71300 ) != "C"
                jvcN71300 := JR_Caught( jvcN71300 )
                IF JR_InstanceOf( jvcN71300, "Exception" )
                l_e := jvcN71300
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71300 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



