// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfo INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_abeClientInformation
   VAR f_isChild INIT .F.
   VAR f_name
   VAR f_storeName
   VAR f_objectFileName
   VAR f_anyType
   VAR f_objectConfigFileName
   VAR f_objectConfigInterface
   VAR f_template
   VAR f_templateFileName
   VAR f_dataFileName
   VAR f_data
   METHOD initFields_TransformInfo()
   METHOD jifaces()
   METHOD jinit_TransformInfo_0()
   METHOD jinit_TransformInfo_1(l_name)
   METHOD jinit_TransformInfo_5(l_name, l_objectFileName, l_objectConfigFileName, l_templateFileName, l_dataFileName)
   METHOD override_1(l_hashMap)
   METHOD log_0()
   METHOD setName_1(l_value)
   METHOD setStoreName_1(l_value)
   METHOD getStoreName_0()
   METHOD setObject_1(l_anyType)
   METHOD setObjectFile_1(l_value)
   METHOD setTemplate_1(l_value)
   METHOD setTemplateFile_1(l_value)
   METHOD setObjectConfigFileName_1(l_value)
   METHOD setObjectConfigFile_1(l_value)
   METHOD setObjectConfig_1(l_value)
   METHOD setDataFile_1(l_value)
   METHOD setData_1(l_value)
   METHOD getName_0()
   METHOD getObject_0()
   METHOD getObjectFile_0()
   METHOD getTemplate_0()
   METHOD getTemplateFile_0()
   METHOD getTemplateFilePath_0()
   METHOD getObjectConfigFilePath_0()
   METHOD getDataFilePath_0()
   METHOD getObjectConfigFile_0()
   METHOD getData_0()
   METHOD getDataDocument_0()
   METHOD getDataFile_0()
   METHOD toHashMap_0()
   METHOD toVector_0()
   METHOD getKey_0()
   METHOD setChild_0()
   METHOD isChild_0()
   METHOD getObjectConfigInterface_0()
   METHOD setObjectConfigInterface_1(l_objectConfigInterface)
ENDCLASS

CREATE CLASS TransformInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfo_jstatics
   RETURN Self

METHOD initFields_TransformInfo() CLASS TransformInfo
   TransformInfo_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
    ::f_isChild := .F.
    ::f_data := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

METHOD jifaces() CLASS TransformInfo
   RETURN " TransformInfoInterface " + ::JObject:jifaces()

    
METHOD jinit_TransformInfo_0() CLASS TransformInfo
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfo()
   RETURN Self

    
METHOD jinit_TransformInfo_1(l_name) CLASS TransformInfo
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfo()
        ::setName_1( l_name )
   RETURN Self

    
METHOD jinit_TransformInfo_5(l_name, l_objectFileName, l_objectConfigFileName, l_templateFileName, l_dataFileName) CLASS TransformInfo
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfo()
        ::setName_1( l_name )
        ::setObjectFile_1( l_objectFileName )
        ::setObjectConfigFile_1( l_objectConfigFileName )
        ::setTemplateFile_1( l_templateFileName )
        ::setDataFile_1( l_dataFileName )
   RETURN Self

    
