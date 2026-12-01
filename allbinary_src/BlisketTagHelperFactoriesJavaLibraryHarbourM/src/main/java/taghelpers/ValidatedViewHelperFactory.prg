// Generated Code Do Not Modify
// package taghelpers
#include "hbclass.ch"

CREATE CLASS ValidatedViewHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_ValidatedViewHelperFactory METHOD jm1()
   METHOD jinit_ValidatedViewHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS ValidatedViewHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ValidatedViewHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ValidatedViewHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ValidatedViewHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ValidatedViewHelperFactory
   ValidatedViewHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_ValidatedViewHelperFactory_0() CLASS ValidatedViewHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_ValidatedViewHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS ValidatedViewHelperFactory
   LOCAL jvrv, jvx := "", jvcN69087, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ValidationViewHelper():jinit_ValidationViewHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69087
            IF ValType( jvcN69087 ) != "C"
                jvcN69087 := JR_Caught( jvcN69087 )
                IF JR_InstanceOf( jvcN69087, "Exception" )
                l_e := jvcN69087
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69087 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



