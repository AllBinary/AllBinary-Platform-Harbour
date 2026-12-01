// Generated Code Do Not Modify
// package org.allbinary.logic.io.path
#include "hbclass.ch"

CREATE CLASS AbPathData INHERIT JObject
   VAR f_EXTENSION_SEP
   VAR f_SEPARATORCHAR INIT 0
   VAR f_SEPARATOR
   METHOD initFields_AbPathData()
   METHOD jinit_AbPathData_0()
   METHOD getExtensionIndex_1(l_filePath)
   METHOD getExtensionWithDot_1(l_filePath)
   METHOD getExtension_1(l_filePath)
   METHOD getNameFromPath_1(l_path)
   METHOD removeNameFromPath_1(l_path)
ENDCLASS

CREATE CLASS AbPathData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AbPathData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbPathData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbPathData_jstatics
    ::f_instance := AbPathData():jinit_AbPathData_0()
   RETURN Self

METHOD initFields_AbPathData() CLASS AbPathData
   AbPathData_jcls()
    ::f_EXTENSION_SEP := CommonSeps_jcls():getInstance_0():f_PERIOD
    ::f_SEPARATORCHAR := 47
    ::f_SEPARATOR := CommonSeps_jcls():getInstance_0():f_FORWARD_SLASH
   RETURN Self

    
METHOD getInstance_0() CLASS AbPathData_jstatics
        RETURN AbPathData_jcls():f_instance

    
METHOD jinit_AbPathData_0() CLASS AbPathData
   ::JObject:jinit_JObject_0()
   ::initFields_AbPathData()
   RETURN Self

    
METHOD getExtensionIndex_1(l_filePath) CLASS AbPathData
   LOCAL l_indexOfFileExtensionDelmiter, l_indexOfLatDelimiter
        l_indexOfFileExtensionDelmiter := l_filePath:lastIndexOf_1( Self:f_EXTENSION_SEP )
        l_indexOfLatDelimiter := l_filePath:lastIndexOf_1( JR_CharString( Self:f_SEPARATORCHAR ) )
        IF ( l_indexOfFileExtensionDelmiter < 0 )
            RETURN JR_I32( - ( 1 ) )
        ENDIF
        IF ( l_indexOfFileExtensionDelmiter < l_indexOfLatDelimiter )
            RETURN JR_I32( - ( 1 ) )
        ENDIF
        RETURN l_indexOfFileExtensionDelmiter

    
METHOD getExtensionWithDot_1(l_filePath) CLASS AbPathData
   LOCAL l_indexOfFileExtensionDelmiter, l_extension
        l_indexOfFileExtensionDelmiter := ::getExtensionIndex_1( l_filePath )
        l_extension := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        IF ( l_indexOfFileExtensionDelmiter >= 0 )
            l_extension := l_filePath:substring_1( l_indexOfFileExtensionDelmiter )
        ENDIF
        RETURN l_extension

    
METHOD getExtension_1(l_filePath) CLASS AbPathData
   LOCAL l_indexOfFileExtensionDelmiter, l_extension
        l_indexOfFileExtensionDelmiter := ::getExtensionIndex_1( l_filePath )
        l_extension := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        IF ( l_indexOfFileExtensionDelmiter >= 0 )
            l_extension := l_filePath:substring_1( JR_I32( l_indexOfFileExtensionDelmiter + 1 ) )
        ENDIF
        RETURN l_extension

    
METHOD getNameFromPath_1(l_path) CLASS AbPathData
   LOCAL l_endIndex, l_categoryName
        l_endIndex := l_path:lastIndexOf_1( JR_CharString( Self:f_SEPARATORCHAR ) )
        IF ( l_endIndex < 0 )
            l_endIndex := l_path:lastIndexOf_1( FilePathData_jcls():getInstance_0():f_SEPARATORCHAR )
        ENDIF
        IF ( l_endIndex < 0 )
            RETURN l_path
        ENDIF
        IF ( l_path:length_0() == JR_I32( l_endIndex + 1 ) )
            l_categoryName := l_path:substring_2( 0, l_endIndex )
            RETURN ::getNameFromPath_1( l_categoryName )
        ELSE
            l_categoryName := l_path:substring_1( JR_I32( l_endIndex + 1 ) )
            RETURN l_categoryName
        ENDIF
    RETURN NIL

    
METHOD removeNameFromPath_1(l_path) CLASS AbPathData
   LOCAL l_endIndex, l_pathWithoutName
        l_endIndex := l_path:lastIndexOf_1( JR_CharString( Self:f_SEPARATORCHAR ) )
        IF ( l_endIndex < 0 )
            l_endIndex := l_path:lastIndexOf_1( FilePathData_jcls():getInstance_0():f_SEPARATORCHAR )
        ENDIF
        IF ( l_endIndex < 0 )
            RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        ENDIF
        IF ( l_path:length_0() == JR_I32( l_endIndex + 1 ) )
            RETURN ::removeNameFromPath_1( l_path:substring_2( 0, JR_I32( l_endIndex - 1 ) ) )
        ELSE
            l_pathWithoutName := l_path:substring_2( 0, l_endIndex )
            RETURN l_pathWithoutName
        ENDIF
    RETURN NIL



