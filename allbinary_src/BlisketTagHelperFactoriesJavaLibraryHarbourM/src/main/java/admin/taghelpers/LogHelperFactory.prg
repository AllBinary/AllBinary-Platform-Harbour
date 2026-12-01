// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS LogHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   METHOD initFields_LogHelperFactory()
   METHOD jinit_LogHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS LogHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LogHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogHelperFactory_jstatics
   RETURN Self

METHOD initFields_LogHelperFactory() CLASS LogHelperFactory
   LogHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_LogHelperFactory_0() CLASS LogHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_LogHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS LogHelperFactory
   LOCAL jvrv, jvx := "", jvcN68552, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := LogHelper():jinit_LogHelper_2( l_hashMap, l_pageContext )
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



