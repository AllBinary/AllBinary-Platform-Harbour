// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS PermissionItemsRequestHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_PermissionItemsReques_5867fe51ad METHOD jm1()
   MESSAGE jinit_PermissionItemsRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS PermissionItemsRequestHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PermissionItemsRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PermissionItemsRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PermissionItemsRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS PermissionItemsRequestHelperFactory
   PermissionItemsRequestHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS PermissionItemsRequestHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_PermissionItemsReques_5867fe51ad()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS PermissionItemsRequestHelperFactory
   LOCAL jvrv, jvx := "", jvcN68771, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := PermissionItemsRequestHelper():jinit_PermissionItemsRequestHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68771
            IF ValType( jvcN68771 ) != "C"
                jvcN68771 := JR_Caught( jvcN68771 )
                IF JR_InstanceOf( jvcN68771, "Exception" )
                l_e := jvcN68771
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68771 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



