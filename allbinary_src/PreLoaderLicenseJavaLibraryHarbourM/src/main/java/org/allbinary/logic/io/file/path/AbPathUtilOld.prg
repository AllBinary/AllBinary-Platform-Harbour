// Generated Code Do Not Modify
// package org.allbinary.logic.io.file.path
#include "hbclass.ch"

CREATE CLASS AbPathUtilOld INHERIT JObject
   VAR f_logUtil
   VAR f_abPathData
   VAR f_filePathData
   METHOD initFields_AbPathUtilOld()
   METHOD jinit_AbPathUtilOld_0()
   METHOD getExtension_1_AbFilePath(l_abFilePath)
   METHOD getExtension_1_AbPath(l_abPath)
   METHOD getExtension_1_String(l_filePath)
   METHOD getWithoutExtension_1_AbFilePath(l_abFilePath)
   METHOD getWithoutExtension_1_AbPath(l_abPath)
   METHOD getWithoutExtension_1_String(l_filePath)
   METHOD isValid_1(l_path)
   METHOD isValidStart_1(l_path)
   METHOD isValidEnd_1(l_path)
   METHOD adjustStart_1(l_path)
   METHOD adjustEnd_1(l_path)
   METHOD adjust_1(l_path)
   METHOD getNameFromPath_1(l_categoryPath)
   METHOD removeNameFromPath_1(l_categoryPath)
   METHOD getExtension_1(a1)
   METHOD getWithoutExtension_1(a1)
ENDCLASS

CREATE CLASS AbPathUtilOld_jstatics
   VAR f_instance
   VAR f_MIN INIT 4
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AbPathUtilOld_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbPathUtilOld_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbPathUtilOld_jstatics
    ::f_instance := AbPathUtilOld():jinit_AbPathUtilOld_0()
   RETURN Self

METHOD initFields_AbPathUtilOld() CLASS AbPathUtilOld
   AbPathUtilOld_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_abPathData := AbPathData_jcls():getInstance_0()
    ::f_filePathData := FilePathData_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS AbPathUtilOld_jstatics
        RETURN AbPathUtilOld_jcls():f_instance

    
METHOD jinit_AbPathUtilOld_0() CLASS AbPathUtilOld
   ::JObject:jinit_JObject_0()
   ::initFields_AbPathUtilOld()
   RETURN Self

    
METHOD getExtension_1_AbFilePath(l_abFilePath) CLASS AbPathUtilOld
        RETURN ::getExtension_1( l_abFilePath:toString_0() )

    
METHOD getExtension_1_AbPath(l_abPath) CLASS AbPathUtilOld
        RETURN ::getExtension_1( l_abPath:toString_0() )

    
METHOD getExtension_1_String(l_filePath) CLASS AbPathUtilOld
   LOCAL l_beginIndex, l_extension
        IF ( l_filePath:length_0() < AbPathUtilOld_jcls():f_MIN )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Could not be a file path since its less that 4 characters" ) ) )
        ENDIF
        l_beginIndex := JR_I32( l_filePath:length_0() - AbPathUtilOld_jcls():f_MIN )
        l_extension := l_filePath:substring_1( JR_I32( l_beginIndex + 1 ) )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"FileExtension: " + l_extension ), Self, e"getExtension()" )
        ENDIF
        RETURN l_extension

    
METHOD getWithoutExtension_1_AbFilePath(l_abFilePath) CLASS AbPathUtilOld
        RETURN ::getWithoutExtension_1( l_abFilePath:toString_0() )

    
METHOD getWithoutExtension_1_AbPath(l_abPath) CLASS AbPathUtilOld
        RETURN ::getWithoutExtension_1( l_abPath:toString_0() )

    
METHOD getWithoutExtension_1_String(l_filePath) CLASS AbPathUtilOld
   LOCAL l_endIndex, l_pathWithoutExtension
        IF ( l_filePath:length_0() < AbPathUtilOld_jcls():f_MIN )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Could not be a file path since its less that 4 characters" ) ) )
        ENDIF
        l_endIndex := JR_I32( l_filePath:length_0() - AbPathUtilOld_jcls():f_MIN )
        l_pathWithoutExtension := l_filePath:substring_2( 0, l_endIndex )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"FileWithoutExtension: " + l_pathWithoutExtension ), Self, e"getWithoutExtension()" )
        ENDIF
        RETURN l_pathWithoutExtension

    
