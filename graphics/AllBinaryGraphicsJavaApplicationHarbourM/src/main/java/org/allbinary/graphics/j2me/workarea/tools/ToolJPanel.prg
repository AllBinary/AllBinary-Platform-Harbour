// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools
#include "hbclass.ch"

CREATE CLASS ToolJPanel INHERIT JPanel
   VAR f_arcJButton
   VAR f_charJButton
   VAR f_colorJList
   VAR f_colorJPanel
   VAR f_dottedArcJButton
   VAR f_dottedFillArcJButton
   VAR f_dottedFillRectJButton
   VAR f_dottedFillRountRectJButton
   VAR f_dottedLineJButton
   VAR f_dottedRectButton
   VAR f_fillArcJButton
   VAR f_fillRectJButton
   VAR f_fillRoundRectJButton
   VAR f_imageJButton
   VAR f_lineJButton
   VAR f_rectJButton
   VAR f_roundRectJButton
   VAR f_stringJButton
   METHOD initFields_ToolJPanel()
   METHOD jinit_ToolJPanel_0()
   METHOD initComponents_0()
   METHOD dottedFillRountRectJButtonMousePressed_1(l_evt)
   METHOD dottedFillArcJButtonMousePressed_1(l_evt)
   METHOD dottedFillRectJButtonMousePressed_1(l_evt)
   METHOD dottedArcJButtonMousePressed_1(l_evt)
   METHOD dottedRectButtonMousePressed_1(l_evt)
   METHOD dottedLineJButtonMousePressed_1(l_evt)
   METHOD fillRoundRectJButtonMousePressed_1(l_evt)
   METHOD fillRectJButtonMousePressed_1(l_evt)
   METHOD fillArcJButtonMousePressed_1(l_evt)
   METHOD imageJButtonMousePressed_1(l_evt)
   METHOD roundRectJButtonMousePressed_1(l_evt)
   METHOD charJButtonMousePressed_1(l_evt)
   METHOD stringJButtonMousePressed_1(l_evt)
   METHOD arcJButtonMousePressed_1(l_evt)
   METHOD rectJButtonMouseClicked_1(l_evt)
   METHOD lineJButtonMouseClicked_1(l_evt)
ENDCLASS

CREATE CLASS ToolJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ToolJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToolJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToolJPanel_jstatics
   RETURN Self

METHOD initFields_ToolJPanel() CLASS ToolJPanel
   ToolJPanel_jcls()
   RETURN Self

    
METHOD jinit_ToolJPanel_0() CLASS ToolJPanel
   ::JPanel:jinit_JPanel_0()
   ::initFields_ToolJPanel()
        ::initComponents_0()
   RETURN Self

    
