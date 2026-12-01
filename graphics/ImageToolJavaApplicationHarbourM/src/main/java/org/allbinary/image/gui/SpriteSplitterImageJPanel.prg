// Generated Code Do Not Modify
// package org.allbinary.image.gui
#include "hbclass.ch"

CREATE CLASS SpriteSplitterImageJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_commonSeps
   VAR f_imageStrings
   VAR f_imageProcessorInput
   VAR f_result
   VAR f_generateJButton
   VAR f_heightReductionTextField
   VAR f_increaseHeightTextField
   VAR f_increaseWidthTextField
   VAR f_jLabel1
   VAR f_jLabel2
   VAR f_jLabel3
   VAR f_jLabel4
   VAR f_jLabel5
   VAR f_jLabel6
   VAR f_jLabel7
   VAR f_jLabel8
   VAR f_jPanel1
   VAR f_jPanel2
   VAR f_spriteTypeJComboBox
   VAR f_totalAnimationsJComboBox
   VAR f_totalFramesJComboBox
   VAR f_widthReductionTextField
   VAR f_writeOverOriginalJCheckBox
   METHOD initFields_SpriteSplitterImageJPanel()
   METHOD jifaces()
   METHOD jinit_SpriteSplitterImageJPanel_1(l_imageProcessorInput)
   METHOD process_0()
   METHOD initComponents_0()
   MESSAGE writeOverOriginalJCheckBoxActionPerformed_1 METHOD jm1(l_evt)
   METHOD generateJButtonActionPerformed_1(l_evt)
   METHOD spriteTypeJComboBoxActionPerformed_1(l_evt)
   MESSAGE totalAnimationsJComboBoxActionPerformed_1 METHOD jm2(l_evt)
   METHOD totalFramesJComboBoxActionPerformed_1(l_evt)
   MESSAGE widthReductionTextFieldActionPerformed_1 METHOD jm3(l_evt)
   MESSAGE increaseWidthTextFieldActionPerformed_1 METHOD jm4(l_evt)
   METHOD getImageProcessorInput_0()
   METHOD setImageProcessorInput_1(l_imageProcessorInput)
   METHOD visit_3(l_generatedBufferedImage, l_name, l_index)
ENDCLASS

CREATE CLASS SpriteSplitterImageJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpriteSplitterImageJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpriteSplitterImageJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpriteSplitterImageJPanel_jstatics
   RETURN Self

METHOD initFields_SpriteSplitterImageJPanel() CLASS SpriteSplitterImageJPanel
   SpriteSplitterImageJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_imageStrings := ImageStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS SpriteSplitterImageJPanel
   RETURN " ImageProcessedVisitor " + ::JPanel:jifaces()

    
METHOD jinit_SpriteSplitterImageJPanel_1(l_imageProcessorInput) CLASS SpriteSplitterImageJPanel
        ::JPanel:jinit_JPanel_0(  )
        ::initFields_SpriteSplitterImageJPanel()
        ::initComponents_0()
        Self:f_imageProcessorInput := l_imageProcessorInput
   RETURN Self

    
METHOD process_0() CLASS SpriteSplitterImageJPanel
        SpriteSplitterImageJPanel_Sprite_019ec36cdf():jinit_SpriteSplitterImageJPanel__650e7689b6( Self ):start_0()
    RETURN NIL

    
METHOD initComponents_0() CLASS SpriteSplitterImageJPanel
   LOCAL l_size, l_animationStringArray2, l_index, jvforN72249, l_animationStringArray, jvforN72580, l_jPanel1Layout, l_jPanel2Layout, l_layout
        Self:f_writeOverOriginalJCheckBox := JCheckBox():jinit_JCheckBox_0()
        Self:f_widthReductionTextField := JTextField():jinit_JTextField_0()
        Self:f_jLabel5 := JLabel():jinit_JLabel_0()
        Self:f_jPanel1 := SpriteSplitterImageJPanel_Sprite_30a0c3763a():jinit_SpriteSplitterImageJPanel__a5bdd3b2e7( Self )
        Self:f_jLabel4 := JLabel():jinit_JLabel_0()
        Self:f_jLabel6 := JLabel():jinit_JLabel_0()
        Self:f_heightReductionTextField := JTextField():jinit_JTextField_0()
        Self:f_generateJButton := JButton():jinit_JButton_0()
        Self:f_jPanel2 := JPanel():jinit_JPanel_0()
        Self:f_jLabel1 := JLabel():jinit_JLabel_0()
        Self:f_totalFramesJComboBox := JComboBox():jinit_JComboBox_0()
        l_size := 70
        l_animationStringArray2 := JR_NewArray( JR_I32( l_size - 1 ), NIL )
        l_index := 1
        jvforN72249 := .T.
        DO WHILE IIF( jvforN72249, ( jvforN72249 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_animationStringArray2[ JR_I32( l_index - 1 ) + 1 ] := Integer_jcls():toString_1( l_index )
        ENDDO
        Self:f_totalFramesJComboBox:setModel_1( DefaultComboBoxModel():jinit_DefaultComboBoxModel_1( l_animationStringArray2 ) )
        Self:f_jLabel2 := JLabel():jinit_JLabel_0()
        Self:f_totalAnimationsJComboBox := JComboBox():jinit_JComboBox_0()
        l_animationStringArray := JR_NewArray( JR_I32( l_size - 1 ), NIL )
        l_index := 1
        jvforN72580 := .T.
        DO WHILE IIF( jvforN72580, ( jvforN72580 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_animationStringArray[ JR_I32( l_index - 1 ) + 1 ] := Integer_jcls():toString_1( l_index )
        ENDDO
        Self:f_totalAnimationsJComboBox:setModel_1( DefaultComboBoxModel():jinit_DefaultComboBoxModel_1( l_animationStringArray ) )
        Self:f_jLabel3 := JLabel():jinit_JLabel_0()
        Self:f_spriteTypeJComboBox := JComboBox():jinit_JComboBox_0()
        Self:f_spriteTypeJComboBox:setModel_1( DefaultComboBoxModel():jinit_DefaultComboBoxModel_1( { SpriteSplitterUtil_jcls():getInstance_0():f_DIRECTIONAL_ANIMATIONS, SpriteSplitterUtil_jcls():getInstance_0():f_HORIZONTAL_ANIMATIONS, SpriteSplitterUtil_jcls():getInstance_0():f_HORIZONTAL_SPRITE } ) )
        ::f_jLabel7 := JLabel():jinit_JLabel_0()
        Self:f_increaseWidthTextField := JTextField():jinit_JTextField_0()
        Self:f_jLabel8 := JLabel():jinit_JLabel_0()
        Self:f_increaseHeightTextField := JTextField():jinit_JTextField_0()
        Self:f_writeOverOriginalJCheckBox:setText_1( e"Write Over Original" )
        Self:f_writeOverOriginalJCheckBox:addActionListener_1( SpriteSplitterImageJPanel_Sprite_30a0c3763b():jinit_SpriteSplitterImageJPanel__a5bdd3b6a8( Self ) )
        Self:f_widthReductionTextField:setText_1( CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
        Self:f_widthReductionTextField:addActionListener_1( SpriteSplitterImageJPanel_Sprite_30a0c3763c():jinit_SpriteSplitterImageJPanel__a5bdd3ba69( Self ) )
        Self:f_jLabel5:setText_1( e"Less Width:" )
        Self:f_jLabel4:setText_1( e"Results:" )
        l_jPanel1Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel1 )
        Self:f_jPanel1:setLayout_1( l_jPanel1Layout )
        l_jPanel1Layout:setHorizontalGroup_1( l_jPanel1Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_jPanel1Layout:createSequentialGroup_0():addComponent_1( ::f_jLabel4 ):addGap_3( 0, 0, Short_jcls():f_MAX_VALUE ) ) )
        l_jPanel1Layout:setVerticalGroup_1( l_jPanel1Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_jPanel1Layout:createSequentialGroup_0():addComponent_1( ::f_jLabel4 ):addGap_3( 0, 184, Short_jcls():f_MAX_VALUE ) ) )
        Self:f_jLabel6:setText_1( e"Less Height:" )
        Self:f_heightReductionTextField:setText_1( CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
        Self:f_generateJButton:setText_1( e"Generate" )
        Self:f_generateJButton:addActionListener_1( SpriteSplitterImageJPanel_Sprite_30a0c3763d():jinit_SpriteSplitterImageJPanel__a5bdd3be2a( Self ) )
        Self:f_jLabel1:setText_1( e"Row Total:" )
        Self:f_totalFramesJComboBox:setSelectedIndex_1( 1 )
        Self:f_totalFramesJComboBox:addActionListener_1( SpriteSplitterImageJPanel_Sprite_30a0c3763e():jinit_SpriteSplitterImageJPanel__a5bdd3c1eb( Self ) )
        Self:f_jLabel2:setText_1( e"Column Total :" )
        Self:f_totalAnimationsJComboBox:setSelectedIndex_1( 3 )
        Self:f_totalAnimationsJComboBox:addActionListener_1( SpriteSplitterImageJPanel_Sprite_30a0c3763f():jinit_SpriteSplitterImageJPanel__a5bdd3c5ac( Self ) )
        Self:f_jLabel3:setText_1( e"Type:" )
        Self:f_spriteTypeJComboBox:addActionListener_1( SpriteSplitterImageJPanel_Sprite_30a0c37640():jinit_SpriteSplitterImageJPanel__a5bdd3c96d( Self ) )
        l_jPanel2Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel2 )
        Self:f_jPanel2:setLayout_1( l_jPanel2Layout )
        l_jPanel2Layout:setHorizontalGroup_1( l_jPanel2Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_2( GroupLayout_jcls():f_Alignment:f_TRAILING, l_jPanel2Layout:createSequentialGroup_0():addContainerGap_0():addComponent_1( ::f_jLabel1 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_totalFramesJComboBox, GroupLayout_jcls():f_PREFERRED_SIZE, 48, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_jLabel2 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_totalAnimationsJComboBox, GroupLayout_jcls():f_PREFERRED_SIZE, 39, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_jLabel3 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_spriteTypeJComboBox, GroupLayout_jcls():f_PREFERRED_SIZE, 172, GroupLayout_jcls():f_PREFERRED_SIZE ):addContainerGap_2( GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ) )
        l_jPanel2Layout:setVerticalGroup_1( l_jPanel2Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_jPanel2Layout:createSequentialGroup_0():addContainerGap_2( GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):addGroup_1( l_jPanel2Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel1 ):addComponent_4( ::f_totalFramesJComboBox, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_jLabel2 ):addComponent_4( ::f_totalAnimationsJComboBox, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_jLabel3 ):addComponent_4( ::f_spriteTypeJComboBox, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ) ) )
        Self:f_jLabel7:setText_1( e"More Width:" )
        Self:f_increaseWidthTextField:setText_1( CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
        Self:f_increaseWidthTextField:addActionListener_1( SpriteSplitterImageJPanel_Sprite_30a0c37641():jinit_SpriteSplitterImageJPanel__a5bdd3cd2e( Self ) )
        Self:f_jLabel8:setText_1( e"More Height:" )
        Self:f_increaseHeightTextField:setText_1( CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_4( ::f_jPanel2, GroupLayout_jcls():f_PREFERRED_SIZE, 415, Short_jcls():f_MAX_VALUE ):addGap_3( 78, 78, 78 ) ):addGroup_1( l_layout:createSequentialGroup_0():addContainerGap_0():addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_4( ::f_jPanel1, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):addGroup_1( l_layout:createSequentialGroup_0():addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_1( ::f_writeOverOriginalJCheckBox ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_generateJButton ) ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_1( ::f_jLabel5 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_widthReductionTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 41, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_jLabel6 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_heightReductionTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 46, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_jLabel7 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_increaseWidthTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 41, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_jLabel8 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_increaseHeightTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 46, GroupLayout_jcls():f_PREFERRED_SIZE ) ) ):addGap_3( 0, 0, Short_jcls():f_MAX_VALUE ) ) ):addContainerGap_0() ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_4( ::f_jPanel2, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel7 ):addComponent_4( ::f_increaseWidthTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 22, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_jLabel8 ):addComponent_4( ::f_increaseHeightTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel5 ):addComponent_4( ::f_widthReductionTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 22, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_jLabel6 ):addComponent_4( ::f_heightReductionTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_writeOverOriginalJCheckBox ):addComponent_1( ::f_generateJButton ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_jPanel1, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ) )
    RETURN NIL

    
METHOD jm1(l_evt) CLASS SpriteSplitterImageJPanel
    RETURN NIL

    
METHOD generateJButtonActionPerformed_1(l_evt) CLASS SpriteSplitterImageJPanel
        ::process_0()
    RETURN NIL

    
METHOD spriteTypeJComboBoxActionPerformed_1(l_evt) CLASS SpriteSplitterImageJPanel
   LOCAL l_spriteSplitterUtil
        l_spriteSplitterUtil := SpriteSplitterUtil_jcls():getInstance_0()
        Self:f_jLabel1:setText_1( l_spriteSplitterUtil:f_ANIMATIONS_LABELS[ Self:f_spriteTypeJComboBox:getSelectedIndex_0() + 1 ] )
        Self:f_jLabel2:setText_1( l_spriteSplitterUtil:f_ANIMATIONS_LABELS[ JR_I32( Self:f_spriteTypeJComboBox:getSelectedIndex_0() + 1 ) + 1 ] )
    RETURN NIL

    
METHOD jm2(l_evt) CLASS SpriteSplitterImageJPanel
    RETURN NIL

    
METHOD totalFramesJComboBoxActionPerformed_1(l_evt) CLASS SpriteSplitterImageJPanel
    RETURN NIL

    
METHOD jm3(l_evt) CLASS SpriteSplitterImageJPanel
    RETURN NIL

    
