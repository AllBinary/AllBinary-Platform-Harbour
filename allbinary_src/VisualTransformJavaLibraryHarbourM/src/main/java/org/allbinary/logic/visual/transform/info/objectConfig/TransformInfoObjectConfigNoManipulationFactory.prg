// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.objectConfig
#include "hbclass.ch"

CREATE CLASS TransformInfoObjectConfigNoManip_e3f22bce76 INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_TransformInfoObjectCo_6f959bca22 METHOD jm1()
   MESSAGE jinit_TransformInfoObjectConfigN_e72696860c METHOD jm2()
   METHOD getInstance_2(l_transformInfoInterface, l_objectConfigFileAbPath)
ENDCLASS

CREATE CLASS TransformInfoObjectConfigNoManip_e3f22bce76_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION TransformInfoObjectConfigNoManip_e3f22bce76_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoObjectConfigNoManip_e3f22bce76_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoObjectConfigNoManip_e3f22bce76_jstatics
    ::f_instance := TransformInfoObjectConfigNoManip_e3f22bce76():jinit_TransformInfoObjectConfigN_e72696860c()
   RETURN Self

METHOD jm1() CLASS TransformInfoObjectConfigNoManip_e3f22bce76
   TransformInfoObjectConfigNoManip_e3f22bce76_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm1() CLASS TransformInfoObjectConfigNoManip_e3f22bce76_jstatics
        RETURN TransformInfoObjectConfigNoManip_e3f22bce76_jcls():f_instance

    
METHOD jm2() CLASS TransformInfoObjectConfigNoManip_e3f22bce76
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoObjectCo_6f959bca22()
   RETURN Self

    
METHOD getInstance_2(l_transformInfoInterface, l_objectConfigFileAbPath) CLASS TransformInfoObjectConfigNoManip_e3f22bce76
   LOCAL l_transformInfoObjectConfigData, l_data, jvrv, jvx := "", jvcN69960, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_transformInfoObjectConfigData := TransformInfoObjectConfigData_jcls():getInstance_0()
            l_data := CryptFileReader():jinit_CryptFileReader_2( l_transformInfoObjectConfigData:f_UNCRYPTED_EXTENSION, l_transformInfoObjectConfigData:getInstance_0():f_ENCRYPTED_EXTENSION ):get_1( l_objectConfigFileAbPath )
            jvrv := TransformInfoObjectConfig():jinit_TransformInfoObjectConfig_2( l_transformInfoInterface, DomDocumentHelper_jcls():create_1( l_data ) )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69960
            IF ValType( jvcN69960 ) != "C"
                jvcN69960 := JR_Caught( jvcN69960 )
                IF JR_InstanceOf( jvcN69960, "Exception" )
                l_e := jvcN69960
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Could Not Load Object Config", Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69960 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



