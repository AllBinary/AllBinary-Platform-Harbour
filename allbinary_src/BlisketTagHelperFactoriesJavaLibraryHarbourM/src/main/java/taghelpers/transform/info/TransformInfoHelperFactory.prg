// Generated Code Do Not Modify
// package taghelpers.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_TransformInfoHelperFactory METHOD jm1()
   METHOD jinit_TransformInfoHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS TransformInfoHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS TransformInfoHelperFactory
   TransformInfoHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_TransformInfoHelperFactory_0() CLASS TransformInfoHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_TransformInfoHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS TransformInfoHelperFactory
   LOCAL jvrv, jvx := "", jvcN68577, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := TransformInfoHelper():jinit_TransformInfoHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68577
            IF ValType( jvcN68577 ) != "C"
                jvcN68577 := JR_Caught( jvcN68577 )
                IF JR_InstanceOf( jvcN68577, "Exception" )
                l_e := jvcN68577
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68577 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