METHOD override_1(l_hashMap) CLASS TransformInfo
   LOCAL l_transformInfoData, l_stringValidationUtil, l_aName, l_stringBuffer, l_aStoreName, l_aObjectFileName, l_fileAbPath, l_aObject, l_fileDataString, l_objectConfigFileName, l_type, l_aTemplateFileName, l_aTemplate, l_aDataFileName, l_aData
        l_transformInfoData := TransformInfoData_jcls():getInstance_0()
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        l_aName := l_hashMap:get_1( l_transformInfoData:f_NAME )
        IF ( ! l_stringValidationUtil:isEmpty_1( l_aName ) )
            Self:f_name := l_aName
        ENDIF
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"TransformInfo properties overridden for: " )
            l_stringBuffer:append_1( ::getName_0() )
            l_stringBuffer:append_1( e"\n properties: " )
            l_stringBuffer:append_1( l_hashMap:toString_0() )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"override(HashMap hashMap)" )
        ENDIF
        l_aStoreName := l_hashMap:get_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        IF ( ! l_stringValidationUtil:isEmpty_1( l_aStoreName ) )
            Self:f_storeName := l_aStoreName
        ENDIF
        l_aObjectFileName := l_hashMap:get_1( l_transformInfoData:f_OBJECTFILENAME )
        IF ( ! l_stringValidationUtil:isEmpty_1( l_aObjectFileName ) )
            Self:f_objectFileName := l_aObjectFileName
        ENDIF
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( URLGLOBALS_jcls():getMainPath_0() )
        l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH )
        l_stringBuffer:append_1( Self:f_storeName )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        l_fileAbPath := AbPath():jinit_AbPath_2( l_stringBuffer:toString_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        l_aObject := l_hashMap:get_1( l_transformInfoData:f_OBJECT )
        IF ( ! l_stringValidationUtil:isEmpty_1( l_aObject ) )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"TransformInfo override view Object for: " + ::getName_0() ), Self, e"override(HashMap hashMap)" )
            ENDIF
            l_fileDataString := CryptFileReader():jinit_CryptFileReader_2( TransformInfoObjectData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION, TransformInfoObjectData_jcls():getInstance_0():f_ENCRYPTED_EXTENSION ):get_1( AbPath():jinit_AbPath_2( l_fileAbPath:toString_0(), l_aObject ) )
            IF ( l_fileDataString != NIL )
                Self:f_anyType := l_fileDataString
            ENDIF
        ENDIF
        IF ( ! l_stringValidationUtil:isEmpty_1( l_hashMap:get_1( l_transformInfoData:f_OBJECTCONFIG ) ) )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"TransformInfo override ObjectConfig for: " + ::getName_0() ), Self, e"override(HashMap hashMap)" )
            ENDIF
            ::setObjectConfig_1( l_hashMap:get_1( l_transformInfoData:f_OBJECTCONFIG ) )
        ENDIF
        l_objectConfigFileName := l_hashMap:get_1( l_transformInfoData:f_OBJECTCONFIGFILENAME )
        IF ( ! l_stringValidationUtil:isEmpty_1( l_objectConfigFileName ) )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"TransformInfo override ObjectConfig File for: " + ::getName_0() ), Self, e"override(HashMap hashMap)" )
            ENDIF
            ::setObjectConfigFile_1( l_objectConfigFileName )
        ENDIF
        l_type := l_hashMap:get_1( OutputTypeData_jcls():getInstance_0():f_NAME )
        IF ( ! l_stringValidationUtil:isEmpty_1( l_type ) )
            IF ( ::getObjectConfigInterface_0() == NIL )
                ::setObjectConfigInterface_1( TransformInfoObjectConfig():jinit_TransformInfoObjectConfig_1( Self ) )
            ENDIF
            ::getObjectConfigInterface_0():setOutputTypeName_1( l_type )
        ENDIF
        l_aTemplateFileName := l_hashMap:get_1( l_transformInfoData:f_TEMPLATEFILENAME )
        IF ( ! l_stringValidationUtil:isEmpty_1( l_aTemplateFileName ) )
            Self:f_templateFileName := l_aTemplateFileName
        ENDIF
        l_aTemplate := l_hashMap:get_1( l_transformInfoData:f_TEMPLATE )
        IF ( ! l_stringValidationUtil:isEmpty_1( l_aTemplate ) )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"TransformInfo override Template for: " + ::getName_0() ), Self, e"override(HashMap hashMap)" )
            ENDIF
            l_fileDataString := CryptFileReader():jinit_CryptFileReader_2( TransformInfoTemplateData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION, TransformInfoTemplateData_jcls():getInstance_0():f_ENCRYPTED_EXTENSION ):get_1( AbPath():jinit_AbPath_2( l_fileAbPath:toString_0(), l_aTemplate ) )
            IF ( ! l_stringValidationUtil:isEmpty_1( l_fileDataString ) )
                Self:f_template := l_fileDataString
            ENDIF
        ENDIF
        l_aDataFileName := l_hashMap:get_1( l_transformInfoData:f_DATAFILENAME )
        IF ( ! l_stringValidationUtil:isEmpty_1( l_aDataFileName ) )
            Self:f_dataFileName := l_aDataFileName
        ENDIF
        l_aData := l_hashMap:get_1( l_transformInfoData:f_DATA )
        IF ( ! l_stringValidationUtil:isEmpty_1( l_aData ) )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"TransformInfo override Data for: " + ::getName_0() ), Self, e"override(HashMap hashMap)" )
            ENDIF
            l_fileDataString := CryptFileReader():jinit_CryptFileReader_2( TransformInfoDataData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION, TransformInfoDataData_jcls():getInstance_0():f_ENCRYPTED_EXTENSION ):get_1( AbPath():jinit_AbPath_2( l_fileAbPath:toString_0(), l_aData ) )
            IF ( ! l_stringValidationUtil:isEmpty_1( l_fileDataString ) )
                Self:f_data := l_fileDataString
            ENDIF
        ENDIF
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Name: " )
            l_stringBuffer:append_1( l_aName )
            l_stringBuffer:append_1( e"\nTemp Object File: " )
            l_stringBuffer:append_1( l_aObject )
            l_stringBuffer:append_1( e"\nTemp Object Config File: " )
            l_stringBuffer:append_1( ::getObjectConfigFilePath_0():toString_0() )
            l_stringBuffer:append_1( e"\nTemp Template File: " )
            l_stringBuffer:append_1( l_aTemplate )
            l_stringBuffer:append_1( e"\nTemp Data File: " )
            l_stringBuffer:append_1( l_aData )
            l_stringBuffer:append_1( e"\nStore Name: " )
            l_stringBuffer:append_1( l_aStoreName )
            l_stringBuffer:append_1( e"\nObjectFile: " )
            l_stringBuffer:append_1( ::getObjectFile_0() )
            l_stringBuffer:append_1( e"->TransformInfo" )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"TransformInfoInterface(HashMap)" )
        ENDIF
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
            Self:f_logUtil:putF_3( ::log_0(), Self, e"override" )
        ENDIF
    RETURN NIL

    
