// Generated Code Do Not Modify
// package org.allbinary.image
#include "hbclass.ch"

CREATE CLASS ImageCache INHERIT ImageCacheBase
   VAR f_tsUtil
   VAR f_concurrentImageLoadingProcessor
   VAR f_commonStrings
   VAR f_commonSeps
   VAR f_resourceUtil
   VAR f_gameGlobalsFactory
   VAR f_gdResources
   VAR f_loadNowList
   VAR f_loadSoonList
   VAR f_loadList
   VAR f_loadAfterList
   VAR f_lock
   VAR f_firstTime INIT .F.
   VAR f_totalLoaded INIT 0
   VAR f_progressEnded INIT .F.
   VAR f_hasAnyLazyAnimationFactories INIT .F.
   VAR f_processor
   VAR f_endProcessor
   VAR f_LOAD_IMAGE_FOR_ANIMATION
   METHOD initFields_ImageCache()
   METHOD jinit_ImageCache_0()
   METHOD firstProcess_0()
   METHOD addListener_1(l_renderer)
   METHOD waitForLoadNow_0()
   METHOD loadImageForAnimation_0()
   METHOD loadImages_0()
   METHOD loadImageForAnimations_0()
   METHOD loadRemainingAnimations_0()
   METHOD loadImageForLazyAnimation_1(l_lazyImageRotationAnimation)
   METHOD loadNextImage_0()
   METHOD loadImage_1(l_image)
   METHOD init_2(l_image, l_image2)
   METHOD creatImage_1(l_key)
   METHOD get_3(l_caller, l_width, l_height)
   METHOD getWithKey_1(l_key)
   METHOD getIndex_1(l_key)
   METHOD createImageFromInputStream_2(l_key, l_inputStream)
   METHOD createImageLater_3(l_key, l_width, l_height)
   METHOD getAssociated_1(l_lazyImageRotationAnimation)
   METHOD add_1(l_lazyImageRotationAnimation)
   METHOD insertFirst_1(l_lazyImageRotationAnimation)
   METHOD progressEnded_0()
   METHOD runTask_0()
   METHOD initProgress_0()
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
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
    ::f_concurrentImageLoadingProcessor := ConcurrentImageLoadingProcessor():jinit_ConcurrentImageLoadingProcessor_1( Self )
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_resourceUtil := ResourceUtil_jcls():getInstance_0()
    ::f_gameGlobalsFactory := GameGlobalsFactory_jcls():getInstance_0()
    ::f_gdResources := GDResources_jcls():getInstance_0()
    ::f_loadNowList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_loadSoonList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_loadList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_loadAfterList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_lock := SynchObject():jinit_SynchObject_0()
    ::f_firstTime := .T.
    ::f_totalLoaded := 0
    ::f_progressEnded := .F.
    ::f_hasAnyLazyAnimationFactories := .F.
    ::f_processor := ImageCache_FirstProcessor():jinit_ImageCache_FirstProcessor_0()
    ::f_endProcessor := Processor_jcls():getInstance_0()
    ::f_LOAD_IMAGE_FOR_ANIMATION := e"Load Image Animation"
   RETURN Self

    
METHOD jinit_ImageCache_0() CLASS ImageCache
   ::ImageCacheBase:jinit_ImageCacheBase_0()
   ::initFields_ImageCache()
   RETURN Self

    
