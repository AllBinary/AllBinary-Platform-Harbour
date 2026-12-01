// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageCompleteUtil INHERIT JObject
   VAR f_timeDelayHelper
   VAR f_allTimeDelayHelper
   METHOD initFields_ImageCompleteUtil()
   METHOD jinit_ImageCompleteUtil_0()
   METHOD waitForImage_2(l_image, l_name)
   METHOD isReady_3(l_image, l_name, l_timeDelayHelper)
   METHOD waitForATime_3(l_image, l_name, l_timeDelayHelper)
   METHOD waitForAll_0()
ENDCLASS

CREATE CLASS ImageCompleteUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageCompleteUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageCompleteUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageCompleteUtil_jstatics
    ::f_instance := ImageCompleteUtil():jinit_ImageCompleteUtil_0()
   RETURN Self

METHOD initFields_ImageCompleteUtil() CLASS ImageCompleteUtil
   ImageCompleteUtil_jcls()
    ::f_timeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 18000 )
    ::f_allTimeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 120000 )
   RETURN Self

METHOD jinit_ImageCompleteUtil_0() CLASS ImageCompleteUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageCompleteUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageCompleteUtil_jstatics
        RETURN ImageCompleteUtil_jcls():f_instance

    
METHOD waitForImage_2(l_image, l_name) CLASS ImageCompleteUtil
        Self:f_timeDelayHelper:setStartTime_0()
        ::waitForATime_3( l_image, l_name, Self:f_timeDelayHelper )
    RETURN NIL

    
METHOD isReady_3(l_image, l_name, l_timeDelayHelper) CLASS ImageCompleteUtil
   LOCAL l_playnImage
        l_playnImage := l_image
        IF ( ( ! l_playnImage:getImage_0():isReady_0() ) .AND. ( JR_Eq( ( l_playnImage:getImage_0():width_0() + l_playnImage:getImage_0():height_0() ), 0 ) ) )
            IF l_timeDelayHelper:isTime_0()
                Break( JR_Throwable( Exception():jinit_Exception_1( ( e"isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " + l_name ) ) ) )
            ENDIF
            RETURN .F.
        ENDIF
        RETURN .T.

    
METHOD waitForATime_3(l_image, l_name, l_timeDelayHelper) CLASS ImageCompleteUtil
   LOCAL l_playnImage
        l_playnImage := l_image
        DO WHILE ( ( ! l_playnImage:getImage_0():isReady_0() ) .AND. ( JR_Eq( ( l_playnImage:getImage_0():width_0() + l_playnImage:getImage_0():height_0() ), 0 ) ) )
            IF l_timeDelayHelper:isTime_0()
                Break( JR_Throwable( Exception():jinit_Exception_1( ( e"waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " + l_name ) ) ) )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD waitForAll_0() CLASS ImageCompleteUtil
   LOCAL l_hashtable, l_objectArray, l_size, l_index, jvforN72899
        Self:f_allTimeDelayHelper:setStartTime_0()
        l_hashtable := GameFeatureImageCacheFactory_jcls():getInstance_0():getHashtable_0()
        l_objectArray := HashtableUtil_jcls():getInstance_0():getKeysAsArray_1( l_hashtable )
        l_size := Len( l_objectArray )
        PreLogUtil_jcls():put_3( ( e"Total: " + JR_Str( l_size ) ), Self, e"waitForAll" )
        l_index := 0
        jvforN72899 := .T.
        DO WHILE IIF( jvforN72899, ( jvforN72899 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            ::waitForATime_3( l_hashtable:get_1( l_objectArray[ l_index + 1 ] ), l_objectArray[ l_index + 1 ], Self:f_allTimeDelayHelper )
        ENDDO
    RETURN NIL



