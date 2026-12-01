// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.objectConfig.generator
#include "hbclass.ch"

CREATE CLASS StoreFileGenerator INHERIT TransformInfoObjectConfigGenerator
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_output
   VAR f_fileAbPath
   VAR f_file
   METHOD initFields_StoreFileGenerator()
   METHOD jinit_StoreFileGenerator_1(l_transformInfoInterface)
   METHOD process_1(l_input)
ENDCLASS

CREATE CLASS StoreFileGenerator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFileGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFileGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFileGenerator_jstatics
   RETURN Self

METHOD initFields_StoreFileGenerator() CLASS StoreFileGenerator
   StoreFileGenerator_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_StoreFileGenerator_1(l_transformInfoInterface) CLASS StoreFileGenerator
   LOCAL l_httpTransformInfoInterface, l_weblisketSession, l_stringBuffer, l_abPath, l_fileName, l_stringValidationUtil, l_transformInfoHttpStoreInterface, l_outputMappingHashMap, l_replace, l_tempOutput
   ::TransformInfoObjectConfigGenerator:jinit_TransformInfoObjectConfigGenerator_0()
   ::initFields_StoreFileGenerator()
        l_httpTransformInfoInterface := l_transformInfoInterface
        l_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_httpTransformInfoInterface:getPropertiesHashMap_0(), l_httpTransformInfoInterface:getPageContext_0() )
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( URLGLOBALS_jcls():getWebappPath_0() )
        l_stringBuffer:append_1( l_weblisketSession:getStoreName_0() )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        l_abPath := AbPath():jinit_AbPath_2( l_stringBuffer:toString_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        l_fileName := l_httpTransformInfoInterface:getPropertiesHashMap_0():get_1( InputOutputTypeData_jcls():getInstance_0():f_FILE )
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        IF l_stringValidationUtil:isEmpty_1( l_fileName )
            l_transformInfoHttpStoreInterface := l_transformInfoInterface
            l_fileName := l_transformInfoInterface:getName_0():substring_1( JR_I32( l_transformInfoHttpStoreInterface:getStoreName_0():length_0() + 1 ) )
            l_outputMappingHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_outputMappingHashMap:put_2( TransformInfosData_jcls():getInstance_0():f_PREVIEW, e"Preview" )
            l_outputMappingHashMap:put_2( TransformInfosData_jcls():getInstance_0():f_SMALL_PREVIEW, e"SmallPreview" )
            l_outputMappingHashMap:put_2( CommonSeps_jcls():getInstance_0():f_SPACE, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            l_replace := Replace():jinit_Replace_1( l_outputMappingHashMap )
            l_fileName := l_replace:all_1( l_fileName )
        ENDIF
        IF l_stringValidationUtil:isEmpty_1( l_fileName )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"TransformInfoObjectConfigGenerator FileName Not Specified" ) ) )
        ENDIF
        l_tempOutput := l_httpTransformInfoInterface:getPropertiesHashMap_0():get_1( InputOutputTypeData_jcls():getInstance_0():f_NAME )
        IF l_stringValidationUtil:isEmpty_1( l_tempOutput )
            l_tempOutput := InputOutputTypeData_jcls():getInstance_0():f_DEFAULT
        ENDIF
        Self:f_output := l_tempOutput
        IF l_stringValidationUtil:isEmpty_1( Self:f_output )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"TransformInfoObjectConfigGenerator Output=extension Not Specified" ) ) )
        ENDIF
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_fileName )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_EXTENSION_SEP )
        l_stringBuffer:append_1( Self:f_output )
        l_abPath := AbPath():jinit_AbPath_2( l_abPath:toString_0(), l_stringBuffer:toString_0() )
        Self:f_fileAbPath := l_abPath
        Self:f_file := AbFile_jcls():createAbFileFromAbPath_1( Self:f_fileAbPath )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"File: " + Self:f_fileAbPath:toString_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD process_1(l_input) CLASS StoreFileGenerator
   LOCAL l_inputStream
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( e"Processing", Self, Self:f_commonStrings:f_PROCESS )
        ENDIF
        IF ( ! Self:f_file:exists_0() )
            Self:f_file:createNewFile_0()
        ENDIF
        IF Self:f_file:exists_0()
            l_inputStream := ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_input:getBytes_0() )
            FileUtil_jcls():getInstance_0():write_2( l_inputStream, Self:f_file )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Could Not Create: " + Self:f_fileAbPath:toString_0() ) ) ) )
        ENDIF
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( e"Processed", Self, Self:f_commonStrings:f_PROCESS )
        ENDIF
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING



