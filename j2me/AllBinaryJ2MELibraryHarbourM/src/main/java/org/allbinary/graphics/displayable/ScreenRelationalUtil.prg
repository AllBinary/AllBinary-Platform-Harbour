// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable
#include "hbclass.ch"

CREATE CLASS ScreenRelationalUtil INHERIT JObject
   METHOD initFields_ScreenRelationalUtil()
   METHOD jinit_ScreenRelationalUtil_0()
   METHOD getScaleImage_1(l_image)
   METHOD getScaleWH_2(l_aWidth, l_aHeight)
   METHOD getScaleWHA_3(l_aWidth, l_aHeight, l_add)
   METHOD getScaledHeight_2(l_aWidth, l_aHeight)
   METHOD getScaledHeightAdd_3(l_aWidth, l_aHeight, l_add)
ENDCLASS

CREATE CLASS ScreenRelationalUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ScreenRelationalUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScreenRelationalUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScreenRelationalUtil_jstatics
    ::f_instance := ScreenRelationalUtil():jinit_ScreenRelationalUtil_0()
   RETURN Self

METHOD initFields_ScreenRelationalUtil() CLASS ScreenRelationalUtil
   ScreenRelationalUtil_jcls()
   RETURN Self

METHOD jinit_ScreenRelationalUtil_0() CLASS ScreenRelationalUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ScreenRelationalUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ScreenRelationalUtil_jstatics
        RETURN ScreenRelationalUtil_jcls():f_instance

    
METHOD getScaleImage_1(l_image) CLASS ScreenRelationalUtil
        RETURN ::getScaleWH_2( l_image:getWidth_0(), l_image:getHeight_0() )

    
METHOD getScaleWH_2(l_aWidth, l_aHeight) CLASS ScreenRelationalUtil
        RETURN ::getScaleWHA_3( l_aWidth, l_aHeight, 20 )

    
METHOD getScaleWHA_3(l_aWidth, l_aHeight, l_add) CLASS ScreenRelationalUtil
   LOCAL l_displayInfoSingleton, l_last, l_width, l_height, l_largestSize, l_scale
        l_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
        l_last := l_displayInfoSingleton:getLast_0()
        l_width := JR_F32( l_last[ l_displayInfoSingleton:f_WIDTH + 1 ] )
        l_height := JR_F32( l_last[ l_displayInfoSingleton:f_HEIGHT + 1 ] )
        l_largestSize := l_width
        IF ( l_largestSize < l_height )
            l_largestSize := l_height
        ENDIF
        l_scale := JR_F32( JR_FDiv( (l_largestSize), JR_F32( l_aWidth ) ) )
        RETURN l_scale

    
METHOD getScaledHeight_2(l_aWidth, l_aHeight) CLASS ScreenRelationalUtil
        RETURN JR_D2I( (JR_F32( ::getScaleWH_2( l_aWidth, l_aHeight ) * JR_F32( l_aHeight ) )) )

    
METHOD getScaledHeightAdd_3(l_aWidth, l_aHeight, l_add) CLASS ScreenRelationalUtil
        RETURN JR_D2I( (JR_F32( ::getScaleWHA_3( l_aWidth, l_aHeight, l_add ) * JR_F32( l_aHeight ) )) )



