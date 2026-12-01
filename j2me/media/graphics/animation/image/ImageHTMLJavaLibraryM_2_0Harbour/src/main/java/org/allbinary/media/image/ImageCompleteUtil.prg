// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageCompleteUtil INHERIT JObject
   VAR f_ISREADY
   VAR f_COMPLETE
   METHOD initFields_ImageCompleteUtil()
   METHOD jinit_ImageCompleteUtil_0()
   METHOD waitForImage_2(l_image, l_name)
   METHOD isReady_3(l_image, l_name, l_timeDelayHelper)
   METHOD handleTimeout_1(l_name)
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
    ::f_ISREADY := e"isReady"
    ::f_COMPLETE := e"Image loading complete for: "
   RETURN Self

METHOD jinit_ImageCompleteUtil_0() CLASS ImageCompleteUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageCompleteUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageCompleteUtil_jstatics
        RETURN ImageCompleteUtil_jcls():f_instance

    
METHOD waitForImage_2(l_image, l_name) CLASS ImageCompleteUtil
    RETURN NIL

    
METHOD isReady_3(l_image, l_name, l_timeDelayHelper) CLASS ImageCompleteUtil
   LOCAL l_playnImage, l_playnCoreImage, l_commonStrings
        l_playnImage := l_image
        l_playnCoreImage := l_playnImage:getImage_0()
        IF ( ( ! l_playnCoreImage:isReady_0() ) .OR. ( ( l_playnCoreImage:width_0() + l_playnCoreImage:height_0() ) <= 0 ) )
            ::handleTimeout_1( l_name )
            RETURN .F.
        ENDIF
        IF ( ! l_image:isReady_0() )
            l_image:init_1( l_image:getImage_0() )
            IF ( ! l_image:isReady_0() )
                PreLogUtil_jcls():put_3( ( e"Waiting for Not Ready Image: " + l_image:getName_0() ), Self, Self:f_ISREADY )
            ENDIF
        ENDIF
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        PreLogUtil_jcls():put_3( ( Self:f_COMPLETE + l_image:getName_0() ), Self, l_commonStrings:f_SUCCESS )
        RETURN .T.

    
METHOD handleTimeout_1(l_name) CLASS ImageCompleteUtil
    RETURN NIL

    
METHOD waitForAll_0() CLASS ImageCompleteUtil
    RETURN NIL