METHOD initComponents_0() CLASS ToolJPanel
        ::f_lineJButton := JButton():jinit_JButton_0()
        Self:f_rectJButton := JButton():jinit_JButton_0()
        Self:f_arcJButton := JButton():jinit_JButton_0()
        Self:f_stringJButton := JButton():jinit_JButton_0()
        Self:f_charJButton := JButton():jinit_JButton_0()
        Self:f_roundRectJButton := JButton():jinit_JButton_0()
        Self:f_imageJButton := JButton():jinit_JButton_0()
        Self:f_fillArcJButton := JButton():jinit_JButton_0()
        Self:f_fillRectJButton := JButton():jinit_JButton_0()
        Self:f_fillRoundRectJButton := JButton():jinit_JButton_0()
        Self:f_dottedLineJButton := JButton():jinit_JButton_0()
        Self:f_dottedRectButton := JButton():jinit_JButton_0()
        Self:f_dottedArcJButton := JButton():jinit_JButton_0()
        Self:f_dottedFillRectJButton := JButton():jinit_JButton_0()
        Self:f_dottedFillArcJButton := JButton():jinit_JButton_0()
        Self:f_dottedFillRountRectJButton := JButton():jinit_JButton_0()
        Self:f_colorJPanel := JPanel():jinit_JPanel_0()
        Self:f_colorJList := JList():jinit_JList_0()
        ::setLayout_1( GridLayout():jinit_GridLayout_2( 17, 1 ) )
        ::f_lineJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        ::f_lineJButton:setText_1( LinesGraphicItem_jcls():getStaticName_0() )
        ::f_lineJButton:addMouseListener_1( ToolJPanel_ToolJPanel_Anon_initComponents_1():jinit_ToolJPanel_ToolJPanel_Anon_b27562ff73( Self ) )
        ::add_1( Self:f_lineJButton )
        Self:f_rectJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_rectJButton:setText_1( e"Rect" )
        Self:f_rectJButton:addMouseListener_1( ToolJPanel_ToolJPanel_Anon_initComponents_2():jinit_ToolJPanel_ToolJPanel_Anon_b275630334( Self ) )
        ::add_1( Self:f_rectJButton )
        Self:f_arcJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_arcJButton:setText_1( e"Arc" )
        Self:f_arcJButton:addMouseListener_1( ToolJPanel_ToolJPanel_Anon_initComponents_3():jinit_ToolJPanel_ToolJPanel_Anon_b2756306f5( Self ) )
        ::add_1( Self:f_arcJButton )
        Self:f_stringJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_stringJButton:setText_1( e"String" )
        Self:f_stringJButton:addMouseListener_1( ToolJPanel_ToolJPanel_Anon_initComponents_4():jinit_ToolJPanel_ToolJPanel_Anon_b275630ab6( Self ) )
        ::add_1( Self:f_stringJButton )
        Self:f_charJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_charJButton:setText_1( e"Char" )
        Self:f_charJButton:addMouseListener_1( ToolJPanel_ToolJPanel_Anon_initComponents_5():jinit_ToolJPanel_ToolJPanel_Anon_b275630e77( Self ) )
        ::add_1( Self:f_charJButton )
        Self:f_roundRectJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_roundRectJButton:setText_1( e"Round Rect" )
        Self:f_roundRectJButton:addMouseListener_1( ToolJPanel_ToolJPanel_Anon_initComponents_6():jinit_ToolJPanel_ToolJPanel_Anon_b275631238( Self ) )
        ::add_1( Self:f_roundRectJButton )
        Self:f_imageJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_imageJButton:setText_1( e"Image" )
        Self:f_imageJButton:addMouseListener_1( ToolJPanel_ToolJPanel_Anon_initComponents_7():jinit_ToolJPanel_ToolJPanel_Anon_b2756315f9( Self ) )
        ::add_1( Self:f_imageJButton )
        Self:f_fillArcJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_fillArcJButton:setText_1( e"Fill Arc" )
        Self:f_fillArcJButton:addMouseListener_1( ToolJPanel_ToolJPanel_Anon_initComponents_8():jinit_ToolJPanel_ToolJPanel_Anon_b2756319ba( Self ) )
        ::add_1( Self:f_fillArcJButton )
        Self:f_fillRectJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_fillRectJButton:setText_1( e"Fill Rect" )
        Self:f_fillRectJButton:addMouseListener_1( ToolJPanel_ToolJPanel_Anon_initComponents_9():jinit_ToolJPanel_ToolJPanel_Anon_b275631d7b( Self ) )
        ::add_1( Self:f_fillRectJButton )
        Self:f_fillRoundRectJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_fillRoundRectJButton:setText_1( e"Fill Rnd Rect" )
        Self:f_fillRoundRectJButton:addMouseListener_1( ToolJPanel_ToolJPanel_Anon_initComponents_10():jinit_ToolJPanel_ToolJPanel_Anon_9c36fc4441( Self ) )
        ::add_1( Self:f_fillRoundRectJButton )
        Self:f_dottedLineJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_dottedLineJButton:setText_1( e"Dot Line" )
        Self:f_dottedLineJButton:addMouseListener_1( ToolJPanel_ToolJPanel_Anon_initComponents_11():jinit_ToolJPanel_ToolJPanel_Anon_9c36fc4802( Self ) )
        ::add_1( Self:f_dottedLineJButton )
        Self:f_dottedRectButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_dottedRectButton:setText_1( e"Dot Rect" )
        Self:f_dottedRectButton:addMouseListener_1( ToolJPanel_ToolJPanel_Anon_initComponents_12():jinit_ToolJPanel_ToolJPanel_Anon_9c36fc4bc3( Self ) )
        ::add_1( Self:f_dottedRectButton )
        Self:f_dottedArcJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_dottedArcJButton:setText_1( e"Dot Arc" )
        Self:f_dottedArcJButton:addMouseListener_1( ToolJPanel_ToolJPanel_Anon_initComponents_13():jinit_ToolJPanel_ToolJPanel_Anon_9c36fc4f84( Self ) )
        ::add_1( Self:f_dottedArcJButton )
        Self:f_dottedFillRectJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_dottedFillRectJButton:setText_1( e"Dot Fill Rect" )
        Self:f_dottedFillRectJButton:addMouseListener_1( ToolJPanel_ToolJPanel_Anon_initComponents_14():jinit_ToolJPanel_ToolJPanel_Anon_9c36fc5345( Self ) )
        ::add_1( Self:f_dottedFillRectJButton )
        Self:f_dottedFillArcJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_dottedFillArcJButton:setText_1( e"Dot Fill Arc" )
        Self:f_dottedFillArcJButton:addMouseListener_1( ToolJPanel_ToolJPanel_Anon_initComponents_15():jinit_ToolJPanel_ToolJPanel_Anon_9c36fc5706( Self ) )
        ::add_1( Self:f_dottedFillArcJButton )
        Self:f_dottedFillRountRectJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_dottedFillRountRectJButton:setText_1( e"Dot Fill Rnd Rect" )
        Self:f_dottedFillRountRectJButton:addMouseListener_1( ToolJPanel_ToolJPanel_Anon_initComponents_16():jinit_ToolJPanel_ToolJPanel_Anon_9c36fc5ac7( Self ) )
        ::add_1( Self:f_dottedFillRountRectJButton )
        Self:f_colorJPanel:setLayout_1( GridLayout():jinit_GridLayout_2( 1, 1 ) )
        Self:f_colorJPanel:add_1( Self:f_colorJList )
        ::add_1( Self:f_colorJPanel )
    RETURN NIL

    
