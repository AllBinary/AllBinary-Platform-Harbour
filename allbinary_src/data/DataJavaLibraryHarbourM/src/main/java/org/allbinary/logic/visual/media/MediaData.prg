// Generated Code Do Not Modify
// package org.allbinary.logic.visual.media
#include "hbclass.ch"

CREATE CLASS MediaData INHERIT JObject
   VAR f_name
   VAR f_type
   VAR f_extension
   METHOD initFields_MediaData()
   METHOD jinit_MediaData_1(l_a_Name)
   METHOD getName_0()
   METHOD getType_0()
   METHOD getExtension_0()
   METHOD isConvertableTo_1(l_mediaData)
   METHOD toString_0()
ENDCLASS

CREATE CLASS MediaData_jstatics
   VAR f_hashMap
   METHOD jclinit()
   METHOD get_1(l_a_Name)
   METHOD getDefault_0()
   METHOD toHashMap_0()
ENDCLASS

FUNCTION MediaData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MediaData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MediaData_jstatics
    ::f_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
   RETURN Self

METHOD initFields_MediaData() CLASS MediaData
   MediaData_jcls()
   RETURN Self

    
METHOD jinit_MediaData_1(l_a_Name) CLASS MediaData
   ::JObject:jinit_JObject_0()
   ::initFields_MediaData()
        Self:f_name := l_a_Name
        Self:f_extension := ( e"." + Self:f_name )
        Self:f_type := MediaTypeData_jcls():getInstance_0():f_NOT_RESIZABLE_MEDIA
        MediaData_jcls():f_hashMap:put_2( l_a_Name, Self )
   RETURN Self

    
METHOD getName_0() CLASS MediaData
        RETURN Self:f_name

    
METHOD getType_0() CLASS MediaData
        RETURN Self:f_type

    
METHOD getExtension_0() CLASS MediaData
        RETURN Self:f_extension

    
METHOD isConvertableTo_1(l_mediaData) CLASS MediaData
        IF ( ( JR_Eq( Self, MediaDataFactory_jcls():getInstance_0():f_GIF ) ) .AND. ( JR_Eq( l_mediaData, MediaDataFactory_jcls():getInstance_0():f_JPG ) ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD toString_0() CLASS MediaData
        RETURN ::getName_0()

    
METHOD get_1(l_a_Name) CLASS MediaData_jstatics
   LOCAL l_mediaData
        l_mediaData := MediaData_jcls():f_hashMap:get_1( l_a_Name )
        IF ( l_mediaData != NIL )
            RETURN l_mediaData
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No Such MediaData" ) ) )
        ENDIF
    RETURN NIL

    
METHOD getDefault_0() CLASS MediaData_jstatics
        RETURN MediaDataFactory_jcls():getInstance_0():f_JPG

    
METHOD toHashMap_0() CLASS MediaData_jstatics
        RETURN MediaData_jcls():f_hashMap



