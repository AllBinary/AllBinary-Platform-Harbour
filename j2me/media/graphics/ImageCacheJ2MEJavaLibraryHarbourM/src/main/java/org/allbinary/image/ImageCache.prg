// Generated Code Do Not Modify
// package org.allbinary.image
#include "hbclass.ch"

CREATE CLASS ImageCache INHERIT ImageCacheBase
   VAR f_commonStrings
   VAR f_tsUtil
   METHOD initFields_ImageCache()
   METHOD jinit_ImageCache_0()
   METHOD addListener_1(l_renderer)
   METHOD getIndex_1(l_key)
   METHOD get_3(l_caller, l_width, l_height)
   METHOD getWithKey_1(l_key)
   METHOD loadImageForAnimation_0()
   METHOD progressEnded_0()
   METHOD runTask_0()
   METHOD isLazy_0()
ENDCLASS

CREATE CLASS ImageCache_jstatics
   VAR f_NULL_IMAGE_CACHE
   METHOD jclinit()
ENDCLASS

FUNCTION ImageCache_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageCache_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageCache_jstatics
    ::f_NULL_IMAGE_CACHE := ImageCache():jinit_ImageCache_0()
   RETURN Self

METHOD initFields_ImageCache() CLASS ImageCache
   ImageCache_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_ImageCache_0() CLASS ImageCache
   ::ImageCacheBase:jinit_ImageCacheBase_0()
   ::initFields_ImageCache()
   RETURN Self

    
METHOD addListener_1(l_renderer) CLASS ImageCache
    RETURN NIL

    
METHOD getIndex_1(l_key) CLASS ImageCache
   LOCAL l_gdResources, l_resourceStringArray, l_size, l_index, jvforN75337
        l_gdResources := GDResources_jcls():getInstance_0()
        l_resourceStringArray := l_gdResources:f_resourceStringArray
        l_size := Len( l_resourceStringArray )
        l_index := 0
        jvforN75337 := .T.
        DO WHILE IIF( jvforN75337, ( jvforN75337 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            IF ( JR_Eq( l_resourceStringArray[ l_index + 1 ], l_key ) )
                RETURN l_index
            ENDIF
        ENDDO
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"unable to find key: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_key ) ):toString_0(), Self, Self:f_commonStrings:f_RUN )
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD get_3(l_caller, l_width, l_height) CLASS ImageCache
   LOCAL l_foundIndex, l_image, l_widths
        l_foundIndex := ::getIndexWH_2( l_width, l_height )
        l_image := ::getFromAvailable_3( l_foundIndex, l_width, l_height )
        IF ( JR_Eq( l_image, NullImage_jcls():f_NULL_IMAGE ) )
            Self:f_volume := ( Self:f_volume + JR_I32( l_width * l_height ) )
            IF ( Self:f_volume > 32000 )
                Self:f_tsUtil:gc_0()
                Self:f_volume := 0
            ENDIF
            l_image := ::createImage_3( l_caller, l_width, l_height )
            l_widths := Self:f_widths
            IF ( Self:f_nextIndex > JR_I32( Len( l_widths ) - 1 ) )
                IF ( l_foundIndex == JR_I32( - ( 1 ) ) )
                    l_foundIndex := Self:f_nextIndex
                    l_widths[ Self:f_nextIndex + 1 ] := l_width
                    Self:f_heights[ Self:f_nextIndex + 1 ] := l_height
                    Self:f_nextIndex++
                ENDIF
                Self:f_listOfList[ l_foundIndex + 1 ]:add_1( l_image )
            ENDIF
        ENDIF
        RETURN l_image

    
METHOD getWithKey_1(l_key) CLASS ImageCache
   LOCAL l_image, l_resourceUtil, l_resourceInputStream, jvcN76786, l_e
        l_image := ::getImage_1( l_key )
        IF ( JR_Eq( l_image, NullImage_jcls():f_NULL_IMAGE ) )
            l_resourceUtil := ResourceUtil_jcls():getInstance_0()
            l_resourceInputStream := l_resourceUtil:getResourceAsStream_1( l_key )
            IF ( l_resourceInputStream == NIL )
                Break( JR_Throwable( RuntimeException():jinit_RuntimeException_1( StringMaker():jinit_StringMaker_0():append_1( e"Image resource is not available for key: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_key ) ):toString_0() ) ) )
            ENDIF
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_image := ::createImageFromInputStream_2( l_key, l_resourceInputStream )
            RECOVER USING jvcN76786
                IF ValType( jvcN76786 ) != "C"
                    jvcN76786 := JR_Caught( jvcN76786 )
                    IF JR_InstanceOf( jvcN76786, "Exception" )
                    l_e := jvcN76786
                Self:f_logUtil:put_4( e"Exception: Trying Again After GC", Self, Self:f_commonStrings:f_GET, l_e )
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"InputStream: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_resourceInputStream ) ):toString_0(), Self, Self:f_commonStrings:f_GET )
                Self:f_tsUtil:gc_0()
                Self:f_tsUtil:gc_0()
                Self:f_logUtil:putF_3( JMemory_jcls():getInfo_0(), Self, Self:f_commonStrings:f_GET )
                JThread_jcls():sleep_1( 100 )
                l_image := ::createImageFromInputStream_2( l_key, l_resourceInputStream )
                    ELSE
                        Break( jvcN76786 )
                    ENDIF
                ENDIF
            END SEQUENCE
            IF J2MEUtil_jcls():isHTML_0()
            ELSE
                l_resourceInputStream:close_0()
            ENDIF
            Self:f_hashtable:put_2( l_key, l_image )
        ENDIF
        RETURN l_image

    
METHOD loadImageForAnimation_0() CLASS ImageCache
    RETURN NIL

    
METHOD progressEnded_0() CLASS ImageCache
    RETURN NIL

    
METHOD runTask_0() CLASS ImageCache
    RETURN NIL

    
METHOD isLazy_0() CLASS ImageCache
        RETURN .F.