METHOD firstProcess_0() CLASS ImageCache
   LOCAL l_logUtil, l_isHTML, jvcN93996, l_e
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_isHTML := J2MEUtil_jcls():isHTML_0()
        IF l_isHTML
            Self:f_processor := Processor_jcls():getInstance_0()
            Self:f_endProcessor := ImageCache_HTMLEndProcessor():jinit_ImageCache_HTMLEndProcessor_0()
        ELSE
            Self:f_processor := ImageCache_NotHTMLProcessor():jinit_ImageCache_NotHTMLProcessor_0()
            Self:f_endProcessor := ImageCache_NotHTMLEndProcessor():jinit_ImageCache_NotHTMLEndProcessor_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                ::runTask_0()
            RECOVER USING jvcN93996
                IF ValType( jvcN93996 ) != "C"
                    jvcN93996 := JR_Caught( jvcN93996 )
                    IF JR_InstanceOf( jvcN93996, "Exception" )
                    l_e := jvcN93996
                l_logUtil:putF_3( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_END_METHOD_NAME )
                    ELSE
                        Break( jvcN93996 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDIF
    RETURN NIL

    
METHOD addListener_1(l_renderer) CLASS ImageCache
    RETURN NIL

    
METHOD waitForLoadNow_0() CLASS ImageCache
   LOCAL l_abToGBUtil, l_abCanvas
        IF Self:f_firstTime
            l_abToGBUtil := ABToGBUtil_jcls():getInstance_0()
            l_abCanvas := l_abToGBUtil:f_abCanvas
            DO WHILE ( ( Self:f_loadNowList:isEmpty_0() .AND. (( ( ! l_abCanvas:isInitialized_0() ) .OR. (( l_abCanvas:isInitialized_0() .AND. Self:f_hasAnyLazyAnimationFactories )) )) ) .AND. ( ! Self:f_progressEnded ) )
                JThread_jcls():sleep_1( 120 )
            ENDDO
            Self:f_firstTime := .F.
        ENDIF
    RETURN NIL

    
METHOD loadImageForAnimation_0() CLASS ImageCache
   LOCAL l_lazyImageRotationAnimation, l_list, l_size, l_progressCanvas, l_isHTML
        l_lazyImageRotationAnimation := NIL
        // synchronized
            IF Self:f_loadNowList:isEmpty_0()
                Self:f_endProcessor:process_0()
                IF Self:f_loadSoonList:isEmpty_0()
                    IF Self:f_loadAfterList:isEmpty_0()
                        IF Self:f_firstTime
                        ELSEIF Self:f_gameGlobalsFactory:f_newCanvas
                        ELSE
                            ::loadNextImage_0()
                        ENDIF
                        RETURN NIL
                    ELSE
                        l_lazyImageRotationAnimation := Self:f_loadAfterList:get_1( 0 )
                        IF ::loadImageForLazyAnimation_1( l_lazyImageRotationAnimation )
                            Self:f_loadAfterList:remove_1( l_lazyImageRotationAnimation )
                        ENDIF
                    ENDIF
                ELSE
                    l_lazyImageRotationAnimation := Self:f_loadSoonList:get_1( 0 )
                    IF ::loadImageForLazyAnimation_1( l_lazyImageRotationAnimation )
                        Self:f_loadSoonList:remove_1( l_lazyImageRotationAnimation )
                    ENDIF
                ENDIF
                RETURN NIL
            ENDIF
            l_lazyImageRotationAnimation := Self:f_loadNowList:get_1( 0 )
        IF ::loadImageForLazyAnimation_1( l_lazyImageRotationAnimation )
            // synchronized
                Self:f_loadNowList:remove_1( l_lazyImageRotationAnimation )
            IF ( l_lazyImageRotationAnimation:f_layoutIndex != 0 )
                l_list := ::getAssociated_1( l_lazyImageRotationAnimation )
                // synchronized
                    l_size := l_list:size_0()
                    IF ( l_size > 0 )
                        Self:f_loadSoonList:addAllList_1( l_list )
                    ENDIF
            ENDIF
            l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
            l_isHTML := J2MEUtil_jcls():isHTML_0()
            IF ( Self:f_loadNowList:isEmpty_0() .AND. (( ( ! l_isHTML ) .OR. Self:f_firstTime )) )
                l_progressCanvas:endFromInitialLazyLoadingComplete_0()
            ELSE
                IF ( JR_IRem( Self:f_totalLoaded, 10 ) == 0 )
                    l_progressCanvas:addNormalPortion_2( 1, Self:f_LOAD_IMAGE_FOR_ANIMATION )
                ENDIF
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD loadImages_0() CLASS ImageCache
        DO WHILE ( ( ! Self:f_loadList:isEmpty_0() ) .OR. ( ! Self:f_loadNowList:isEmpty_0() ) )
            ::loadImageForAnimations_0()
            ::loadNextImage_0()
        ENDDO
    RETURN NIL

    
METHOD loadImageForAnimations_0() CLASS ImageCache
        DO WHILE ( ! Self:f_loadNowList:isEmpty_0() )
            ::loadImageForAnimation_0()
        ENDDO
    RETURN NIL

    
METHOD loadRemainingAnimations_0() CLASS ImageCache
   LOCAL l_lazyImageRotationAnimation
        DO WHILE ( ( ! Self:f_loadAfterList:isEmpty_0() ) .OR. ( ! Self:f_loadNowList:isEmpty_0() ) )
            DO WHILE ( ! Self:f_loadNowList:isEmpty_0() )
                ::loadImageForAnimation_0()
            ENDDO
            l_lazyImageRotationAnimation := NIL
            // synchronized
                IF ( ! Self:f_loadAfterList:isEmpty_0() )
                    l_lazyImageRotationAnimation := Self:f_loadAfterList:removeAt_1( 0 )
                ENDIF
            IF ( l_lazyImageRotationAnimation != NIL )
                ::loadImageForLazyAnimation_1( l_lazyImageRotationAnimation )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD loadImageForLazyAnimation_1(l_lazyImageRotationAnimation) CLASS ImageCache
   LOCAL l_image
        l_image := l_lazyImageRotationAnimation:f_animationInterfaceFactoryInterface:getImage_0()
        IF ::loadImage_1( l_image )
            l_lazyImageRotationAnimation:setRealAnimation_0()
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD loadNextImage_0() CLASS ImageCache
   LOCAL l_image
        l_image := NIL
        // synchronized
            IF ( Self:f_loadList:size_0() == 0 )
                RETURN NIL
            ENDIF
            l_image := Self:f_loadList:removeAt_1( 0 )
        ::loadImage_1( l_image )
    RETURN NIL

    
METHOD loadImage_1(l_image) CLASS ImageCache
   LOCAL l_key, l_image2
        IF l_image:isReady_0()
            RETURN .T.
        ELSE
            IF ( l_image:getImage_0() != NIL )
                IF l_image:setReady_0()
                    IF l_image:isReady_0()
                        Self:f_totalLoaded++
                        RETURN .T.
                    ENDIF
                ENDIF
            ELSE
                l_key := l_image:getName_0()
                l_image2 := ::creatImage_1( l_key )
                IF l_image2:isReady_0()
                    ::init_2( l_image, l_image2 )
                    RETURN .T.
                ELSE
                    l_image:setImage_1( l_image2:getImage_0() )
                ENDIF
            ENDIF
        ENDIF
        RETURN .F.

    
METHOD init_2(l_image, l_image2) CLASS ImageCache
        l_image:init_1( l_image2:getImage_0() )
    RETURN NIL

    
METHOD creatImage_1(l_key) CLASS ImageCache
   LOCAL l_inputStream, l_image
        l_inputStream := Self:f_resourceUtil:getResourceAsStream_1( l_key )
        l_image := ImageFactory_jcls():getInstance_0():createImageFromInputStream_1( l_inputStream )
        l_image:setName_1( l_key )
        RETURN l_image

    
METHOD get_3(l_caller, l_width, l_height) CLASS ImageCache
   LOCAL l_foundIndex, l_image
        l_foundIndex := ::getIndexWH_2( l_width, l_height )
        l_image := ::getFromAvailable_3( l_foundIndex, l_width, l_height )
        IF ( JR_Eq( l_image, NullImage_jcls():f_NULL_IMAGE ) )
            Self:f_volume := ( Self:f_volume + JR_I32( l_width * l_height ) )
            IF ( Self:f_volume > 32000 )
                Self:f_tsUtil:gc_0()
                Self:f_volume := 0
            ENDIF
            l_image := ::createImage_3( l_caller, l_width, l_height )
            IF ( Self:f_nextIndex > JR_I32( Len( Self:f_widths ) - 1 ) )
                IF ( l_foundIndex == JR_I32( - ( 1 ) ) )
                    l_foundIndex := Self:f_nextIndex
                    Self:f_widths[ Self:f_nextIndex + 1 ] := l_width
                    Self:f_heights[ Self:f_nextIndex + 1 ] := l_height
                    Self:f_nextIndex++
                ENDIF
                Self:f_listOfList[ l_foundIndex + 1 ]:add_1( l_image )
            ENDIF
        ENDIF
        RETURN l_image

    
METHOD getWithKey_1(l_key) CLASS ImageCache
   LOCAL l_image, l_inputStream, jvcN98592, l_e
        l_image := ::getImage_1( l_key )
        IF ( JR_Eq( l_image, NullImage_jcls():f_NULL_IMAGE ) )
            l_inputStream := NIL
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_image := ::createImageFromInputStream_2( l_key, l_inputStream )
            RECOVER USING jvcN98592
                IF ValType( jvcN98592 ) != "C"
                    jvcN98592 := JR_Caught( jvcN98592 )
                    IF JR_InstanceOf( jvcN98592, "Exception" )
                    l_e := jvcN98592
                Self:f_logUtil:put_4( e"Exception: Trying Again After GC", Self, Self:f_commonStrings:f_GET, l_e )
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"InputStream: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_inputStream ) ):toString_0(), Self, Self:f_commonStrings:f_GET )
                Self:f_tsUtil:gc_0()
                Self:f_tsUtil:gc_0()
                Self:f_logUtil:putF_3( JMemory_jcls():getInfo_0(), Self, Self:f_commonStrings:f_GET )
                JThread_jcls():sleep_1( 100 )
                l_image := ::createImageFromInputStream_2( l_key, l_inputStream )
                    ELSE
                        Break( jvcN98592 )
                    ENDIF
                ENDIF
            END SEQUENCE
            Self:f_hashtable:put_2( l_key, l_image )
        ENDIF
        RETURN l_image

    
METHOD getIndex_1(l_key) CLASS ImageCache
   LOCAL l_gdResources, l_resourceStringArray, l_size, l_index, jvforN99358
        l_gdResources := GDResources_jcls():getInstance_0()
        l_resourceStringArray := l_gdResources:f_resourceStringArray
        l_size := Len( l_resourceStringArray )
        l_index := 0
        jvforN99358 := .T.
        DO WHILE IIF( jvforN99358, ( jvforN99358 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            IF ( JR_Eq( l_resourceStringArray[ l_index + 1 ], l_key ) )
                RETURN l_index
            ENDIF
        ENDDO
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"unable to find key: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_key ) ):toString_0(), Self, Self:f_commonStrings:f_RUN )
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD createImageFromInputStream_2(l_key, l_inputStream) CLASS ImageCache
   LOCAL l_gdLazyResources, l_resourceStringArray, l_size, l_index, jvforN99831, l_width, l_height, l_image
        l_gdLazyResources := GDLazyResources_jcls():getInstance_0()
        l_resourceStringArray := l_gdLazyResources:f_requiredResourcesBeforeLoadingArray
        l_size := Len( l_resourceStringArray )
        l_index := 0
        jvforN99831 := .T.
        DO WHILE IIF( jvforN99831, ( jvforN99831 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            IF ( JR_Eq( l_key, l_resourceStringArray[ l_index + 1 ] ) )
                RETURN ::creatImage_1( l_key )
            ENDIF
        ENDDO
        ::runTask_0()
        l_index := ::getIndex_1( l_key )
        l_width := l_gdLazyResources:f_imageResourceWidthArray[ l_index + 1 ]
        l_height := l_gdLazyResources:f_imageResourceHeightArray[ l_index + 1 ]
        l_image := ::createImageLater_3( l_key, l_width, l_height )
        // synchronized
            Self:f_loadList:add_1( l_image )
        RETURN l_image

    
METHOD createImageLater_3(l_key, l_width, l_height) CLASS ImageCache
        RETURN Image_jcls():createImageLater_3( l_key, l_width, l_height )

    
METHOD getAssociated_1(l_lazyImageRotationAnimation) CLASS ImageCache
   LOCAL l_list, l_lazyImageRotationAnimation2, l_size, l_index, jvforN100727, l_size2, jvforN100985
        l_list := BasicArrayListD():jinit_BasicArrayListD_0()
        // synchronized
            l_lazyImageRotationAnimation2 := NIL
            l_size := Self:f_loadAfterList:size_0()
            l_index := 0
            jvforN100727 := .T.
            DO WHILE IIF( jvforN100727, ( jvforN100727 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_lazyImageRotationAnimation2 := Self:f_loadAfterList:get_1( l_index )
                IF ( l_lazyImageRotationAnimation2:f_instanceId == l_lazyImageRotationAnimation:f_instanceId )
                    l_list:add_1( l_lazyImageRotationAnimation2 )
                ENDIF
            ENDDO
            l_size2 := l_list:size_0()
            l_index := 0
            jvforN100985 := .T.
            DO WHILE IIF( jvforN100985, ( jvforN100985 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size2 ) )
                Self:f_loadAfterList:remove_1( l_list:get_1( l_index ) )
            ENDDO
        RETURN l_list

    
METHOD add_1(l_lazyImageRotationAnimation) CLASS ImageCache
        // synchronized
            Self:f_loadAfterList:add_1( l_lazyImageRotationAnimation )
    RETURN NIL

    
METHOD insertFirst_1(l_lazyImageRotationAnimation) CLASS ImageCache
        IF Self:f_loadNowList:contains_1( l_lazyImageRotationAnimation )
        ELSE
            // synchronized
                Self:f_loadNowList:add_1( l_lazyImageRotationAnimation )
                Self:f_loadAfterList:remove_1( l_lazyImageRotationAnimation )
        ENDIF
        ::runTask_0()
    RETURN NIL

    
METHOD progressEnded_0() CLASS ImageCache
        Self:f_progressEnded := .T.
    RETURN NIL

    
METHOD runTask_0() CLASS ImageCache
        Self:f_processor:process_0()
    RETURN NIL

    
METHOD initProgress_0() CLASS ImageCache
        IF Self:f_firstTime
            Self:f_firstTime := .F.
        ENDIF
    RETURN NIL

    
METHOD isLazy_0() CLASS ImageCache
        RETURN .T.


CREATE CLASS ImageCache_NotHTMLProcessor INHERIT Processor
   MESSAGE initFields_ImageCache_NotHTMLProcessor METHOD jm1()
   METHOD jinit_ImageCache_NotHTMLProcessor_0()
   METHOD process_0()
ENDCLASS

CREATE CLASS ImageCache_NotHTMLProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageCache_NotHTMLProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageCache_NotHTMLProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageCache_NotHTMLProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS ImageCache_NotHTMLProcessor
   ImageCache_NotHTMLProcessor_jcls()
   RETURN Self

METHOD jinit_ImageCache_NotHTMLProcessor_0() CLASS ImageCache_NotHTMLProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_ImageCache_NotHTMLProcessor()
   RETURN Self

        
METHOD process_0() CLASS ImageCache_NotHTMLProcessor
            ::f_concurrentImageLoadingProcessor:runTask_0()
        RETURN NIL


CREATE CLASS ImageCache_NotHTMLEndProcessor INHERIT Processor
   MESSAGE initFields_ImageCache_NotHTMLEndProcessor METHOD jm1()
   MESSAGE jinit_ImageCache_NotHTMLEndProcessor_0 METHOD jm2()
   METHOD process_0()
ENDCLASS

CREATE CLASS ImageCache_NotHTMLEndProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageCache_NotHTMLEndProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageCache_NotHTMLEndProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageCache_NotHTMLEndProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS ImageCache_NotHTMLEndProcessor
   ImageCache_NotHTMLEndProcessor_jcls()
   RETURN Self

METHOD jm2() CLASS ImageCache_NotHTMLEndProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_ImageCache_NotHTMLEndProcessor()
   RETURN Self

        
METHOD process_0() CLASS ImageCache_NotHTMLEndProcessor
   LOCAL l_progressCanvas
            l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
            l_progressCanvas:endIfPaintedSinceStart_0()
        RETURN NIL


CREATE CLASS ImageCache_HTMLEndProcessor INHERIT Processor
   MESSAGE initFields_ImageCache_HTMLEndProcessor METHOD jm1()
   METHOD jinit_ImageCache_HTMLEndProcessor_0()
   METHOD process_0()
ENDCLASS

CREATE CLASS ImageCache_HTMLEndProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageCache_HTMLEndProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageCache_HTMLEndProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageCache_HTMLEndProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS ImageCache_HTMLEndProcessor
   ImageCache_HTMLEndProcessor_jcls()
   RETURN Self

METHOD jinit_ImageCache_HTMLEndProcessor_0() CLASS ImageCache_HTMLEndProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_ImageCache_HTMLEndProcessor()
   RETURN Self

        
METHOD process_0() CLASS ImageCache_HTMLEndProcessor
   LOCAL l_size, l_progressCanvas
            l_size := ::f_gdResources:f_currentLayoutRequiredTotal
            IF ( l_size == 0 )
                l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
                l_progressCanvas:endIfPaintedSinceStart_0()
            ELSEIF ( ::f_totalLoaded > JR_IDiv( l_size, 12 ) )
                l_progressCanvas := ProgressCanvasFactory_jcls():getInstance_0()
                l_progressCanvas:endIfPaintedSinceStart_0()
                ::f_endProcessor := ImageCache_NotHTMLEndProcessor():jinit_ImageCache_NotHTMLEndProcessor_0()
            ENDIF
        RETURN NIL


CREATE CLASS ImageCache_FirstProcessor INHERIT Processor
   METHOD initFields_ImageCache_FirstProcessor()
   METHOD jinit_ImageCache_FirstProcessor_0()
   METHOD process_0()
ENDCLASS

CREATE CLASS ImageCache_FirstProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageCache_FirstProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageCache_FirstProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageCache_FirstProcessor_jstatics
   RETURN Self

METHOD initFields_ImageCache_FirstProcessor() CLASS ImageCache_FirstProcessor
   ImageCache_FirstProcessor_jcls()
   RETURN Self

METHOD jinit_ImageCache_FirstProcessor_0() CLASS ImageCache_FirstProcessor
   ::Processor:jinit_Processor_0()
   ::initFields_ImageCache_FirstProcessor()
   RETURN Self

        
METHOD process_0() CLASS ImageCache_FirstProcessor
            ::firstProcess_0()
        RETURN NIL



