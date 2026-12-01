// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS WorkFlowHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   METHOD initFields_WorkFlowHelperFactory()
   METHOD jinit_WorkFlowHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS WorkFlowHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkFlowHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkFlowHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkFlowHelperFactory_jstatics
   RETURN Self

METHOD initFields_WorkFlowHelperFactory() CLASS WorkFlowHelperFactory
   WorkFlowHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_WorkFlowHelperFactory_0() CLASS WorkFlowHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_WorkFlowHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS WorkFlowHelperFactory
   LOCAL jvrv, jvx := "", jvcN68562, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := WorkFlowHelper():jinit_WorkFlowHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68562
            IF ValType( jvcN68562 ) != "C"
                jvcN68562 := JR_Caught( jvcN68562 )
                IF JR_InstanceOf( jvcN68562, "Exception" )
                l_e := jvcN68562
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68562 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



