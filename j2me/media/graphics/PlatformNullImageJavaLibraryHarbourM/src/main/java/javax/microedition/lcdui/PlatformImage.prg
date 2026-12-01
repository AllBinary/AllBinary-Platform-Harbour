// Generated Code Do Not Modify
// package javax.microedition.lcdui
#include "hbclass.ch"

CREATE CLASS PlatformImage INHERIT JObject
   METHOD initFields_PlatformImage()
   METHOD jinit_PlatformImage_0()
   METHOD getImage_1(l_graphicsSurface2)
   METHOD getSurfaceWidth_2(l_graphicsSurface2, l_width)
   METHOD getSurfaceHeight_2(l_graphicsSurface2, l_height)
   METHOD getWidth_2(l_image, l_width)
   METHOD getHeight_2(l_image, l_height)
   METHOD getGraphics_4(l_graphicsSurface, l_width, l_height, l_image)
   METHOD drawImage_6(l_image, l_x, l_y, l_anchor, l_g2, l_g)
   METHOD drawRegion_10(l_image, l_x_src, l_y_src, l_width, l_height, l_transform, l_x_dst, l_y_dst, l_anchor, l_g)
   METHOD getRGB_8(l_argb, l_offset, l_scanlength, l_x, l_y, l_width, l_height, l_image)
   METHOD setRGB_8(l_argb, l_offset, l_scanlength, l_x, l_y, l_width, l_height, l_image)
   METHOD getData_1(l_image)
ENDCLASS

CREATE CLASS PlatformImage_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PlatformImage_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlatformImage_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlatformImage_jstatics
   RETURN Self

METHOD initFields_PlatformImage() CLASS PlatformImage
   PlatformImage_jcls()
   RETURN Self

METHOD jinit_PlatformImage_0() CLASS PlatformImage
   ::JObject:jinit_JObject_0()
   ::initFields_PlatformImage()
   RETURN Self

    
METHOD getImage_1(l_graphicsSurface2) CLASS PlatformImage
        RETURN NullImage_jcls():f_NULL_IMAGE

    
METHOD getSurfaceWidth_2(l_graphicsSurface2, l_width) CLASS PlatformImage
        RETURN l_width

    
METHOD getSurfaceHeight_2(l_graphicsSurface2, l_height) CLASS PlatformImage
        RETURN l_height

    
METHOD getWidth_2(l_image, l_width) CLASS PlatformImage
        RETURN l_width

    
METHOD getHeight_2(l_image, l_height) CLASS PlatformImage
        RETURN l_height

    
METHOD getGraphics_4(l_graphicsSurface, l_width, l_height, l_image) CLASS PlatformImage
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD drawImage_6(l_image, l_x, l_y, l_anchor, l_g2, l_g) CLASS PlatformImage
    RETURN NIL

    
METHOD drawRegion_10(l_image, l_x_src, l_y_src, l_width, l_height, l_transform, l_x_dst, l_y_dst, l_anchor, l_g) CLASS PlatformImage
    RETURN NIL

    
METHOD getRGB_8(l_argb, l_offset, l_scanlength, l_x, l_y, l_width, l_height, l_image) CLASS PlatformImage
    RETURN NIL

    
METHOD setRGB_8(l_argb, l_offset, l_scanlength, l_x, l_y, l_width, l_height, l_image) CLASS PlatformImage
    RETURN NIL

    
METHOD getData_1(l_image) CLASS PlatformImage
        RETURN NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY



