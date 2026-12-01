// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.properties
#include "hbclass.ch"

CREATE CLASS PropertiesJPanel INHERIT JPanel
   VAR f_rotateJButton
   VAR f_copyVerticalJButton
   VAR f_leftJButton
   VAR f_rotateJPanel
   VAR f_angleJTextField
   VAR f_workAreaPropertiesJPanel
   VAR f_modifierJPanel
   VAR f_upJButton
   VAR f_jPanel8
   VAR f_downJButton
   VAR f_jPanel7
   VAR f_rightJButton
   VAR f_copyHorizontalJButton
   METHOD initFields_PropertiesJPanel()
   METHOD jinit_PropertiesJPanel_0()
   METHOD set_1(l_panel)
   METHOD initComponents_0()
ENDCLASS

CREATE CLASS PropertiesJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PropertiesJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PropertiesJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PropertiesJPanel_jstatics
   RETURN Self

METHOD initFields_PropertiesJPanel() CLASS PropertiesJPanel
   PropertiesJPanel_jcls()
   RETURN Self

    
METHOD jinit_PropertiesJPanel_0() CLASS PropertiesJPanel
   ::JPanel:jinit_JPanel_0()
   ::initFields_PropertiesJPanel()
        ::initComponents_0()
   RETURN Self

    
METHOD set_1(l_panel) CLASS PropertiesJPanel
        Self:f_workAreaPropertiesJPanel:add_1( l_panel )
        ::repaint_0()
    RETURN NIL

    
METHOD initComponents_0() CLASS PropertiesJPanel
        Self:f_workAreaPropertiesJPanel := JPanel():jinit_JPanel_0()
        Self:f_modifierJPanel := JPanel():jinit_JPanel_0()
        Self:f_copyVerticalJButton := JButton():jinit_JButton_0()
        Self:f_copyHorizontalJButton := JButton():jinit_JButton_0()
        Self:f_rotateJPanel := JPanel():jinit_JPanel_0()
        Self:f_rotateJButton := JButton():jinit_JButton_0()
        Self:f_angleJTextField := JTextField():jinit_JTextField_0()
        Self:f_jPanel7 := JPanel():jinit_JPanel_0()
        Self:f_upJButton := JButton():jinit_JButton_0()
        Self:f_downJButton := JButton():jinit_JButton_0()
        Self:f_jPanel8 := JPanel():jinit_JPanel_0()
        Self:f_leftJButton := JButton():jinit_JButton_0()
        Self:f_rightJButton := JButton():jinit_JButton_0()
        ::setLayout_1( GridLayout():jinit_GridLayout_2( 2, 1 ) )
        Self:f_workAreaPropertiesJPanel:setLayout_1( GridLayout():jinit_GridLayout_0() )
        ::add_1( Self:f_workAreaPropertiesJPanel )
        Self:f_modifierJPanel:setLayout_1( GridLayout():jinit_GridLayout_2( 6, 0 ) )
        Self:f_copyVerticalJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_copyVerticalJButton:setText_1( e"Copy Vertical" )
        Self:f_modifierJPanel:add_1( Self:f_copyVerticalJButton )
        Self:f_copyHorizontalJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_copyHorizontalJButton:setText_1( e"Copy Horizontal" )
        Self:f_modifierJPanel:add_1( Self:f_copyHorizontalJButton )
        Self:f_rotateJPanel:setLayout_1( GridLayout():jinit_GridLayout_2( 1, 2 ) )
        Self:f_rotateJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_rotateJButton:setText_1( e"Rotate" )
        Self:f_rotateJPanel:add_1( Self:f_rotateJButton )
        Self:f_angleJTextField:setText_1( e"Angle" )
        Self:f_rotateJPanel:add_1( Self:f_angleJTextField )
        Self:f_modifierJPanel:add_1( Self:f_rotateJPanel )
        Self:f_jPanel7:setLayout_1( GridLayout():jinit_GridLayout_2( 1, 2 ) )
        Self:f_upJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_upJButton:setText_1( e"Up" )
        Self:f_jPanel7:add_1( Self:f_upJButton )
        Self:f_downJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_downJButton:setText_1( e"Down" )
        Self:f_jPanel7:add_1( Self:f_downJButton )
        Self:f_modifierJPanel:add_1( Self:f_jPanel7 )
        Self:f_jPanel8:setLayout_1( GridLayout():jinit_GridLayout_2( 1, 2 ) )
        Self:f_leftJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_leftJButton:setText_1( e"Left" )
        Self:f_jPanel8:add_1( Self:f_leftJButton )
        Self:f_rightJButton:setFont_1( Font():jinit_Font_3( e"Dialog", 0, 10 ) )
        Self:f_rightJButton:setText_1( e"Right" )
        Self:f_jPanel8:add_1( Self:f_rightJButton )
        Self:f_modifierJPanel:add_1( Self:f_jPanel8 )
        ::add_1( Self:f_modifierJPanel )
    RETURN NIL