METHOD isValid_1(l_path) CLASS AbPathUtilOld
        IF ::isValidStart_1( l_path )
            IF ::isValidEnd_1( l_path )
                RETURN .T.
            ENDIF
        ENDIF
        RETURN .F.

    
METHOD isValidStart_1(l_path) CLASS AbPathUtilOld
        IF ( l_path:charAt_1( 0 ) == Self:f_abPathData:f_SEPARATORCHAR )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isValidEnd_1(l_path) CLASS AbPathUtilOld
        IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_path )
            RETURN .F.
        ENDIF
        IF ( l_path:charAt_1( JR_I32( l_path:length_0() - 1 ) ) == Self:f_abPathData:f_SEPARATORCHAR )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD adjustStart_1(l_path) CLASS AbPathUtilOld
        IF ( ! ::isValidStart_1( l_path ) )
            l_path := ( Self:f_abPathData:f_SEPARATOR + l_path )
        ENDIF
        RETURN l_path

    
METHOD adjustEnd_1(l_path) CLASS AbPathUtilOld
        IF ( ! ::isValidEnd_1( l_path ) )
            l_path := ( l_path + Self:f_abPathData:f_SEPARATOR )
        ENDIF
        RETURN l_path

    
METHOD adjust_1(l_path) CLASS AbPathUtilOld
        IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_path )
            RETURN Self:f_abPathData:f_SEPARATOR
        ENDIF
        IF ( l_path:indexOf_1( e"\\" ) >= 0 )
            l_path := l_path:replace_2( 92, Self:f_abPathData:f_SEPARATORCHAR )
        ENDIF
        RETURN l_path

    
METHOD getNameFromPath_1(l_categoryPath) CLASS AbPathUtilOld
   LOCAL l_endIndex, l_categoryName
        l_endIndex := l_categoryPath:lastIndexOf_1( Self:f_abPathData:f_SEPARATOR )
        IF ( l_endIndex < 0 )
            l_endIndex := l_categoryPath:lastIndexOf_1( JR_CharString( Self:f_filePathData:f_SEPARATORCHAR ) )
        ENDIF
        IF ( l_endIndex < 0 )
            RETURN l_categoryPath
        ENDIF
        IF ( l_categoryPath:length_0() == JR_I32( l_endIndex + 1 ) )
            l_categoryName := l_categoryPath:substring_2( 0, l_endIndex )
            RETURN ::getNameFromPath_1( l_categoryName )
        ELSE
            l_categoryName := l_categoryPath:substring_1( JR_I32( l_endIndex + 1 ) )
            RETURN l_categoryName
        ENDIF
    RETURN NIL

    
METHOD removeNameFromPath_1(l_categoryPath) CLASS AbPathUtilOld
   LOCAL l_endIndex, l_categoryName
        l_endIndex := l_categoryPath:lastIndexOf_1( Self:f_abPathData:f_SEPARATOR )
        IF ( l_endIndex < 0 )
            l_endIndex := l_categoryPath:lastIndexOf_1( JR_CharString( Self:f_filePathData:f_SEPARATORCHAR ) )
        ENDIF
        IF ( l_endIndex < 0 )
            RETURN AbPath_jcls():createAbPath_0()
        ENDIF
        IF ( l_categoryPath:length_0() == JR_I32( l_endIndex + 1 ) )
            RETURN ::removeNameFromPath_1( l_categoryPath:substring_2( 0, JR_I32( l_endIndex - 1 ) ) )
        ELSE
            l_categoryName := l_categoryPath:substring_2( 0, l_endIndex )
            RETURN AbPath():jinit_AbPath_2( l_categoryName, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        ENDIF
    RETURN NIL


METHOD getExtension_1(a1) CLASS AbPathUtilOld
    IF JR_IsStr(a1)
        RETURN ::getExtension_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "AbFilePath")
        RETURN ::getExtension_1_AbFilePath(a1)
    ENDIF
    IF JR_IsA(a1, "AbPath")
        RETURN ::getExtension_1_AbPath(a1)
    ENDIF
    RETURN ::getExtension_1_String(a1)

METHOD getWithoutExtension_1(a1) CLASS AbPathUtilOld
    IF JR_IsStr(a1)
        RETURN ::getWithoutExtension_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "AbFilePath")
        RETURN ::getWithoutExtension_1_AbFilePath(a1)
    ENDIF
    IF JR_IsA(a1, "AbPath")
        RETURN ::getWithoutExtension_1_AbPath(a1)
    ENDIF
    RETURN ::getWithoutExtension_1_String(a1)


