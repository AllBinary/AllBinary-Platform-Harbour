// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS InventoryRequestHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_InventoryRequestHelperFactory METHOD jm1()
   MESSAGE jinit_InventoryRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS InventoryRequestHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InventoryRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS InventoryRequestHelperFactory
   InventoryRequestHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS InventoryRequestHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_InventoryRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS InventoryRequestHelperFactory
   LOCAL jvrv, jvx := "", jvcN69093, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := InventoryRequestHelper():jinit_InventoryRequestHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69093
            IF ValType( jvcN69093 ) != "C"
                jvcN69093 := JR_Caught( jvcN69093 )
                IF JR_InstanceOf( jvcN69093, "Exception" )
                l_e := jvcN69093
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69093 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



