// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS SpecialItemsHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   METHOD initFields_SpecialItemsHelperFactory()
   METHOD jinit_SpecialItemsHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS SpecialItemsHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialItemsHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialItemsHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialItemsHelperFactory_jstatics
   RETURN Self

METHOD initFields_SpecialItemsHelperFactory() CLASS SpecialItemsHelperFactory
   SpecialItemsHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_SpecialItemsHelperFactory_0() CLASS SpecialItemsHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_SpecialItemsHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS SpecialItemsHelperFactory
   LOCAL jvrv, jvx := "", jvcN68552, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := SpecialItemsHelper():jinit_SpecialItemsHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68552
            IF ValType( jvcN68552 ) != "C"
                jvcN68552 := JR_Caught( jvcN68552 )
                IF JR_InstanceOf( jvcN68552, "Exception" )
                l_e := jvcN68552
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68552 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



