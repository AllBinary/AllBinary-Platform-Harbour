// Generated Code Do Not Modify
// package views
#include "hbclass.ch"

CREATE CLASS ValidationOnlyTempUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_ValidationOnlyTempUtil()
   METHOD jinit_ValidationOnlyTempUtil_0()
   METHOD view_1(l_validationComponentInterface)
ENDCLASS

CREATE CLASS ValidationOnlyTempUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ValidationOnlyTempUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ValidationOnlyTempUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ValidationOnlyTempUtil_jstatics
    ::f_instance := ValidationOnlyTempUtil():jinit_ValidationOnlyTempUtil_0()
   RETURN Self

METHOD initFields_ValidationOnlyTempUtil() CLASS ValidationOnlyTempUtil
   ValidationOnlyTempUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS ValidationOnlyTempUtil_jstatics
        RETURN ValidationOnlyTempUtil_jcls():f_instance

    
METHOD jinit_ValidationOnlyTempUtil_0() CLASS ValidationOnlyTempUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ValidationOnlyTempUtil()
   RETURN Self

    
METHOD view_1(l_validationComponentInterface) CLASS ValidationOnlyTempUtil
   LOCAL l_commonStrings, jvrv, jvx := "", jvcN69007, l_e
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"View Name: " + l_validationComponentInterface:getTransformInfoInterface_0():getName_0() ), Self, e"view()" )
            ENDIF
            jvrv := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69007
            IF ValType( jvcN69007 ) != "C"
                jvcN69007 := JR_Caught( jvcN69007 )
                IF JR_InstanceOf( jvcN69007, "Exception" )
                l_e := jvcN69007
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69007 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



