// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageWaitCompleteUtil INHERIT ImageCompleteUtil
   VAR f_logUtil
   VAR f_timeDelayHelper
   VAR f_allTimeDelayHelper
   METHOD initFields_ImageWaitCompleteUtil()
   METHOD jinit_ImageWaitCompleteUtil_0()
   METHOD waitForImage_2(l_image, l_name)
   METHOD handleTimeout_1(l_name)
   METHOD waitForATime_3(l_image, l_name, l_timeDelayHelper)
   METHOD waitForAll_0()
ENDCLASS

CREATE CLASS ImageWaitCompleteUtil_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageWaitCompleteUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageWaitCompleteUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageWaitCompleteUtil_jstatics
   RETURN Self

METHOD initFields_ImageWaitCompleteUtil() CLASS ImageWaitCompleteUtil
   ImageWaitCompleteUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_timeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 18000 )
    ::f_allTimeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 120000 )
   RETURN Self

    
METHOD jinit_ImageWaitCompleteUtil_0() CLASS ImageWaitCompleteUtil
   ::ImageCompleteUtil:jinit_ImageCompleteUtil_0()
   ::initFields_ImageWaitCompleteUtil()
   RETURN Self

    
METHOD waitForImage_2(l_image, l_name) CLASS ImageWaitCompleteUtil
        Self:f_timeDelayHelper:setStartTimeTNT_0()
        ::waitForATime_3( l_image, l_name, Self:f_timeDelayHelper )
    RETURN NIL

    
METHOD handleTimeout_1(l_name) CLASS ImageWaitCompleteUtil
        IF Self:f_timeDelayHelper:isTimeTNT_0()
            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " + l_name ) ) ) )
        ENDIF
    RETURN NIL

    
METHOD waitForATime_3(l_image, l_name, l_timeDelayHelper) CLASS ImageWaitCompleteUtil
   LOCAL l_playnImage, l_playnCoreImage
        l_playnImage := l_image
        l_playnCoreImage := l_playnImage:getImage_0()
        DO WHILE ( ( ! l_playnCoreImage:isReady_0() ) .OR. ( ( l_playnCoreImage:width_0() + l_playnCoreImage:height_0() ) <= 0 ) )
            IF l_timeDelayHelper:isTimeTNT_0()
                Break( JR_Throwable( Exception():jinit_Exception_1( ( e"waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " + l_name ) ) ) )
            ENDIF
        ENDDO
        IF ( ! l_image:isReady_0() )
            l_image:init_1( l_image:getImage_0() )
        ENDIF
    RETURN NIL

    
METHOD waitForAll_0() CLASS ImageWaitCompleteUtil
   LOCAL l_hashtable, l_objectArray, l_size, l_index, jvforN73926
        Self:f_allTimeDelayHelper:setStartTimeTNT_0()
        l_hashtable := GameFeatureImageCacheFactory_jcls():getInstance_0():getHashtableP_0()
        l_objectArray := HashtableUtil_jcls():getInstance_0():getKeysAsArray_1( l_hashtable )
        l_size := Len( l_objectArray )
        PreLogUtil_jcls():put_3( ( e"Image Total: " + JR_Str( l_size ) ), Self, e"waitForAll" )
        l_index := 0
        jvforN73926 := .T.
        DO WHILE IIF( jvforN73926, ( jvforN73926 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            ::waitForATime_3( l_hashtable:get_1( l_objectArray[ l_index + 1 ] ), l_objectArray[ l_index + 1 ], Self:f_allTimeDelayHelper )
        ENDDO
    RETURN NIL



