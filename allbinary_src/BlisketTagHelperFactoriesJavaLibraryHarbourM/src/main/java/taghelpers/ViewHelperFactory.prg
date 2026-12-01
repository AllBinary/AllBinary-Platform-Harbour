// Generated Code Do Not Modify
// package taghelpers
#include "hbclass.ch"

CREATE CLASS ViewHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   METHOD initFields_ViewHelperFactory()
   METHOD jinit_ViewHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS ViewHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ViewHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewHelperFactory_jstatics
   RETURN Self

METHOD initFields_ViewHelperFactory() CLASS ViewHelperFactory
   ViewHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_ViewHelperFactory_0() CLASS ViewHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_ViewHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS ViewHelperFactory
   LOCAL jvrv, jvx := "", jvcN68957, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ViewHelper():jinit_ViewHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68957
            IF ValType( jvcN68957 ) != "C"
                jvcN68957 := JR_Caught( jvcN68957 )
                IF JR_InstanceOf( jvcN68957, "Exception" )
                l_e := jvcN68957
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68957 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



