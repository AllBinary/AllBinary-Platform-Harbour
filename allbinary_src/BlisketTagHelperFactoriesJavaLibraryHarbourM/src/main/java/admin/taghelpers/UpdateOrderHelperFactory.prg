// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS UpdateOrderHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   METHOD initFields_UpdateOrderHelperFactory()
   METHOD jinit_UpdateOrderHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS UpdateOrderHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpdateOrderHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpdateOrderHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpdateOrderHelperFactory_jstatics
   RETURN Self

METHOD initFields_UpdateOrderHelperFactory() CLASS UpdateOrderHelperFactory
   UpdateOrderHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_UpdateOrderHelperFactory_0() CLASS UpdateOrderHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_UpdateOrderHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS UpdateOrderHelperFactory
   LOCAL jvrv, jvx := "", jvcN68644, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := UpdateOrderHelper():jinit_UpdateOrderHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68644
            IF ValType( jvcN68644 ) != "C"
                jvcN68644 := JR_Caught( jvcN68644 )
                IF JR_InstanceOf( jvcN68644, "Exception" )
                l_e := jvcN68644
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68644 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