METHOD jm4(l_evt) CLASS SpriteSplitterImageJPanel
    RETURN NIL

    
METHOD getImageProcessorInput_0() CLASS SpriteSplitterImageJPanel
        RETURN Self:f_imageProcessorInput

    
METHOD setImageProcessorInput_1(l_imageProcessorInput) CLASS SpriteSplitterImageJPanel
        Self:f_imageProcessorInput := l_imageProcessorInput
    RETURN NIL

    
METHOD visit_3(l_generatedBufferedImage, l_name, l_index) CLASS SpriteSplitterImageJPanel
   LOCAL l_file, l_filePath, l_extensionIndex, l_isWritten
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_VISIT, Self, Self:f_commonStrings:f_VISIT )
        Self:f_result := l_generatedBufferedImage
        ::getParent_0():repaint_0()
        l_file := Self:f_imageProcessorInput:getFiles_0()[ l_index + 1 ]
        IF ( ! Self:f_writeOverOriginalJCheckBox:isSelected_0() )
            l_filePath := l_file:getAbsolutePath_0()
            l_extensionIndex := l_filePath:indexOf_1( Self:f_imageStrings:f_PNG_EXTENSION )
            l_filePath := StringMaker():jinit_StringMaker_0():append_1( l_filePath:substring_2( 0, l_extensionIndex ) ):append_1( Self:f_commonSeps:f_UNDERSCORE ):append_1( l_name ):append_1( Self:f_imageStrings:f_PNG_EXTENSION ):toString_0()
            l_file := JFile():jinit_JFile_1( l_filePath )
        ENDIF
        l_isWritten := ImageIO_jcls():write_3( Self:f_result, ::f_imageStrings:f_PNG, l_file )
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"File: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_file ) ):append_1( e" Wrote: " ):appendboolean_1( l_isWritten ):toString_0(), Self, Self:f_commonStrings:f_RUN )
    RETURN NIL


CREATE CLASS SpriteSplitterImageJPanel_Sprite_019ec36cdf INHERIT JThread
   VAR f_jouter
   MESSAGE initFields_SpriteSplitterImageJP_eaa42cda8b METHOD jm1()
   MESSAGE jinit_SpriteSplitterImageJPanel__650e7689b6 METHOD jm2(l_jouter)
   METHOD run_0()
ENDCLASS

CREATE CLASS SpriteSplitterImageJPanel_Sprite_019ec36cdf_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpriteSplitterImageJPanel_Sprite_019ec36cdf_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpriteSplitterImageJPanel_Sprite_019ec36cdf_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpriteSplitterImageJPanel_Sprite_019ec36cdf_jstatics
   RETURN Self

