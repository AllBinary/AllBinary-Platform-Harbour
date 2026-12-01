// Generated Code Do Not Modify
// package taghelpers
#include "hbclass.ch"

CREATE CLASS OrderHistoryHelperFactory INHERIT JObject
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
   ::JObject:jinit_JObject_0()
   ::initFields_OrderHistoryHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS OrderHistoryHelperFactory
   LOCAL jvrv, jvx := "", jvcN69548, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := OrderHistoryHelper():jinit_OrderHistoryHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69548
            IF ValType( jvcN69548 ) != "C"
                jvcN69548 := JR_Caught( jvcN69548 )
                IF JR_InstanceOf( jvcN69548, "Exception" )
                l_e := jvcN69548
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69548 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



