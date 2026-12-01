// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS OrderHistoryHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   METHOD initFields_OrderHistoryHelperFactory()
   METHOD jinit_OrderHistoryHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS OrderHistoryHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderHistoryHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderHistoryHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderHistoryHelperFactory_jstatics
   RETURN Self

METHOD initFields_OrderHistoryHelperFactory() CLASS OrderHistoryHelperFactory
   OrderHistoryHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_OrderHistoryHelperFactory_0() CLASS OrderHistoryHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_OrderHistoryHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS OrderHistoryHelperFactory
   LOCAL jvrv, jvx := "", jvcN69488, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := OrderHistoryHelper():jinit_OrderHistoryHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69488
            IF ValType( jvcN69488 ) != "C"
                jvcN69488 := JR_Caught( jvcN69488 )
                IF JR_InstanceOf( jvcN69488, "Exception" )
                l_e := jvcN69488
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69488 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