METHOD dottedFillRountRectJButtonMousePressed_1(l_evt) CLASS ToolJPanel
        ToolFactory_jcls():getInstance_0():setSelectedTool_1( Self:f_dottedFillRountRectJButton:getText_0() )
    RETURN NIL

    
METHOD dottedFillArcJButtonMousePressed_1(l_evt) CLASS ToolJPanel
        ToolFactory_jcls():getInstance_0():setSelectedTool_1( Self:f_dottedFillArcJButton:getText_0() )
    RETURN NIL

    
METHOD dottedFillRectJButtonMousePressed_1(l_evt) CLASS ToolJPanel
        ToolFactory_jcls():getInstance_0():setSelectedTool_1( Self:f_dottedFillRectJButton:getText_0() )
    RETURN NIL

    
METHOD dottedArcJButtonMousePressed_1(l_evt) CLASS ToolJPanel
        ToolFactory_jcls():getInstance_0():setSelectedTool_1( Self:f_dottedArcJButton:getText_0() )
    RETURN NIL

    
METHOD dottedRectButtonMousePressed_1(l_evt) CLASS ToolJPanel
        ToolFactory_jcls():getInstance_0():setSelectedTool_1( Self:f_dottedRectButton:getText_0() )
    RETURN NIL

    
METHOD dottedLineJButtonMousePressed_1(l_evt) CLASS ToolJPanel
        ToolFactory_jcls():getInstance_0():setSelectedTool_1( Self:f_dottedLineJButton:getText_0() )
    RETURN NIL

    
METHOD fillRoundRectJButtonMousePressed_1(l_evt) CLASS ToolJPanel
        ToolFactory_jcls():getInstance_0():setSelectedTool_1( Self:f_fillRoundRectJButton:getText_0() )
    RETURN NIL

    
METHOD fillRectJButtonMousePressed_1(l_evt) CLASS ToolJPanel
        ToolFactory_jcls():getInstance_0():setSelectedTool_1( Self:f_fillRectJButton:getText_0() )
    RETURN NIL

    
METHOD fillArcJButtonMousePressed_1(l_evt) CLASS ToolJPanel
        ToolFactory_jcls():getInstance_0():setSelectedTool_1( Self:f_fillArcJButton:getText_0() )
    RETURN NIL

    