METHOD log_0() CLASS TransformInfo
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Name: " )
        l_stringBuffer:append_1( Self:f_name )
        l_stringBuffer:append_1( e"\nObject File: " )
        l_stringBuffer:append_1( Self:f_objectFileName )
        l_stringBuffer:append_1( e"\nObject Config File Path: " )
        l_stringBuffer:append_1( ::getObjectConfigFile_0() )
        l_stringBuffer:append_1( e"\nTemplate File: " )
        l_stringBuffer:append_1( Self:f_templateFileName )
        l_stringBuffer:append_1( e"\nData File: " )
        l_stringBuffer:append_1( Self:f_dataFileName )
        l_stringBuffer:append_1( e"\nStore Name: " )
        l_stringBuffer:append_1( Self:f_storeName )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
        l_stringBuffer:append_1( ::getObjectFile_0() )
        l_stringBuffer:append_1( e"->TransformInfo" )
        l_stringBuffer:append_1( e"TransformInfoInterface(HashMap)" )
        RETURN l_stringBuffer:toString_0()

    
METHOD setName_1(l_value) CLASS TransformInfo
        Self:f_name := l_value
    RETURN NIL

    
METHOD setStoreName_1(l_value) CLASS TransformInfo
        Self:f_storeName := l_value
    RETURN NIL

    
METHOD getStoreName_0() CLASS TransformInfo
        RETURN Self:f_storeName

    
METHOD setObject_1(l_anyType) CLASS TransformInfo
        Self:f_anyType := l_anyType
    RETURN NIL

    
METHOD setObjectFile_1(l_value) CLASS TransformInfo
        Self:f_objectFileName := l_value
    RETURN NIL

    
METHOD setTemplate_1(l_value) CLASS TransformInfo
        Self:f_template := l_value
    RETURN NIL

    
METHOD setTemplateFile_1(l_value) CLASS TransformInfo
        Self:f_templateFileName := l_value
    RETURN NIL

    
METHOD setObjectConfigFileName_1(l_value) CLASS TransformInfo
        Self:f_objectConfigFileName := l_value
    RETURN NIL

    
