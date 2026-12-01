// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS StoreFrontsRequestHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_StoreFrontsRequestHelperFactory METHOD jm1()
   MESSAGE jinit_StoreFrontsRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS StoreFrontsRequestHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontsRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontsRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontsRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS StoreFrontsRequestHelperFactory
   StoreFrontsRequestHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS StoreFrontsRequestHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_StoreFrontsRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS StoreFrontsRequestHelperFactory
   LOCAL jvrv, jvx := "", jvcN69338, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := StoreFrontsRequestHelper():jinit_StoreFrontsRequestHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69338
            IF ValType( jvcN69338 ) != "C"
                jvcN69338 := JR_Caught( jvcN69338 )
                IF JR_InstanceOf( jvcN69338, "Exception" )
                l_e := jvcN69338
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69338 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