METHOD imageJButtonMousePressed_1(l_evt) CLASS ToolJPanel
        ToolFactory_jcls():getInstance_0():setSelectedTool_1( Self:f_imageJButton:getText_0() )
    RETURN NIL

    
METHOD roundRectJButtonMousePressed_1(l_evt) CLASS ToolJPanel
        ToolFactory_jcls():getInstance_0():setSelectedTool_1( Self:f_roundRectJButton:getText_0() )
    RETURN NIL

    
METHOD charJButtonMousePressed_1(l_evt) CLASS ToolJPanel
        ToolFactory_jcls():getInstance_0():setSelectedTool_1( Self:f_charJButton:getText_0() )
    RETURN NIL

    
METHOD stringJButtonMousePressed_1(l_evt) CLASS ToolJPanel
        ToolFactory_jcls():getInstance_0():setSelectedTool_1( Self:f_stringJButton:getText_0() )
    RETURN NIL

    
METHOD arcJButtonMousePressed_1(l_evt) CLASS ToolJPanel
        ToolFactory_jcls():getInstance_0():setSelectedTool_1( Self:f_arcJButton:getText_0() )
    RETURN NIL

    
METHOD rectJButtonMouseClicked_1(l_evt) CLASS ToolJPanel
        ToolFactory_jcls():getInstance_0():setSelectedTool_1( Self:f_rectJButton:getText_0() )
    RETURN NIL

    
METHOD lineJButtonMouseClicked_1(l_evt) CLASS ToolJPanel
        ToolFactory_jcls():getInstance_0():setSelectedTool_1( Self:f_lineJButton:getText_0() )
    RETURN NIL


CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_1 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_ToolJPanel_ToolJPanel_994882f05a METHOD jm1()
   MESSAGE jinit_ToolJPanel_ToolJPanel_Anon_b27562ff73 METHOD jm2(l_jouter)
   METHOD mouseClicked_1(l_evt)
ENDCLASS

CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_1_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ToolJPanel_ToolJPanel_Anon_initComponents_1_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToolJPanel_ToolJPanel_Anon_initComponents_1_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_1_jstatics
   RETURN Self

METHOD jm1() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_1
   ToolJPanel_ToolJPanel_Anon_initComponents_1_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_1
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_ToolJPanel_ToolJPanel_994882f05a()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mouseClicked_1(l_evt) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_1
            ::f_jouter:lineJButtonMouseClicked_1( l_evt )
        RETURN NIL


CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_2 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_ToolJPanel_ToolJPanel_994882f05b METHOD jm1()
   MESSAGE jinit_ToolJPanel_ToolJPanel_Anon_b275630334 METHOD jm2(l_jouter)
   METHOD mouseClicked_1(l_evt)
ENDCLASS

CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_2_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ToolJPanel_ToolJPanel_Anon_initComponents_2_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToolJPanel_ToolJPanel_Anon_initComponents_2_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_2_jstatics
   RETURN Self

METHOD jm1() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_2
   ToolJPanel_ToolJPanel_Anon_initComponents_2_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_2
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_ToolJPanel_ToolJPanel_994882f05b()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mouseClicked_1(l_evt) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_2
            ::f_jouter:rectJButtonMouseClicked_1( l_evt )
        RETURN NIL


CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_3 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_ToolJPanel_ToolJPanel_994882f05c METHOD jm1()
   MESSAGE jinit_ToolJPanel_ToolJPanel_Anon_b2756306f5 METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_3_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ToolJPanel_ToolJPanel_Anon_initComponents_3_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToolJPanel_ToolJPanel_Anon_initComponents_3_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_3_jstatics
   RETURN Self

METHOD jm1() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_3
   ToolJPanel_ToolJPanel_Anon_initComponents_3_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_3
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_ToolJPanel_ToolJPanel_994882f05c()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_3
            ::f_jouter:arcJButtonMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_4 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_ToolJPanel_ToolJPanel_994882f05d METHOD jm1()
   MESSAGE jinit_ToolJPanel_ToolJPanel_Anon_b275630ab6 METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_4_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ToolJPanel_ToolJPanel_Anon_initComponents_4_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToolJPanel_ToolJPanel_Anon_initComponents_4_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_4_jstatics
   RETURN Self

