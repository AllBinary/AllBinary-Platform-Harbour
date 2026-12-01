// Generated Code Do Not Modify
// package org.allbinary.image.gui
#include "hbclass.ch"

CREATE CLASS ImageJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_canvasStrings
   VAR f_isDrawn INIT .F.
   VAR f_bufferedImage
   METHOD initFields_ImageJPanel()
   METHOD jinit_ImageJPanel_1(l_bufferedImage)
   METHOD paint_1(l_graphics)
   METHOD initComponents_0()
ENDCLASS

CREATE CLASS ImageJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageJPanel_jstatics
   RETURN Self

METHOD initFields_ImageJPanel() CLASS ImageJPanel
   ImageJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_canvasStrings := CanvasStrings_jcls():getInstance_0()
    ::f_isDrawn := .F.
   RETURN Self

    
METHOD jinit_ImageJPanel_1(l_bufferedImage) CLASS ImageJPanel
   ::JPanel:jinit_JPanel_0()
   ::initFields_ImageJPanel()
        ::initComponents_0()
        Self:f_bufferedImage := l_bufferedImage
        ::setSize_2( Self:f_bufferedImage:getWidth_1( NIL ), Self:f_bufferedImage:getHeight_1( NIL ) )
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS ImageJPanel
        IF ( ! Self:f_isDrawn )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_canvasStrings:f_PAINT )
            l_graphics:drawImage_6( ::f_bufferedImage, 0, 0, Self:f_bufferedImage:getWidth_1( NIL ), Self:f_bufferedImage:getHeight_1( NIL ), NIL )
            Self:f_isDrawn := .T.
        ENDIF
    RETURN NIL

    
METHOD initComponents_0() CLASS ImageJPanel
   LOCAL l_layout
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 400, Short_jcls():f_MAX_VALUE ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 300, Short_jcls():f_MAX_VALUE ) )
    RETURN NIL



