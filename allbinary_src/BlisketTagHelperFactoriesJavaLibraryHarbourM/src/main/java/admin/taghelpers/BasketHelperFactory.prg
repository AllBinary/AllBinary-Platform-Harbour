// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasketHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   METHOD initFields_BasketHelperFactory()
   METHOD jinit_BasketHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS BasketHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasketHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasketHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasketHelperFactory_jstatics
   RETURN Self

METHOD initFields_BasketHelperFactory() CLASS BasketHelperFactory
   BasketHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BasketHelperFactory_0() CLASS BasketHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_BasketHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS BasketHelperFactory
   LOCAL jvrv, jvx := "", jvcN69245, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := BasketHelper():jinit_BasketHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69245
            IF ValType( jvcN69245 ) != "C"
                jvcN69245 := JR_Caught( jvcN69245 )
                IF JR_InstanceOf( jvcN69245, "Exception" )
                l_e := jvcN69245
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69245 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



