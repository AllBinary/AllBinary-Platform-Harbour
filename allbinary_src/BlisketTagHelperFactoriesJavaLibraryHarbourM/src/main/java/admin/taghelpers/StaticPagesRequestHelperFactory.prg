// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS StaticPagesRequestHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_StaticPagesRequestHelperFactory METHOD jm1()
   MESSAGE jinit_StaticPagesRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS StaticPagesRequestHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StaticPagesRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StaticPagesRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StaticPagesRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS StaticPagesRequestHelperFactory
   StaticPagesRequestHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS StaticPagesRequestHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_StaticPagesRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS StaticPagesRequestHelperFactory
   LOCAL jvrv, jvx := "", jvcN68840, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := StaticPagesRequestHelper():jinit_StaticPagesRequestHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68840
            IF ValType( jvcN68840 ) != "C"
                jvcN68840 := JR_Caught( jvcN68840 )
                IF JR_InstanceOf( jvcN68840, "Exception" )
                l_e := jvcN68840
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68840 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