METHOD setObjectConfigFile_1(l_value) CLASS TransformInfo
        Self:f_objectConfigFileName := l_value
        ::setObjectConfigInterface_1( TransformInfoObjectConfigAndMani_0fbf8376fd_jcls():getInstance_0():getInstance_3( Self:f_abeClientInformation, Self, ::getObjectConfigFilePath_0() ) )
    RETURN NIL

    
METHOD setObjectConfig_1(l_value) CLASS TransformInfo
   LOCAL l_document
        l_document := DomDocumentHelper_jcls():create_1( l_value )
        ::setObjectConfigInterface_1( TransformInfoObjectConfigAndMani_0fbf8376fd_jcls():getInstance_0():getInstance_3( Self:f_abeClientInformation, Self, l_document ) )
    RETURN NIL

    
METHOD setDataFile_1(l_value) CLASS TransformInfo
        Self:f_dataFileName := l_value
    RETURN NIL

    
METHOD setData_1(l_value) CLASS TransformInfo
        Self:f_data := l_value
    RETURN NIL

    
METHOD getName_0() CLASS TransformInfo
        RETURN Self:f_name

    
METHOD getObject_0() CLASS TransformInfo
        RETURN Self:f_anyType

    
METHOD getObjectFile_0() CLASS TransformInfo
        RETURN Self:f_objectFileName

    
METHOD getTemplate_0() CLASS TransformInfo
        RETURN Self:f_template

    
METHOD getTemplateFile_0() CLASS TransformInfo
        RETURN Self:f_templateFileName

    
METHOD getTemplateFilePath_0() CLASS TransformInfo
        RETURN AbFilePath():jinit_AbFilePath_1( ::getTemplateFile_0() )

    
METHOD getObjectConfigFilePath_0() CLASS TransformInfo
        RETURN AbFilePath():jinit_AbFilePath_1( ::getObjectConfigFile_0() )

    
METHOD getDataFilePath_0() CLASS TransformInfo
        RETURN AbFilePath():jinit_AbFilePath_1( ::getDataFile_0() )

    
METHOD getObjectConfigFile_0() CLASS TransformInfo
        RETURN Self:f_objectConfigFileName

    
