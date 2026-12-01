// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS OrderHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   METHOD initFields_OrderHelperFactory()
   METHOD jinit_OrderHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS OrderHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderHelperFactory_jstatics
   RETURN Self

METHOD initFields_OrderHelperFactory() CLASS OrderHelperFactory
   OrderHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_OrderHelperFactory_0() CLASS OrderHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_OrderHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS OrderHelperFactory
   LOCAL jvrv, jvx := "", jvcN69251, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := OrderHelper():jinit_OrderHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69251
            IF ValType( jvcN69251 ) != "C"
                jvcN69251 := JR_Caught( jvcN69251 )
                IF JR_InstanceOf( jvcN69251, "Exception" )
                l_e := jvcN69251
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69251 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