METHOD jm1() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_4
   ToolJPanel_ToolJPanel_Anon_initComponents_4_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_4
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_ToolJPanel_ToolJPanel_994882f05d()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_4
            ::f_jouter:stringJButtonMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_5 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_ToolJPanel_ToolJPanel_994882f05e METHOD jm1()
   MESSAGE jinit_ToolJPanel_ToolJPanel_Anon_b275630e77 METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_5_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ToolJPanel_ToolJPanel_Anon_initComponents_5_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToolJPanel_ToolJPanel_Anon_initComponents_5_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_5_jstatics
   RETURN Self

METHOD jm1() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_5
   ToolJPanel_ToolJPanel_Anon_initComponents_5_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_5
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_ToolJPanel_ToolJPanel_994882f05e()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_5
            ::f_jouter:charJButtonMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_6 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_ToolJPanel_ToolJPanel_994882f05f METHOD jm1()
   MESSAGE jinit_ToolJPanel_ToolJPanel_Anon_b275631238 METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_6_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ToolJPanel_ToolJPanel_Anon_initComponents_6_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToolJPanel_ToolJPanel_Anon_initComponents_6_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_6_jstatics
   RETURN Self

METHOD jm1() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_6
   ToolJPanel_ToolJPanel_Anon_initComponents_6_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_6
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_ToolJPanel_ToolJPanel_994882f05f()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_6
            ::f_jouter:roundRectJButtonMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_7 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_ToolJPanel_ToolJPanel_994882f060 METHOD jm1()
   MESSAGE jinit_ToolJPanel_ToolJPanel_Anon_b2756315f9 METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_7_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ToolJPanel_ToolJPanel_Anon_initComponents_7_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToolJPanel_ToolJPanel_Anon_initComponents_7_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_7_jstatics
   RETURN Self

METHOD jm1() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_7
   ToolJPanel_ToolJPanel_Anon_initComponents_7_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_7
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_ToolJPanel_ToolJPanel_994882f060()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_7
            ::f_jouter:imageJButtonMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_8 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_ToolJPanel_ToolJPanel_994882f061 METHOD jm1()
   MESSAGE jinit_ToolJPanel_ToolJPanel_Anon_b2756319ba METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_8_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ToolJPanel_ToolJPanel_Anon_initComponents_8_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToolJPanel_ToolJPanel_Anon_initComponents_8_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_8_jstatics
   RETURN Self

METHOD jm1() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_8
   ToolJPanel_ToolJPanel_Anon_initComponents_8_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_8
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_ToolJPanel_ToolJPanel_994882f061()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_8
            ::f_jouter:fillArcJButtonMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_9 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_ToolJPanel_ToolJPanel_994882f062 METHOD jm1()
   MESSAGE jinit_ToolJPanel_ToolJPanel_Anon_b275631d7b METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_9_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ToolJPanel_ToolJPanel_Anon_initComponents_9_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToolJPanel_ToolJPanel_Anon_initComponents_9_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_9_jstatics
   RETURN Self

METHOD jm1() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_9
   ToolJPanel_ToolJPanel_Anon_initComponents_9_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_9
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_ToolJPanel_ToolJPanel_994882f062()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_9
            ::f_jouter:fillRectJButtonMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_10 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_ToolJPanel_ToolJPanel_8fc7db1b16 METHOD jm1()
   MESSAGE jinit_ToolJPanel_ToolJPanel_Anon_9c36fc4441 METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_10_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ToolJPanel_ToolJPanel_Anon_initComponents_10_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToolJPanel_ToolJPanel_Anon_initComponents_10_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_10_jstatics
   RETURN Self

METHOD jm1() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_10
   ToolJPanel_ToolJPanel_Anon_initComponents_10_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_10
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_ToolJPanel_ToolJPanel_8fc7db1b16()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_10
            ::f_jouter:fillRoundRectJButtonMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_11 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_ToolJPanel_ToolJPanel_8fc7db1b17 METHOD jm1()
   MESSAGE jinit_ToolJPanel_ToolJPanel_Anon_9c36fc4802 METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_11_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ToolJPanel_ToolJPanel_Anon_initComponents_11_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToolJPanel_ToolJPanel_Anon_initComponents_11_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_11_jstatics
   RETURN Self