METHOD jm1() CLASS SpriteSplitterImageJPanel_Sprite_019ec36cdf
   SpriteSplitterImageJPanel_Sprite_019ec36cdf_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS SpriteSplitterImageJPanel_Sprite_019ec36cdf
            ::JThread:jinit_JThread_0(  )
            ::initFields_SpriteSplitterImageJP_eaa42cda8b()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD run_0() CLASS SpriteSplitterImageJPanel_Sprite_019ec36cdf
   LOCAL l_logUtil, l_spriteSplitterUtil, l_spriteType, l_totalFrames, l_totalAnimations, l_widthReduction, l_heightReduction, l_increaseWidth, l_increaseHeight, jvcN79907, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_spriteSplitterUtil := SpriteSplitterUtil_jcls():getInstance_0()
                l_spriteType := ::f_jouter:f_spriteTypeJComboBox:getSelectedItem_0()
                l_totalFrames := Integer_jcls():valueOf_1( ::f_jouter:f_totalFramesJComboBox:getSelectedItem_0() )
                l_totalAnimations := Integer_jcls():valueOf_1( ::f_jouter:f_totalAnimationsJComboBox:getSelectedItem_0() )
                l_widthReduction := Integer_jcls():valueOf_1( ::f_jouter:f_widthReductionTextField:getText_0() )
                l_heightReduction := Integer_jcls():valueOf_1( ::f_jouter:f_heightReductionTextField:getText_0() )
                l_increaseWidth := Integer_jcls():valueOf_1( ::f_jouter:f_increaseWidthTextField:getText_0() )
                l_increaseHeight := Integer_jcls():valueOf_1( ::f_jouter:f_increaseHeightTextField:getText_0() )
                l_spriteSplitterUtil:process_9( ::f_jouter:getImageProcessorInput_0(), l_totalFrames, l_totalAnimations, l_widthReduction, l_heightReduction, l_increaseWidth, l_increaseHeight, l_spriteType, ::f_jouter )
            RECOVER USING jvcN79907
                IF ValType( jvcN79907 ) != "C"
                    jvcN79907 := JR_Caught( jvcN79907 )
                    IF JR_InstanceOf( jvcN79907, "Exception" )
                    l_e := jvcN79907
                l_logUtil:put_4( ::f_jouter:f_commonStrings:f_EXCEPTION, Self, ::f_jouter:f_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN79907 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL


CREATE CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763a INHERIT JPanel
   VAR f_jouter
   MESSAGE initFields_SpriteSplitterImageJP_ec0e9f8f0e METHOD jm1()
   MESSAGE jinit_SpriteSplitterImageJPanel__a5bdd3b2e7 METHOD jm2(l_jouter)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763a_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpriteSplitterImageJPanel_Sprite_30a0c3763a_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpriteSplitterImageJPanel_Sprite_30a0c3763a_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763a_jstatics
   RETURN Self

METHOD jm1() CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763a
   SpriteSplitterImageJPanel_Sprite_30a0c3763a_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763a
            ::JPanel:jinit_JPanel_0(  )
            ::initFields_SpriteSplitterImageJP_ec0e9f8f0e()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD paint_1(l_graphics) CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763a
            IF ( ::f_jouter:f_result != NIL )
                l_graphics:drawImage_6( ::f_jouter:f_result, 0, 0, ::f_jouter:f_result:getWidth_1( NIL ), ::f_jouter:f_result:getHeight_1( NIL ), NIL )
            ENDIF
        RETURN NIL


CREATE CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763b INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_SpriteSplitterImageJP_ec0e9f8f0f METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_SpriteSplitterImageJPanel__a5bdd3b6a8 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763b_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpriteSplitterImageJPanel_Sprite_30a0c3763b_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpriteSplitterImageJPanel_Sprite_30a0c3763b_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763b_jstatics
   RETURN Self

METHOD jm1() CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763b
   SpriteSplitterImageJPanel_Sprite_30a0c3763b_jcls()
   RETURN Self

METHOD jifaces() CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763b
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763b
   ::JObject:jinit_JObject_0()
   ::initFields_SpriteSplitterImageJP_ec0e9f8f0f()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763b
            ::f_jouter:writeOverOriginalJCheckBoxActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763c INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_SpriteSplitterImageJP_ec0e9f8f10 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_SpriteSplitterImageJPanel__a5bdd3ba69 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763c_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpriteSplitterImageJPanel_Sprite_30a0c3763c_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpriteSplitterImageJPanel_Sprite_30a0c3763c_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763c_jstatics
   RETURN Self

METHOD jm1() CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763c
   SpriteSplitterImageJPanel_Sprite_30a0c3763c_jcls()
   RETURN Self

METHOD jifaces() CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763c
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763c
   ::JObject:jinit_JObject_0()
   ::initFields_SpriteSplitterImageJP_ec0e9f8f10()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763c
            ::f_jouter:widthReductionTextFieldActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763d INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_SpriteSplitterImageJP_ec0e9f8f11 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_SpriteSplitterImageJPanel__a5bdd3be2a METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763d_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpriteSplitterImageJPanel_Sprite_30a0c3763d_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpriteSplitterImageJPanel_Sprite_30a0c3763d_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763d_jstatics
   RETURN Self

METHOD jm1() CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763d
   SpriteSplitterImageJPanel_Sprite_30a0c3763d_jcls()
   RETURN Self

METHOD jifaces() CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763d
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763d
   ::JObject:jinit_JObject_0()
   ::initFields_SpriteSplitterImageJP_ec0e9f8f11()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763d
            ::f_jouter:generateJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763e INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_SpriteSplitterImageJP_ec0e9f8f12 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_SpriteSplitterImageJPanel__a5bdd3c1eb METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763e_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpriteSplitterImageJPanel_Sprite_30a0c3763e_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpriteSplitterImageJPanel_Sprite_30a0c3763e_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763e_jstatics
   RETURN Self

METHOD jm1() CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763e
   SpriteSplitterImageJPanel_Sprite_30a0c3763e_jcls()
   RETURN Self

METHOD jifaces() CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763e
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763e
   ::JObject:jinit_JObject_0()
   ::initFields_SpriteSplitterImageJP_ec0e9f8f12()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763e
            ::f_jouter:totalFramesJComboBoxActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763f INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_SpriteSplitterImageJP_ec0e9f8f13 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_SpriteSplitterImageJPanel__a5bdd3c5ac METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763f_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpriteSplitterImageJPanel_Sprite_30a0c3763f_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpriteSplitterImageJPanel_Sprite_30a0c3763f_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763f_jstatics
   RETURN Self

METHOD jm1() CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763f
   SpriteSplitterImageJPanel_Sprite_30a0c3763f_jcls()
   RETURN Self

METHOD jifaces() CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763f
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763f
   ::JObject:jinit_JObject_0()
   ::initFields_SpriteSplitterImageJP_ec0e9f8f13()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS SpriteSplitterImageJPanel_Sprite_30a0c3763f
            ::f_jouter:totalAnimationsJComboBoxActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS SpriteSplitterImageJPanel_Sprite_30a0c37640 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_SpriteSplitterImageJP_ec0e9f8f14 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_SpriteSplitterImageJPanel__a5bdd3c96d METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS SpriteSplitterImageJPanel_Sprite_30a0c37640_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpriteSplitterImageJPanel_Sprite_30a0c37640_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpriteSplitterImageJPanel_Sprite_30a0c37640_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpriteSplitterImageJPanel_Sprite_30a0c37640_jstatics
   RETURN Self

METHOD jm1() CLASS SpriteSplitterImageJPanel_Sprite_30a0c37640
   SpriteSplitterImageJPanel_Sprite_30a0c37640_jcls()
   RETURN Self

METHOD jifaces() CLASS SpriteSplitterImageJPanel_Sprite_30a0c37640
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS SpriteSplitterImageJPanel_Sprite_30a0c37640
   ::JObject:jinit_JObject_0()
   ::initFields_SpriteSplitterImageJP_ec0e9f8f14()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS SpriteSplitterImageJPanel_Sprite_30a0c37640
            ::f_jouter:spriteTypeJComboBoxActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS SpriteSplitterImageJPanel_Sprite_30a0c37641 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_SpriteSplitterImageJP_ec0e9f8f15 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_SpriteSplitterImageJPanel__a5bdd3cd2e METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS SpriteSplitterImageJPanel_Sprite_30a0c37641_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpriteSplitterImageJPanel_Sprite_30a0c37641_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpriteSplitterImageJPanel_Sprite_30a0c37641_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpriteSplitterImageJPanel_Sprite_30a0c37641_jstatics
   RETURN Self

METHOD jm1() CLASS SpriteSplitterImageJPanel_Sprite_30a0c37641
   SpriteSplitterImageJPanel_Sprite_30a0c37641_jcls()
   RETURN Self

METHOD jifaces() CLASS SpriteSplitterImageJPanel_Sprite_30a0c37641
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS SpriteSplitterImageJPanel_Sprite_30a0c37641
   ::JObject:jinit_JObject_0()
   ::initFields_SpriteSplitterImageJP_ec0e9f8f15()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS SpriteSplitterImageJPanel_Sprite_30a0c37641
            ::f_jouter:increaseWidthTextFieldActionPerformed_1( l_evt )
        RETURN NIL