METHOD getData_0() CLASS TransformInfo
   LOCAL l_stringValidationUtil, l_dataFileString, l_fileData, jvcN81598, l_e, l_stringBuffer, jvcN82067
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        l_dataFileString := ::getDataFile_0()
        IF ( ! l_stringValidationUtil:isEmpty_1( l_dataFileString ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_fileData := CryptFileReader():jinit_CryptFileReader_2( TransformInfoDataData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION, TransformInfoDataData_jcls():getInstance_0():f_ENCRYPTED_EXTENSION ):get_1( ::getDataFilePath_0() )
                IF ( ! l_stringValidationUtil:isEmpty_1( Self:f_data ) )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                        Self:f_logUtil:putF_3( ( e"Data File overriding existing data: " + JR_Str( ::getDataFilePath_0() ) ), Self, e"getData()" )
                    ENDIF
                ENDIF
                Self:f_data := l_fileData
            RECOVER USING jvcN81598
                IF ValType( jvcN81598 ) != "C"
                    jvcN81598 := JR_Caught( jvcN81598 )
                    IF JR_InstanceOf( jvcN81598, "Exception" )
                    l_e := jvcN81598
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                    Self:f_logUtil:put_4( ( e"Could Not Load Data from: " + JR_Str( ::getDataFile_0() ) ), Self, e"getData()", l_e )
                ENDIF
                    ELSE
                        Break( jvcN81598 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDIF
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ! l_stringValidationUtil:isEmpty_1( Self:f_data ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                    Self:f_logUtil:putF_3( ( e"Data: " + XmlDocumentHelper_jcls():toString_1( DomDocumentHelper_jcls():create_1( ::f_data ) ) ), Self, e"getData()" )
                ENDIF
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( e"Name: " )
                    l_stringBuffer:append_1( Self:f_name )
                    l_stringBuffer:append_1( e"\nEmpty Data For: " )
                    l_stringBuffer:append_1( l_dataFileString )
                    l_stringBuffer:append_1( e"\nPath: " )
                    l_stringBuffer:append_1( ::getDataFilePath_0():toFileSystemString_0() )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"getData()" )
                    ENDIF
                ENDIF
            ENDIF
        RECOVER USING jvcN82067
            IF ValType( jvcN82067 ) != "C"
                jvcN82067 := JR_Caught( jvcN82067 )
                IF JR_InstanceOf( jvcN82067, "Exception" )
                l_e := jvcN82067
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( ( e"Could Not Preview Data: " + Self:f_data ), Self, e"getData()", l_e )
            ENDIF
                ELSE
                    Break( jvcN82067 )
                ENDIF
            ENDIF
        END SEQUENCE
        RETURN Self:f_data

    
METHOD getDataDocument_0() CLASS TransformInfo
   LOCAL l_localData, l_stringValidationUtil, l_document
        l_localData := ::getData_0()
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        IF l_stringValidationUtil:isEmpty_1( l_localData )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:putF_3( e"No Data So Creating New Document", Self, e"getDataDocument()" )
            ENDIF
            RETURN DomDocumentHelper_jcls():create_0()
        ELSE
            l_document := DomDocumentHelper_jcls():create_1( l_localData )
            RETURN l_document
        ENDIF
    RETURN NIL

    
METHOD getDataFile_0() CLASS TransformInfo
        RETURN Self:f_dataFileName

    
METHOD toHashMap_0() CLASS TransformInfo
   LOCAL l_transformInfoData, l_hashMap, l_calendar, l_time
        l_transformInfoData := TransformInfoData_jcls():getInstance_0()
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( l_transformInfoData:f_NAME, Self:f_name )
        l_hashMap:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, Self:f_storeName )
        l_hashMap:put_2( l_transformInfoData:f_OBJECTFILENAME, Self:f_objectFileName )
        l_hashMap:put_2( l_transformInfoData:f_OBJECT, Self:f_anyType )
        l_hashMap:put_2( l_transformInfoData:f_OBJECTCONFIGFILENAME, ::getObjectConfigFile_0() )
        l_hashMap:put_2( l_transformInfoData:f_OBJECTCONFIG, Encoder_jcls():encode_1( ::getObjectConfigInterface_0():toString_0():getBytes_0() ) )
        l_hashMap:put_2( l_transformInfoData:f_TEMPLATEFILENAME, Self:f_templateFileName )
        l_hashMap:put_2( l_transformInfoData:f_TEMPLATE, Self:f_template )
        l_hashMap:put_2( l_transformInfoData:f_DATAFILENAME, Self:f_dataFileName )
        l_hashMap:put_2( l_transformInfoData:f_DATA, Encoder_jcls():encode_1( Self:f_data:getBytes_0() ) )
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
        l_hashMap:put_2( EntryData_jcls():getInstance_0():f_LASTMODIFIED, l_time )
        RETURN l_hashMap

    
METHOD toVector_0() CLASS TransformInfo
   LOCAL l_vector, l_calendar, l_time
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_vector:add_1( Self:f_name )
        l_vector:add_1( Self:f_storeName )
        l_vector:add_1( Self:f_objectFileName )
        l_vector:add_1( Self:f_anyType )
        l_vector:add_1( ::getObjectConfigFile_0() )
        l_vector:add_1( Encoder_jcls():encode_1( ::getObjectConfigInterface_0():toString_0():getBytes_0() ) )
        l_vector:add_1( Self:f_templateFileName )
        l_vector:add_1( Self:f_template )
        l_vector:add_1( Self:f_dataFileName )
        l_vector:add_1( Encoder_jcls():encode_1( Self:f_data:getBytes_0() ) )
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
        l_vector:add_1( l_time )
        l_vector:add_1( l_time )
        RETURN l_vector

    
METHOD getKey_0() CLASS TransformInfo
        RETURN ::getName_0()

    
METHOD setChild_0() CLASS TransformInfo
        Self:f_isChild := .T.
    RETURN NIL

    
METHOD isChild_0() CLASS TransformInfo
        RETURN Self:f_isChild

    
METHOD getObjectConfigInterface_0() CLASS TransformInfo
        RETURN Self:f_objectConfigInterface

    
METHOD setObjectConfigInterface_1(l_objectConfigInterface) CLASS TransformInfo
        Self:f_objectConfigInterface := l_objectConfigInterface
    RETURN NIL



