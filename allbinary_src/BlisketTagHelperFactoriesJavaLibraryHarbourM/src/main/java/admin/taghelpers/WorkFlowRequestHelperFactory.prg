// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS WorkFlowRequestHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_WorkFlowRequestHelperFactory METHOD jm1()
   MESSAGE jinit_WorkFlowRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS WorkFlowRequestHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkFlowRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkFlowRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkFlowRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS WorkFlowRequestHelperFactory
   WorkFlowRequestHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS WorkFlowRequestHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_WorkFlowRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS WorkFlowRequestHelperFactory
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



