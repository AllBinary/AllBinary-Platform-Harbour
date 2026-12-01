// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS CustomLoaderHelper INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   METHOD initFields_CustomLoaderHelper()
   METHOD jinit_CustomLoaderHelper_2(l_hashMap, l_pageContext)
   METHOD jinit_CustomLoaderHelper_0()
   METHOD getWebappPath_0()
   METHOD setWebappPath_1(l_path)
ENDCLASS

CREATE CLASS CustomLoaderHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomLoaderHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomLoaderHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomLoaderHelper_jstatics
   RETURN Self

METHOD initFields_CustomLoaderHelper() CLASS CustomLoaderHelper
   CustomLoaderHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_CustomLoaderHelper_2(l_hashMap, l_pageContext) CLASS CustomLoaderHelper
   ::JObject:jinit_JObject_0()
   ::initFields_CustomLoaderHelper()
   RETURN Self

    
METHOD jinit_CustomLoaderHelper_0() CLASS CustomLoaderHelper
   ::JObject:jinit_JObject_0()
   ::initFields_CustomLoaderHelper()
   RETURN Self

    
METHOD getWebappPath_0() CLASS CustomLoaderHelper
   LOCAL jvrv, jvx := "", jvcN68495, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := URLGLOBALS_jcls():getWebappPath_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68495
            IF ValType( jvcN68495 ) != "C"
                jvcN68495 := JR_Caught( jvcN68495 )
                IF JR_InstanceOf( jvcN68495, "Exception" )
                l_e := jvcN68495
            RETURN NIL
                ELSE
                    Break( jvcN68495 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD setWebappPath_1(l_path) CLASS CustomLoaderHelper
   LOCAL l_urlGlobals, jvcN68610, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_urlGlobals := AppUrlGlobals():jinit_AppUrlGlobals_0()
            l_urlGlobals:setWebappPath_1( l_path )
            URLGLOBALS_jcls():init_1( l_urlGlobals )
        RECOVER USING jvcN68610
            IF ValType( jvcN68610 ) != "C"
                jvcN68610 := JR_Caught( jvcN68610 )
                IF JR_InstanceOf( jvcN68610, "Exception" )
                l_e := jvcN68610
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setWebappPath()", l_e )
            ENDIF
                ELSE
                    Break( jvcN68610 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



