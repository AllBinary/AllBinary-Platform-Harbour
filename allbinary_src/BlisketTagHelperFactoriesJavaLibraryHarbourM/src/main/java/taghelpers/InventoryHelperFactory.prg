// Generated Code Do Not Modify
// package taghelpers
#include "hbclass.ch"

CREATE CLASS InventoryHelperFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_InventoryHelperFactory()
   METHOD jinit_InventoryHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS InventoryHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InventoryHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryHelperFactory_jstatics
   RETURN Self

METHOD initFields_InventoryHelperFactory() CLASS InventoryHelperFactory
   InventoryHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_InventoryHelperFactory_0() CLASS InventoryHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_InventoryHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS InventoryHelperFactory
   LOCAL jvrv, jvx := "", jvcN69442, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := InventoryHelper():jinit_InventoryHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69442
            IF ValType( jvcN69442 ) != "C"
                jvcN69442 := JR_Caught( jvcN69442 )
                IF JR_InstanceOf( jvcN69442, "Exception" )
                l_e := jvcN69442
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69442 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