METHOD jm1() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_11
   ToolJPanel_ToolJPanel_Anon_initComponents_11_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_11
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_ToolJPanel_ToolJPanel_8fc7db1b17()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_11
            ::f_jouter:dottedLineJButtonMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_12 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_ToolJPanel_ToolJPanel_8fc7db1b18 METHOD jm1()
   MESSAGE jinit_ToolJPanel_ToolJPanel_Anon_9c36fc4bc3 METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_12_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ToolJPanel_ToolJPanel_Anon_initComponents_12_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToolJPanel_ToolJPanel_Anon_initComponents_12_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_12_jstatics
   RETURN Self

METHOD jm1() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_12
   ToolJPanel_ToolJPanel_Anon_initComponents_12_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_12
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_ToolJPanel_ToolJPanel_8fc7db1b18()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_12
            ::f_jouter:dottedRectButtonMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_13 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_ToolJPanel_ToolJPanel_8fc7db1b19 METHOD jm1()
   MESSAGE jinit_ToolJPanel_ToolJPanel_Anon_9c36fc4f84 METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_13_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ToolJPanel_ToolJPanel_Anon_initComponents_13_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToolJPanel_ToolJPanel_Anon_initComponents_13_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_13_jstatics
   RETURN Self

METHOD jm1() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_13
   ToolJPanel_ToolJPanel_Anon_initComponents_13_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_13
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_ToolJPanel_ToolJPanel_8fc7db1b19()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_13
            ::f_jouter:dottedArcJButtonMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_14 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_ToolJPanel_ToolJPanel_8fc7db1b1a METHOD jm1()
   MESSAGE jinit_ToolJPanel_ToolJPanel_Anon_9c36fc5345 METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_14_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ToolJPanel_ToolJPanel_Anon_initComponents_14_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToolJPanel_ToolJPanel_Anon_initComponents_14_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_14_jstatics
   RETURN Self

METHOD jm1() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_14
   ToolJPanel_ToolJPanel_Anon_initComponents_14_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_14
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_ToolJPanel_ToolJPanel_8fc7db1b1a()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_14
            ::f_jouter:dottedFillRectJButtonMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_15 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_ToolJPanel_ToolJPanel_8fc7db1b1b METHOD jm1()
   MESSAGE jinit_ToolJPanel_ToolJPanel_Anon_9c36fc5706 METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_15_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ToolJPanel_ToolJPanel_Anon_initComponents_15_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToolJPanel_ToolJPanel_Anon_initComponents_15_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_15_jstatics
   RETURN Self

METHOD jm1() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_15
   ToolJPanel_ToolJPanel_Anon_initComponents_15_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_15
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_ToolJPanel_ToolJPanel_8fc7db1b1b()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_15
            ::f_jouter:dottedFillArcJButtonMousePressed_1( l_evt )
        RETURN NIL


CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_16 INHERIT MouseAdapter
   VAR f_jouter
   MESSAGE initFields_ToolJPanel_ToolJPanel_8fc7db1b1c METHOD jm1()
   MESSAGE jinit_ToolJPanel_ToolJPanel_Anon_9c36fc5ac7 METHOD jm2(l_jouter)
   METHOD mousePressed_1(l_evt)
ENDCLASS

CREATE CLASS ToolJPanel_ToolJPanel_Anon_initComponents_16_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ToolJPanel_ToolJPanel_Anon_initComponents_16_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ToolJPanel_ToolJPanel_Anon_initComponents_16_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_16_jstatics
   RETURN Self

METHOD jm1() CLASS ToolJPanel_ToolJPanel_Anon_initComponents_16
   ToolJPanel_ToolJPanel_Anon_initComponents_16_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_16
            ::MouseAdapter:jinit_MouseAdapter_0(  )
            ::initFields_ToolJPanel_ToolJPanel_8fc7db1b1c()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD mousePressed_1(l_evt) CLASS ToolJPanel_ToolJPanel_Anon_initComponents_16
            ::f_jouter:dottedFillRountRectJButtonMousePressed_1( l_evt )
        RETURN NIL



