// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS StoreFrontHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   METHOD initFields_StoreFrontHelperFactory()
   METHOD jinit_StoreFrontHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS StoreFrontHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontHelperFactory_jstatics
   RETURN Self

METHOD initFields_StoreFrontHelperFactory() CLASS StoreFrontHelperFactory
   StoreFrontHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_StoreFrontHelperFactory_0() CLASS StoreFrontHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_StoreFrontHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS StoreFrontHelperFactory
   LOCAL jvrv, jvx := "", jvcN68876, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := StoreFrontHelper():jinit_StoreFrontHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68876
            IF ValType( jvcN68876 ) != "C"
                jvcN68876 := JR_Caught( jvcN68876 )
                IF JR_InstanceOf( jvcN68876, "Exception" )
                l_e := jvcN68876
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68876 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



