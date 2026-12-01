// Generated Code Do Not Modify
// package org.allbinary.image
#include "hbclass.ch"

CREATE CLASS ImageCacheBase INHERIT JObject
   VAR f_logUtil
   VAR f_imageFactory
   VAR f_hashtable
   VAR f_SIZE INIT 0
   VAR f_widths
   VAR f_heights
   VAR f_listOfList
   VAR f_availableListOfList
   VAR f_volume INIT 0
   VAR f_nextIndex INIT 0
   METHOD initFields_ImageCacheBase()
   METHOD jinit_ImageCacheBase_0()
   METHOD getImage_1(l_resourceId)
   METHOD releaseAll_0()
   METHOD getIndexWH_2(l_width, l_height)
   METHOD getFromAvailable_3(l_foundIndex, l_width, l_height)
   METHOD get_3(l_caller, l_width, l_height)
   METHOD getWithKey_1(l_key)
   METHOD createImage_3(l_caller, l_width, l_height)
   METHOD createImageFromInputStream_2(l_key, l_inputStream)
   METHOD toString_0()
   METHOD getHashtableP_0()
   METHOD init_1(l_image)
   METHOD initProgress_0()
ENDCLASS

CREATE CLASS ImageCacheBase_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageCacheBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageCacheBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageCacheBase_jstatics
   RETURN Self

METHOD initFields_ImageCacheBase() CLASS ImageCacheBase
   ImageCacheBase_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_imageFactory := ImageFactory_jcls():getInstance_0()
    ::f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
    ::f_SIZE := 128
    ::f_widths := JR_NewArray( Self:f_SIZE, 0 )
    ::f_heights := JR_NewArray( Self:f_SIZE, 0 )
    ::f_listOfList := JR_NewArray( Self:f_SIZE, NIL )
    ::f_availableListOfList := JR_NewArray( Self:f_SIZE, NIL )
    ::f_volume := 0
    ::f_nextIndex := 0
   RETURN Self

    
METHOD jinit_ImageCacheBase_0() CLASS ImageCacheBase
   LOCAL l_index, jvforN74828, jvforN74970
   ::JObject:jinit_JObject_0()
   ::initFields_ImageCacheBase()
        l_index := JR_I32( Len( Self:f_listOfList ) - 1 )
        jvforN74828 := .T.
        DO WHILE IIF( jvforN74828, ( jvforN74828 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            Self:f_listOfList[ l_index + 1 ] := BasicArrayListD():jinit_BasicArrayListD_0()
        ENDDO
        l_index := JR_I32( Len( Self:f_availableListOfList ) - 1 )
        jvforN74970 := .T.
        DO WHILE IIF( jvforN74970, ( jvforN74970 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            Self:f_availableListOfList[ l_index + 1 ] := BasicArrayListD():jinit_BasicArrayListD_0()
        ENDDO
   RETURN Self

    
METHOD getImage_1(l_resourceId) CLASS ImageCacheBase
   LOCAL l_imageCanBeNull
        l_imageCanBeNull := Self:f_hashtable:get_1( l_resourceId )
        IF ( l_imageCanBeNull == NIL )
            RETURN NullImage_jcls():f_NULL_IMAGE
        ENDIF
        RETURN l_imageCanBeNull

    
METHOD releaseAll_0() CLASS ImageCacheBase
   LOCAL l_index, jvforN75328
        l_index := JR_I32( Len( Self:f_listOfList ) - 1 )
        jvforN75328 := .T.
        DO WHILE IIF( jvforN75328, ( jvforN75328 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            Self:f_availableListOfList[ l_index + 1 ]:clear_0()
            Self:f_availableListOfList[ l_index + 1 ]:addAllList_1( Self:f_listOfList[ l_index + 1 ] )
        ENDDO
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"ImageCache: " ):append_1( ::toString_0() ):toString_0(), Self, e"releaseAll" )
    RETURN NIL

    
METHOD getIndexWH_2(l_width, l_height) CLASS ImageCacheBase
   LOCAL l_foundIndex, l_size, l_index, jvforN75708
        l_foundIndex := JR_I32( - ( 1 ) )
        l_size := Len( Self:f_widths )
        l_index := 0
        jvforN75708 := .T.
        DO WHILE IIF( jvforN75708, ( jvforN75708 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            IF ( ( Self:f_widths[ l_index + 1 ] == l_width ) .AND. ( Self:f_heights[ l_index + 1 ] == l_height ) )
                l_foundIndex := l_index
                RETURN l_foundIndex
            ENDIF
        ENDDO
        RETURN l_foundIndex

    
METHOD getFromAvailable_3(l_foundIndex, l_width, l_height) CLASS ImageCacheBase
   LOCAL l_list
        IF ( l_foundIndex != JR_I32( - ( 1 ) ) )
            IF ( Self:f_availableListOfList[ l_foundIndex + 1 ]:size_0() > 0 )
                l_list := Self:f_availableListOfList[ l_foundIndex + 1 ]
                RETURN l_list:removeAt_1( JR_I32( l_list:size_0() - 1 ) )
            ENDIF
        ENDIF
        RETURN NullImage_jcls():f_NULL_IMAGE

    
METHOD get_3(l_caller, l_width, l_height) CLASS ImageCacheBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getWithKey_1(l_key) CLASS ImageCacheBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD createImage_3(l_caller, l_width, l_height) CLASS ImageCacheBase
        RETURN Self:f_imageFactory:createImage_3( l_caller, l_width, l_height )

    
METHOD createImageFromInputStream_2(l_key, l_inputStream) CLASS ImageCacheBase
        RETURN Self:f_imageFactory:createImageFromInputStream_2( l_key, l_inputStream )

    
METHOD toString_0() CLASS ImageCacheBase
   LOCAL l_stringBuffer, l_index, jvforN76855, l_width, l_height, l_total, l_totalAvailable
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_index := JR_I32( Self:f_nextIndex - 1 )
        jvforN76855 := .T.
        DO WHILE IIF( jvforN76855, ( jvforN76855 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_width := Self:f_widths[ l_index + 1 ]
            l_height := Self:f_heights[ l_index + 1 ]
            l_total := Self:f_listOfList[ l_index + 1 ]:size_0()
            l_totalAvailable := Self:f_availableListOfList[ l_index + 1 ]:size_0()
            l_stringBuffer:append_1( e" w: " )
            l_stringBuffer:appendint_1( l_width )
            l_stringBuffer:append_1( e" h: " )
            l_stringBuffer:appendint_1( l_height )
            l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
            l_stringBuffer:append_1( CommonLabels_jcls():getInstance_0():f_TOTAL_LABEL )
            l_stringBuffer:appendint_1( l_total )
            l_stringBuffer:append_1( e" available: " )
            l_stringBuffer:appendint_1( l_totalAvailable )
        ENDDO
        RETURN l_stringBuffer:toString_0()

    
METHOD getHashtableP_0() CLASS ImageCacheBase
        RETURN Self:f_hashtable

    
METHOD init_1(l_image) CLASS ImageCacheBase
    RETURN NIL

    
METHOD initProgress_0() CLASS ImageCacheBase
    RETURN NIL



