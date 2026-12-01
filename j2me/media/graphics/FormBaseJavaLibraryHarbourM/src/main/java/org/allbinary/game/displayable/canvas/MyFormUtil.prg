// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS MyFormUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_popupMenuRectangle
   METHOD initFields_MyFormUtil()
   METHOD jinit_MyFormUtil_0()
   METHOD updateMeasurement_1(l_graphics)
   METHOD getPopupMenuRectangle_0()
ENDCLASS

CREATE CLASS MyFormUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MyFormUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFormUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFormUtil_jstatics
    ::f_instance := MyFormUtil():jinit_MyFormUtil_0()
   RETURN Self

METHOD initFields_MyFormUtil() CLASS MyFormUtil
   MyFormUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_popupMenuRectangle := RectangleFactory_jcls():f_SINGLETON
   RETURN Self

METHOD jinit_MyFormUtil_0() CLASS MyFormUtil
   ::JObject:jinit_JObject_0()
   ::initFields_MyFormUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS MyFormUtil_jstatics
        RETURN MyFormUtil_jcls():f_instance

    
METHOD updateMeasurement_1(l_graphics) CLASS MyFormUtil
   LOCAL l_font, l_displayInfo, l_features, l_isOpenGL, l_TOTAL_CHAR_WIDTH, l_width, l_pointFactory
        l_font := l_graphics:getFont_0()
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        l_features := Features_jcls():getInstance_0()
        l_isOpenGL := l_features:isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL )
        l_TOTAL_CHAR_WIDTH := IIF( ( SWTJOGLProcessor_jcls():getInstance_0():isJOGL_0() .AND. l_isOpenGL ), 2, 3 )
        l_width := MyFontProcessor_jcls():defaultStringWidth_2( l_font, l_TOTAL_CHAR_WIDTH )
        l_pointFactory := PointFactory_jcls():getInstance_0()
        IF ( l_displayInfo:getLastHeight_0() < 320 )
            Self:f_popupMenuRectangle := Rectangle():jinit_Rectangle_3( l_pointFactory:createXY_2( 0, 25 ), l_width, JR_I32( (JR_I32( l_font:getHeight_0() * 4 )) + 2 ) )
        ELSE
            Self:f_popupMenuRectangle := Rectangle():jinit_Rectangle_3( l_pointFactory:createXY_2( 0, JR_I32( l_displayInfo:getLastHalfHeight_0() - 70 ) ), l_width, (JR_I32( l_font:getHeight_0() * 5 )) )
        ENDIF
    RETURN NIL

    
METHOD getPopupMenuRectangle_0() CLASS MyFormUtil
        RETURN Self:f_popupMenuRectangle



