// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS AdminConfigurationHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_AdminConfigurationHelperFactory METHOD jm1()
   MESSAGE jinit_AdminConfigurationHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS AdminConfigurationHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdminConfigurationHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdminConfigurationHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdminConfigurationHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AdminConfigurationHelperFactory
   AdminConfigurationHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS AdminConfigurationHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_AdminConfigurationHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS AdminConfigurationHelperFactory
   LOCAL jvrv, jvx := "", jvcN68514, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := AdminConfigurationHelper():jinit_AdminConfigurationHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68514
            IF ValType( jvcN68514 ) != "C"
                jvcN68514 := JR_Caught( jvcN68514 )
                IF JR_InstanceOf( jvcN68514, "Exception" )
                l_e := jvcN68514
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68514 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



