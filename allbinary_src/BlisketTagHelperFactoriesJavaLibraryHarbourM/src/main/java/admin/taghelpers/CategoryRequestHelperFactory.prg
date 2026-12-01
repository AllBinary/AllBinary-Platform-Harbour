// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS CategoryRequestHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_CategoryRequestHelperFactory METHOD jm1()
   MESSAGE jinit_CategoryRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS CategoryRequestHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CategoryRequestHelperFactory
   CategoryRequestHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS CategoryRequestHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_CategoryRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS CategoryRequestHelperFactory
   LOCAL jvrv, jvx := "", jvcN68937, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := CategoryRequestHelper():jinit_CategoryRequestHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68937
            IF ValType( jvcN68937 ) != "C"
                jvcN68937 := JR_Caught( jvcN68937 )
                IF JR_InstanceOf( jvcN68937, "Exception" )
                l_e := jvcN68937
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68937 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



