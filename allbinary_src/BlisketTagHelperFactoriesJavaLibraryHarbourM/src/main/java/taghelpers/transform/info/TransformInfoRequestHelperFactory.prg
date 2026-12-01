// Generated Code Do Not Modify
// package taghelpers.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoRequestHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_TransformInfoRequestHelperFactory METHOD jm1()
   MESSAGE jinit_TransformInfoRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS TransformInfoRequestHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS TransformInfoRequestHelperFactory
   TransformInfoRequestHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS TransformInfoRequestHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_TransformInfoRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS TransformInfoRequestHelperFactory
   LOCAL jvrv, jvx := "", jvcN68759, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := TransformInfoRequestHelper():jinit_TransformInfoRequestHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68759
            IF ValType( jvcN68759 ) != "C"
                jvcN68759 := JR_Caught( jvcN68759 )
                IF JR_InstanceOf( jvcN68759, "Exception" )
                l_e := jvcN68759
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68759 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



