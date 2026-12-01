// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS InventoryHelperFactory INHERIT TagHelperFactory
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
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_InventoryHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS InventoryHelperFactory
   LOCAL jvrv, jvx := "", jvcN69391, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := InventoryHelper():jinit_InventoryHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69391
            IF ValType( jvcN69391 ) != "C"
                jvcN69391 := JR_Caught( jvcN69391 )
                IF JR_InstanceOf( jvcN69391, "Exception" )
                l_e := jvcN69391
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69391 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



