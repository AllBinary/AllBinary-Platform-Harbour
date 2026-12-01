// Generated Code Do Not Modify
// package org.allbinary.media
#include "hbclass.ch"

CREATE CLASS DisplaysUtil INHERIT JObject
   METHOD initFields_DisplaysUtil()
   METHOD jinit_DisplaysUtil_0()
   METHOD getPrimaryScreenSize_0()
   METHOD getScreenSizesAsRectangleArray_0()
ENDCLASS

CREATE CLASS DisplaysUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DisplaysUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DisplaysUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DisplaysUtil_jstatics
    ::f_instance := DisplaysUtil():jinit_DisplaysUtil_0()
   RETURN Self

METHOD initFields_DisplaysUtil() CLASS DisplaysUtil
   DisplaysUtil_jcls()
   RETURN Self

METHOD jinit_DisplaysUtil_0() CLASS DisplaysUtil
   ::JObject:jinit_JObject_0()
   ::initFields_DisplaysUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS DisplaysUtil_jstatics
        RETURN DisplaysUtil_jcls():f_instance

    
METHOD getPrimaryScreenSize_0() CLASS DisplaysUtil
   LOCAL l_dimension
        l_dimension := Toolkit_jcls():getDefaultToolkit_0():getScreenSize_0()
        RETURN Rectangle():jinit_Rectangle_3( PointFactory_jcls():getInstance_0():f_ZERO_ZERO, l_dimension:f_width, l_dimension:f_height )

    
METHOD getScreenSizesAsRectangleArray_0() CLASS DisplaysUtil
   LOCAL l_graphicsEnvironment, l_graphicsDeviceArray, l_graphicsDevice, l_displayMode, l_rectangle, l_size, l_rectangleArray, l_index, jvforN67122
        l_graphicsEnvironment := GraphicsEnvironment_jcls():getLocalGraphicsEnvironment_0()
        l_graphicsDeviceArray := l_graphicsEnvironment:getScreenDevices_0()
        l_graphicsDevice := NIL
        l_displayMode := NIL
        l_rectangle := NIL
        l_size := Len( l_graphicsDeviceArray )
        l_rectangleArray := JR_NewArray( l_size, NIL )
        l_index := 0
        jvforN67122 := .T.
        DO WHILE IIF( jvforN67122, ( jvforN67122 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_graphicsDevice := l_graphicsDeviceArray[ l_index + 1 ]
            l_displayMode := l_graphicsDevice:getDisplayMode_0()
            l_rectangle := Rectangle():jinit_Rectangle_3( PointFactory_jcls():getInstance_0():f_ZERO_ZERO, l_displayMode:getWidth_0(), l_displayMode:getHeight_0() )
            l_rectangleArray[ l_index + 1 ] := l_rectangle
        ENDDO
        RETURN l_rectangleArray



