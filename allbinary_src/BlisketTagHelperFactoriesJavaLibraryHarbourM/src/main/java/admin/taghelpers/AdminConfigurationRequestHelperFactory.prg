// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS AdminConfigurationRequestHelperFactory INHERIT TagHelperFactory
   VAR f_logUtil
   MESSAGE initFields_AdminConfigurationReq_8d14522ba5 METHOD jm1()
   MESSAGE jinit_AdminConfigurationRequestH_ab3c4f5bcf METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS AdminConfigurationRequestHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdminConfigurationRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdminConfigurationRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdminConfigurationRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AdminConfigurationRequestHelperFactory
   AdminConfigurationRequestHelperFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS AdminConfigurationRequestHelperFactory
   ::TagHelperFactory:jinit_TagHelperFactory_0()
   ::initFields_AdminConfigurationReq_8d14522ba5()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS AdminConfigurationRequestHelperFactory
   LOCAL jvrv, jvx := "", jvcN68530, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := AdminConfigurationRequestHelper():jinit_AdminConfigurationRequestHelper_2( l_hashMap, l_pageContext )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68530
            IF ValType( jvcN68530 ) != "C"
                jvcN68530 := JR_Caught( jvcN68530 )
                IF JR_InstanceOf( jvcN68530, "Exception" )
                l_e := jvcN68530
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN68530 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



