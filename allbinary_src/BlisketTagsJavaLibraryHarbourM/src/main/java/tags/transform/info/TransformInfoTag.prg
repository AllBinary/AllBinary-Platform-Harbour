// Generated Code Do Not Modify
// package tags.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoTag INHERIT ModifyTag
   VAR f_logUtil
   VAR f_name
   VAR f_storeName
   VAR f_objectFile
   VAR f_anyType
   VAR f_objectConfigFile
   VAR f_objectConfig
   VAR f_templateFile
   VAR f_template
   VAR f_dataFile
   VAR f_data
   VAR f_type
   METHOD initFields_TransformInfoTag()
   METHOD jinit_TransformInfoTag_0()
   METHOD jinit_TransformInfoTag_1(l_tagHelperFactoryInterface)
   METHOD setName_1(l_value)
   METHOD setStoreName_1(l_value)
   METHOD setObjectFile_1(l_value)
   METHOD setObject_1(l_value)
   METHOD setTemplateFile_1(l_value)
   METHOD setTemplate_1(l_value)
   METHOD setDataFile_1(l_value)
   METHOD setData_1(l_value)
   METHOD setObjectConfigFile_1(l_value)
   METHOD setObjectConfig_1(l_value)
   METHOD setType_1(l_value)
   METHOD getName_0()
   METHOD getObjectFile_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS TransformInfoTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoTag_jstatics
   RETURN Self

METHOD initFields_TransformInfoTag() CLASS TransformInfoTag
   TransformInfoTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_TransformInfoTag_0() CLASS TransformInfoTag
        ::ModifyTag:jinit_ModifyTag_1( TransformInfoRequestHelperFactory():jinit_TransformInfoRequestHelperFactory_0() )
        ::initFields_TransformInfoTag()
   RETURN Self

    
METHOD jinit_TransformInfoTag_1(l_tagHelperFactoryInterface) CLASS TransformInfoTag
        ::ModifyTag:jinit_ModifyTag_1( l_tagHelperFactoryInterface )
        ::initFields_TransformInfoTag()
   RETURN Self

    
METHOD setName_1(l_value) CLASS TransformInfoTag
        Self:f_name := l_value
        ::getPropertiesHashMap_0():put_2( TransformInfoData_jcls():getInstance_0():f_NAME, Self:f_name )
    RETURN NIL

    
METHOD setStoreName_1(l_value) CLASS TransformInfoTag
        Self:f_storeName := l_value
        ::getPropertiesHashMap_0():put_2( StoreFrontData_jcls():getInstance_0():f_NAME, Self:f_storeName )
    RETURN NIL

    
METHOD setObjectFile_1(l_value) CLASS TransformInfoTag
        Self:f_objectFile := l_value
        ::getPropertiesHashMap_0():put_2( TransformInfoData_jcls():getInstance_0():f_OBJECTFILENAME, Self:f_objectFile )
    RETURN NIL

    
METHOD setObject_1(l_value) CLASS TransformInfoTag
        Self:f_anyType := l_value
        ::getPropertiesHashMap_0():put_2( TransformInfoData_jcls():getInstance_0():f_OBJECT, Self:f_anyType )
    RETURN NIL

    
METHOD setTemplateFile_1(l_value) CLASS TransformInfoTag
        Self:f_templateFile := l_value
        ::getPropertiesHashMap_0():put_2( TransformInfoData_jcls():getInstance_0():f_TEMPLATEFILENAME, Self:f_templateFile )
    RETURN NIL

    
METHOD setTemplate_1(l_value) CLASS TransformInfoTag
        Self:f_template := l_value
        ::getPropertiesHashMap_0():put_2( TransformInfoData_jcls():getInstance_0():f_TEMPLATE, Self:f_template )
    RETURN NIL

    
METHOD setDataFile_1(l_value) CLASS TransformInfoTag
        Self:f_dataFile := l_value
        ::getPropertiesHashMap_0():put_2( TransformInfoData_jcls():getInstance_0():f_DATAFILENAME, Self:f_dataFile )
    RETURN NIL

    
METHOD setData_1(l_value) CLASS TransformInfoTag
        Self:f_data := l_value
        ::getPropertiesHashMap_0():put_2( TransformInfoData_jcls():getInstance_0():f_DATA, Self:f_data )
    RETURN NIL

    
METHOD setObjectConfigFile_1(l_value) CLASS TransformInfoTag
        Self:f_objectConfigFile := l_value
        ::getPropertiesHashMap_0():put_2( TransformInfoData_jcls():getInstance_0():f_OBJECTCONFIGFILENAME, Self:f_objectConfigFile )
    RETURN NIL

    
METHOD setObjectConfig_1(l_value) CLASS TransformInfoTag
        Self:f_objectConfig := l_value
        ::getPropertiesHashMap_0():put_2( TransformInfoData_jcls():getInstance_0():f_OBJECTCONFIG, Self:f_objectConfig )
    RETURN NIL

    
METHOD setType_1(l_value) CLASS TransformInfoTag
        Self:f_type := l_value
        ::getPropertiesHashMap_0():put_2( OutputTypeData_jcls():getInstance_0():f_NAME, Self:f_type )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
            Self:f_logUtil:putF_3( ( e"TransformInfoTag type set: " + Self:f_type ), Self, e"setType" )
        ENDIF
    RETURN NIL

    
METHOD getName_0() CLASS TransformInfoTag
        RETURN Self:f_name

    
METHOD getObjectFile_0() CLASS TransformInfoTag
        RETURN Self:f_objectFile

    
METHOD doStartTag_0() CLASS TransformInfoTag
   LOCAL jvrv, jvx := "", jvcN71309, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ::ModifyTag:doStartTag_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71309
            IF ValType( jvcN71309 ) != "C"
                jvcN71309 := JR_Caught( jvcN71309 )
                IF JR_InstanceOf( jvcN71309, "Exception" )
                l_e := jvcN71309
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "TransformInfoTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN71309 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



