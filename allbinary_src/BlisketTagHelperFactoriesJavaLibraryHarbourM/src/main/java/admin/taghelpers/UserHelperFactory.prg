// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS UserHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   METHOD initFields_UserHelperFactory()
   METHOD jinit_UserHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS UserHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserHelperFactory_jstatics
   RETURN Self

METHOD initFields_UserHelperFactory() CLASS UserHelperFactory
   UserHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_UserHelperFactory_0() CLASS UserHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_UserHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS UserHelperFactory
   LOCAL jvrv, jvx := "", jvcN85222, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := UserHelper():jinit_UserHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN85222
            IF ValType( jvcN85222 ) != "C"
                jvcN85222 := JR_Caught( jvcN85222 )
                IF JR_InstanceOf( jvcN85222, "Exception" )
                l_e := jvcN85222
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN85222 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



