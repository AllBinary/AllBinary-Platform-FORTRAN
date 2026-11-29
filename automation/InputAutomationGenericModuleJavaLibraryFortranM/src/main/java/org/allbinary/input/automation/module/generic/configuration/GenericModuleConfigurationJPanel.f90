!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.input.automation.module.generic.configuration
module GenericModuleConfigurationJPanel_m
  use JR_m
  use BasicArrayList_m
  use GenericProfile_m
  use GenericProfileDataWorkerType_m
  use GenericProfiles_m
  use GenericProfileActions_m
  use GenericProfileActionsJPanel_m
  use LogUtil_m
  use StringUtil_m
  use CommonStrings_m
  use Dimension_m
  use GridLayout_m
  use Insets_m
  use ActionEvent_m
  use ActionListener_m
  use Short_m
  use GenericModuleConfigurationInterface_m
  use DefaultListModelHelper_m
  implicit none

  type, extends(JPanel) :: GenericModuleConfigurationJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(StringUtil), pointer :: f_stringUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(GenericProfiles), pointer :: f_genericProfiles => null()
    class(GenericProfile), pointer :: f_selectedGenericProfile => null()
    class(JPanel), pointer :: f_blankGenericProfileActionsJPanel => null()
    class(ButtonGroup), pointer :: f_buttonGroup2 => null()
    class(JCheckBox), pointer :: f_captureComparisonJCheckBox => null()
    class(JCheckBox), pointer :: f_captureMotionAnalysisJCheckBox => null()
    class(JButton), pointer :: f_deleteProfileJButton => null()
    class(JTabbedPane), pointer :: f_genericJTabbedPane => null()
    class(JList), pointer :: f_genericProfilesJList => null()
    class(JPanel), pointer :: f_genericProfilesJPanel => null()
    class(JScrollPane), pointer :: f_genericProfilesJScrollPane => null()
    class(JLabel), pointer :: f_jLabel1 => null()
    class(JLabel), pointer :: f_jLabel2 => null()
    class(JLabel), pointer :: f_jLabel3 => null()
    class(JPanel), pointer :: f_jPanel1 => null()
    class(JButton), pointer :: f_newProfileJButton => null()
    class(JDialog), pointer :: f_newProfileJDialog => null()
    class(JLabel), pointer :: f_newProfileNameJLabel => null()
    class(JTextField), pointer :: f_newProfileNameJTextField => null()
    class(JButton), pointer :: f_okNewProfileJButton => null()
    class(JRadioButton), pointer :: f_savedCaptureJRadioButton => null()
    class(JRadioButton), pointer :: f_screenCaptureJRadioButton => null()
  contains
    procedure :: jm_initComponents_0 => GenericModuleConfigurationJPanel_jm_initComponents_0
    procedure :: jm_savedCaptureJRadioButtonActionPerformed_1 => GenericModuleConfigurationJPanel_jm_savedCaptureJRadio_d5fa4590
    procedure :: jm_screenCaptureJRadioButtonActionPerformed_1 => GenericModuleConfigurationJPanel_jm_screenCaptureJRadi_7b750249
    procedure :: jm_captureMotionAnalysisJCheckBoxActionPerformed_1 => GenericModuleConfigurationJPanel_jm_captureMotionAnaly_5bf0669d
    procedure :: jm_captureComparisonJCheckBoxActionPerformed_1 => GenericModuleConfigurationJPanel_jm_captureComparisonJ_83b93134
    procedure :: jm_updateProfileUI_1 => GenericModuleConfigurationJPanel_jm_updateProfileUI_1
    procedure :: jm_selectFirstElement_0 => GenericModuleConfigurationJPanel_jm_selectFirstElement_0
    procedure :: jm_updateProfileOptions_0 => GenericModuleConfigurationJPanel_jm_updateProfileOptions_0
    procedure :: jm_getBlankGenericProfileActionsJPanel_0 => GenericModuleConfigurationJPanel_jm_getBlankGenericPro_c75ac18e
    procedure :: jm_setBlankGenericProfileActionsJPanel_1 => GenericModuleConfigurationJPanel_jm_setBlankGenericPro_b338ab9b
    procedure :: jm_getGenericProfiles_0 => GenericModuleConfigurationJPanel_jm_getGenericProfiles_0
    procedure :: jm_setGenericProfiles_1 => GenericModuleConfigurationJPanel_jm_setGenericProfiles_1
    procedure :: jm_getSelectedGenericProfile_0 => GenericModuleConfigurationJPanel_jm_getSelectedGenericProfile_0
    procedure :: jm_setSelectedGenericProfile_1 => GenericModuleConfigurationJPanel_jm_setSelectedGenericProfile_1
    procedure :: jm_genericProfilesJListValueChanged_1 => GenericModuleConfigurationJPanel_jm_genericProfilesJLi_2a4486a6
    procedure :: jm_deleteProfileJButtonActionPerformed_1 => GenericModuleConfigurationJPanel_jm_deleteProfileJButt_0c1c03d4
    procedure :: jm_okNewProfileJButtonActionPerformed_1 => GenericModuleConfigurationJPanel_jm_okNewProfileJButto_e21ff20f
    procedure :: jm_newProfileJButtonActionPerformed_1 => GenericModuleConfigurationJPanel_jm_newProfileJButtonA_676b3993
  end type

  ! GenericModuleConfigurationJPanel used as a GenericModuleConfigurationInterface
  type, extends(GenericModuleConfigurationInterface) :: GenericModuleConfigurationJPanel_jas_GenericModuleConf_8ee68531
    class(GenericModuleConfigurationJPanel), pointer :: jtarget => null()
  contains
    procedure :: jm_getSelectedGenericProfile_0 => GenericModuleConfigurationJPanel_jas_GenericModuleConf_c9dcb506
    procedure :: jm_setSelectedGenericProfile_1 => GenericModuleConfigurationJPanel_jas_GenericModuleConf_79a97e13
  end type


contains

  function GenericModuleConfigurationJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericModuleConfigurationJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericModuleConfigurationJPanel)
      jresult => object
    class is (GenericModuleConfigurationJPanel_jas_GenericModuleConf_8ee68531)
      jresult => object%jtarget
    end select
  end function

  function GenericModuleConfigurationJPanel_jas_GenericModuleConf_1e6ea344(object) result(jresult)
    class(GenericModuleConfigurationJPanel), target :: object
    class(GenericModuleConfigurationJPanel_jas_GenericModuleConf_8ee68531), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'GenericModuleConfigurationJPanel'
    jresult%jtarget => object
  end function

  recursive function GenericModuleConfigurationJPanel_jas_GenericModuleConf_c9dcb506(this) result(jresult)
    class(GenericModuleConfigurationJPanel_jas_GenericModuleConf_8ee68531), target :: this
    class(GenericProfile), pointer :: jresult
    jresult => this%jtarget%jm_getSelectedGenericProfile_0()
  end function

  recursive subroutine GenericModuleConfigurationJPanel_jas_GenericModuleConf_79a97e13(this, j_selectedGenericProfile)
    class(GenericModuleConfigurationJPanel_jas_GenericModuleConf_8ee68531), target :: this
    class(GenericProfile), target, optional :: j_selectedGenericProfile
    call this%jtarget%jm_setSelectedGenericProfile_1(j_selectedGenericProfile)
  end subroutine

  recursive function GenericModuleConfigurationJPanel_jnew_0() result(this)
    class(GenericModuleConfigurationJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericModuleConfigurationJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_stringUtil => StringUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        call this%jm_initComponents_0()
        call this%jm_setGenericProfiles_1(GenericProfiles_jnew_1(GenericProfiles_jstatic_DEFAULT_FILE()))
        call this%jm_selectFirstElement_0()
  end function

  recursive subroutine GenericModuleConfigurationJPanel_jm_initComponents_0(this)
    class(GenericModuleConfigurationJPanel), target :: this
    class(GroupLayout), pointer :: j_newProfileJDialogLayout
    class(GroupLayout), pointer :: j_jPanel1Layout
    class(GroupLayout), pointer :: j_genericProfilesJPanelLayout
    class(GroupLayout), pointer :: j_blankGenericProfileActionsJPanelLayout
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
    class(JObject), pointer :: jtemp11
    class(JObject), pointer :: jtemp12
    class(JObject), pointer :: jtemp13
    class(JObject), pointer :: jtemp14
    class(JObject), pointer :: jtemp15
    class(JObject), pointer :: jtemp16
    class(JObject), pointer :: jtemp17
    class(JObject), pointer :: jtemp18
    class(JObject), pointer :: jtemp19
    class(JObject), pointer :: jtemp20
    class(JObject), pointer :: jtemp21
    class(JObject), pointer :: jtemp22
    class(JObject), pointer :: jtemp23
    class(JObject), pointer :: jtemp24
    class(JObject), pointer :: jtemp25
    class(JObject), pointer :: jtemp26
    class(JObject), pointer :: jtemp27
    class(JObject), pointer :: jtemp28
    class(JObject), pointer :: jtemp29
    class(JObject), pointer :: jtemp30
    class(JObject), pointer :: jtemp31
    class(JObject), pointer :: jtemp32
    class(JObject), pointer :: jtemp33
    class(JObject), pointer :: jtemp34
    class(JObject), pointer :: jtemp35
    class(JObject), pointer :: jtemp36
    class(JObject), pointer :: jtemp37
    class(JObject), pointer :: jtemp38
    class(JObject), pointer :: jtemp39
    class(JObject), pointer :: jtemp40
    class(JObject), pointer :: jtemp41
    class(JObject), pointer :: jtemp42
    class(JObject), pointer :: jtemp43
    class(JObject), pointer :: jtemp44
    class(JObject), pointer :: jtemp45
    class(JObject), pointer :: jtemp46
    class(JObject), pointer :: jtemp47
    class(JObject), pointer :: jtemp48
    class(JObject), pointer :: jtemp49
    class(JObject), pointer :: jtemp50
    class(JObject), pointer :: jtemp51
    class(JObject), pointer :: jtemp52
    class(JObject), pointer :: jtemp53
    class(JObject), pointer :: jtemp54
    class(JObject), pointer :: jtemp55
    class(JObject), pointer :: jtemp56
    class(JObject), pointer :: jtemp57
    class(JObject), pointer :: jtemp58
    class(JObject), pointer :: jtemp59
    class(JObject), pointer :: jtemp60
    class(JObject), pointer :: jtemp61
    class(JObject), pointer :: jtemp62
    class(JObject), pointer :: jtemp63
    class(JObject), pointer :: jtemp64
    class(JObject), pointer :: jtemp65
    class(JObject), pointer :: jtemp66
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_newProfileJDialog => JDialog_jnew_0()
        this%f_okNewProfileJButton => JButton_jnew_0()
        this%f_newProfileNameJLabel => JLabel_jnew_0()
        this%f_newProfileNameJTextField => JTextField_jnew_0()
        this%f_buttonGroup2 => ButtonGroup_jnew_0()
        this%f_genericJTabbedPane => JTabbedPane_jnew_0()
        this%f_genericProfilesJPanel => JPanel_jnew_0()
        this%f_genericProfilesJScrollPane => JScrollPane_jnew_0()
        this%f_genericProfilesJList => JList_jnew_0()
        this%f_newProfileJButton => JButton_jnew_0()
        this%f_deleteProfileJButton => JButton_jnew_0()
        this%f_jPanel1 => JPanel_jnew_0()
        this%f_screenCaptureJRadioButton => JRadioButton_jnew_0()
        this%f_jLabel1 => JLabel_jnew_0()
        this%f_jLabel2 => JLabel_jnew_0()
        this%f_savedCaptureJRadioButton => JRadioButton_jnew_0()
        this%f_captureMotionAnalysisJCheckBox => JCheckBox_jnew_0()
        this%f_captureComparisonJCheckBox => JCheckBox_jnew_0()
        this%f_jLabel3 => JLabel_jnew_0()
        this%f_blankGenericProfileActionsJPanel => JPanel_jnew_0()
        call this%f_newProfileJDialog%jm_setMinimumSize_1(Dimension_jnew_2(250, 150))
        call this%f_newProfileJDialog%jm_setResizable_1(.false.)
        call this%f_okNewProfileJButton%jm_setText_1('Ok')
        call this%f_okNewProfileJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_newProfileNameJLabel%jm_setText_1('New Profile Name')
        j_newProfileJDialogLayout => GroupLayout_jnew_1(this%f_newProfileJDialog%jm_getContentPane_0())
        jtemp1 => this%f_newProfileJDialog%jm_getContentPane_0()
        call jtemp1%jm_setLayout_1(j_newProfileJDialogLayout)
        associate (jstatic_N72860 => GroupLayout_jstatic_Alignment(), jstatic_N72958 => GroupLayout_jstatic_Alignment())
        jtemp9 => j_newProfileJDialogLayout%jm_createSequentialGroup_0()
        jtemp8 => jtemp9%jm_addGap_3(80, 80, 80)
        jtemp11 => j_newProfileJDialogLayout%jm_createSequentialGroup_0()
        jtemp10 => jtemp11%jm_addGap_3(30, 30, 30)
        jtemp13 => j_newProfileJDialogLayout%jm_createSequentialGroup_0()
        jtemp7 => j_newProfileJDialogLayout%jm_createParallelGroup_1(jstatic_N72958%f_LEADING)
        jtemp12 => jtemp13%jm_addGap_3(100, 100, 100)
        jtemp6 => jtemp7%jm_addGroup_1(jtemp8%jm_addComponent_1(this%f_newProfileNameJLabel))
        jtemp5 => jtemp6%jm_addGroup_1(jtemp10%jm_addComponent_4(this%f_newProfileNameJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 180, GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp4 => j_newProfileJDialogLayout%jm_createSequentialGroup_0()
        jtemp3 => jtemp4%jm_addGroup_1(jtemp5%jm_addGroup_1(jtemp12%jm_addComponent_1(this%f_okNewProfileJButton)))
        jtemp2 => j_newProfileJDialogLayout%jm_createParallelGroup_1(jstatic_N72860%f_LEADING)
        call j_newProfileJDialogLayout%jm_setHorizontalGroup_1(jtemp2%jm_addGroup_1(jtemp3%jm_addContainerGap_2(35, Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstatic_N73281 => GroupLayout_jstatic_Alignment())
        jtemp20 => j_newProfileJDialogLayout%jm_createSequentialGroup_0()
        jtemp19 => jtemp20%jm_addGap_3(10, 10, 10)
        jtemp18 => jtemp19%jm_addComponent_1(this%f_newProfileNameJLabel)
        jtemp17 => jtemp18%jm_addGap_3(16, 16, 16)
        jtemp16 => jtemp17%jm_addComponent_4(this%f_newProfileNameJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp15 => jtemp16%jm_addGap_3(20, 20, 20)
        jtemp14 => j_newProfileJDialogLayout%jm_createParallelGroup_1(jstatic_N73281%f_LEADING)
        call j_newProfileJDialogLayout%jm_setVerticalGroup_1(jtemp14%jm_addGroup_1(jtemp15%jm_addComponent_1(this%f_okNewProfileJButton)))
        end associate
        call this%jm_setLayout_1(GridLayout_jnew_2(1, 0))
        call this%jm_setMinimumSize_1(Dimension_jnew_2(400, 300))
        call this%jm_setPreferredSize_1(Dimension_jnew_2(700, 700))
        call this%f_genericJTabbedPane%jm_setToolTipText_1(this%f_stringUtil%f_EMPTY_STRING)
        call this%f_genericJTabbedPane%jm_setMinimumSize_1(Dimension_jnew_2(800, 600))
        call this%f_genericProfilesJPanel%jm_setMinimumSize_1(Dimension_jnew_2(400, 300))
        call this%f_genericProfilesJPanel%jm_setPreferredSize_1(Dimension_jnew_2(0, 0))
        call this%f_genericProfilesJList%jm_addListSelectionListener_1(ListSelectionListener_jnew_0())
        call this%f_genericProfilesJScrollPane%jm_setViewportView_1(this%f_genericProfilesJList)
        call this%f_newProfileJButton%jm_setText_1('New')
        call this%f_newProfileJButton%jm_setToolTipText_1('Creates a new profile')
        call this%f_newProfileJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_deleteProfileJButton%jm_setText_1('Delete')
        call this%f_deleteProfileJButton%jm_setToolTipText_1('Deletes the selected profile')
        call this%f_deleteProfileJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jPanel1%jm_setPreferredSize_1(Dimension_jnew_2(1000, 100))
        call this%f_screenCaptureJRadioButton%jm_setText_1('Screen Captures')
        call this%f_screenCaptureJRadioButton%jm_setToolTipText_1('Records the screen into memory for logical processing')
        call this%f_screenCaptureJRadioButton%jm_setBorder_1(BorderFactory_jm_createEmptyBorder_4(0, 0, 0, 0))
        call this%f_screenCaptureJRadioButton%jm_setMargin_1(Insets_jnew_4(0, 0, 0, 0))
        call this%f_screenCaptureJRadioButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel1%jm_setText_1('Profile Options')
        call this%f_jLabel2%jm_setText_1('Process From:')
        call this%f_savedCaptureJRadioButton%jm_setText_1('Saved Images')
        call this%f_savedCaptureJRadioButton%jm_setToolTipText_1('Loads images from files for logical processing.  Usually for debugging your profile actions')
        call this%f_savedCaptureJRadioButton%jm_setBorder_1(BorderFactory_jm_createEmptyBorder_4(0, 0, 0, 0))
        call this%f_savedCaptureJRadioButton%jm_setMargin_1(Insets_jnew_4(0, 0, 0, 0))
        call this%f_savedCaptureJRadioButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_captureMotionAnalysisJCheckBox%jm_setText_1('Motion Analysis')
        call this%f_captureMotionAnalysisJCheckBox%jm_setToolTipText_1('Uses image comparison and contraints to locate moving objects')
        call this%f_captureMotionAnalysisJCheckBox%jm_setBorder_1(BorderFactory_jm_createEmptyBorder_4(0, 0, 0, 0))
        call this%f_captureMotionAnalysisJCheckBox%jm_setMargin_1(Insets_jnew_4(0, 0, 0, 0))
        call this%f_captureMotionAnalysisJCheckBox%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_captureComparisonJCheckBox%jm_setText_1('Comparison')
        call this%f_captureComparisonJCheckBox%jm_setToolTipText_1('Compares the last two input images for multi image logic')
        call this%f_captureComparisonJCheckBox%jm_setBorder_1(BorderFactory_jm_createEmptyBorder_4(0, 0, 0, 0))
        call this%f_captureComparisonJCheckBox%jm_setMargin_1(Insets_jnew_4(0, 0, 0, 0))
        call this%f_captureComparisonJCheckBox%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel3%jm_setText_1('Image Processing:')
        call this%f_jLabel3%jm_setToolTipText_1('Turns on/off various extended image processing')
        j_jPanel1Layout => GroupLayout_jnew_1(this%f_jPanel1)
        call this%f_jPanel1%jm_setLayout_1(j_jPanel1Layout)
        associate (jstatic_N75742 => GroupLayout_jstatic_Alignment(), jstatic_N75868 => GroupLayout_jstatic_Alignment())
        jtemp30 => j_jPanel1Layout%jm_createParallelGroup_1(jstatic_N75868%f_LEADING)
        jtemp29 => jtemp30%jm_addComponent_1(this%f_screenCaptureJRadioButton)
        jtemp28 => jtemp29%jm_addComponent_1(this%f_jLabel1)
        jtemp27 => jtemp28%jm_addComponent_1(this%f_jLabel2)
        jtemp26 => jtemp27%jm_addComponent_1(this%f_savedCaptureJRadioButton)
        jtemp25 => jtemp26%jm_addComponent_1(this%f_captureMotionAnalysisJCheckBox)
        jtemp24 => jtemp25%jm_addComponent_1(this%f_captureComparisonJCheckBox)
        jtemp23 => j_jPanel1Layout%jm_createSequentialGroup_0()
        jtemp22 => jtemp23%jm_addGroup_1(jtemp24%jm_addComponent_1(this%f_jLabel3))
        jtemp21 => j_jPanel1Layout%jm_createParallelGroup_1(jstatic_N75742%f_LEADING)
        call j_jPanel1Layout%jm_setHorizontalGroup_1(jtemp21%jm_addGroup_1(jtemp22%jm_addContainerGap_2(22, Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstatic_N76053 => GroupLayout_jstatic_Alignment(), jstatic_N76209 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76277 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76317 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76385 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp45 => j_jPanel1Layout%jm_createSequentialGroup_0()
        jtemp44 => jtemp45%jm_addComponent_1(this%f_jLabel1)
        jtemp43 => jtemp44%jm_addPreferredGap_1(jstatic_N76209%f_RELATED)
        jtemp42 => jtemp43%jm_addComponent_1(this%f_jLabel2)
        jtemp41 => jtemp42%jm_addGap_3(7, 7, 7)
        jtemp40 => jtemp41%jm_addComponent_1(this%f_screenCaptureJRadioButton)
        jtemp39 => jtemp40%jm_addPreferredGap_1(jstatic_N76277%f_RELATED)
        jtemp38 => jtemp39%jm_addComponent_1(this%f_savedCaptureJRadioButton)
        jtemp37 => jtemp38%jm_addPreferredGap_1(jstatic_N76317%f_RELATED)
        jtemp36 => jtemp37%jm_addComponent_1(this%f_jLabel3)
        jtemp35 => jtemp36%jm_addGap_3(7, 7, 7)
        jtemp34 => jtemp35%jm_addComponent_1(this%f_captureComparisonJCheckBox)
        jtemp33 => jtemp34%jm_addPreferredGap_1(jstatic_N76385%f_RELATED)
        jtemp32 => jtemp33%jm_addComponent_1(this%f_captureMotionAnalysisJCheckBox)
        jtemp31 => j_jPanel1Layout%jm_createParallelGroup_1(jstatic_N76053%f_LEADING)
        call j_jPanel1Layout%jm_setVerticalGroup_1(jtemp31%jm_addGroup_1(jtemp32%jm_addContainerGap_2(106, Short_jstatic_MAX_VALUE())))
        end associate
        j_genericProfilesJPanelLayout => GroupLayout_jnew_1(this%f_genericProfilesJPanel)
        call this%f_genericProfilesJPanel%jm_setLayout_1(j_genericProfilesJPanelLayout)
        associate (jstatic_N76583 => GroupLayout_jstatic_Alignment(), jstatic_N76674 => GroupLayout_jstatic_Alignment(), jstatic_N76753 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76894 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp53 => j_genericProfilesJPanelLayout%jm_createSequentialGroup_0()
        jtemp52 => jtemp53%jm_addComponent_1(this%f_newProfileJButton)
        jtemp56 => j_genericProfilesJPanelLayout%jm_createSequentialGroup_0()
        jtemp51 => jtemp52%jm_addPreferredGap_1(jstatic_N76753%f_RELATED)
        jtemp55 => jtemp56%jm_addComponent_4(this%f_genericProfilesJScrollPane, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp54 => jtemp55%jm_addPreferredGap_1(jstatic_N76894%f_RELATED)
        jtemp50 => j_genericProfilesJPanelLayout%jm_createParallelGroup_1(jstatic_N76674%f_LEADING)
        jtemp49 => jtemp50%jm_addGroup_1(jtemp51%jm_addComponent_1(this%f_deleteProfileJButton))
        jtemp48 => j_genericProfilesJPanelLayout%jm_createSequentialGroup_0()
        jtemp47 => jtemp48%jm_addGroup_1(jtemp49%jm_addGroup_1(jtemp54%jm_addComponent_4(this%f_jPanel1, GroupLayout_jstatic_DEFAULT_SIZE(), 119, Short_jstatic_MAX_VALUE())))
        jtemp46 => j_genericProfilesJPanelLayout%jm_createParallelGroup_1(jstatic_N76583%f_LEADING)
        call j_genericProfilesJPanelLayout%jm_setHorizontalGroup_1(jtemp46%jm_addGroup_1(jtemp47%jm_addContainerGap_0()))
        end associate
        associate (jstatic_N77022 => GroupLayout_jstatic_Alignment(), jstatic_N77120 => GroupLayout_jstatic_Alignment(), jstatic_N77174 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N77233 => GroupLayout_jstatic_Alignment())
        jtemp62 => j_genericProfilesJPanelLayout%jm_createParallelGroup_1(jstatic_N77120%f_BASELINE)
        jtemp61 => jtemp62%jm_addComponent_1(this%f_newProfileJButton)
        jtemp64 => j_genericProfilesJPanelLayout%jm_createParallelGroup_1(jstatic_N77233%f_LEADING)
        jtemp60 => j_genericProfilesJPanelLayout%jm_createSequentialGroup_0()
        jtemp63 => jtemp64%jm_addComponent_4(this%f_jPanel1, GroupLayout_jstatic_DEFAULT_SIZE(), 246, Short_jstatic_MAX_VALUE())
        jtemp59 => jtemp60%jm_addGroup_1(jtemp61%jm_addComponent_1(this%f_deleteProfileJButton))
        jtemp58 => jtemp59%jm_addPreferredGap_1(jstatic_N77174%f_RELATED)
        jtemp57 => j_genericProfilesJPanelLayout%jm_createParallelGroup_1(jstatic_N77022%f_LEADING)
        call j_genericProfilesJPanelLayout%jm_setVerticalGroup_1(jtemp57%jm_addGroup_1(jtemp58%jm_addGroup_1(jtemp63%jm_addComponent_4(this%f_genericProfilesJScrollPane, GroupLayout_jstatic_DEFAULT_SIZE(), 246, Short_jstatic_MAX_VALUE()))))
        end associate
        call this%f_genericJTabbedPane%jm_addTab_2('Profiles', this%f_genericProfilesJPanel)
        j_blankGenericProfileActionsJPanelLayout => GroupLayout_jnew_1(this%f_blankGenericProfileActionsJPanel)
        call this%f_blankGenericProfileActionsJPanel%jm_setLayout_1(j_blankGenericProfileActionsJPanelLayout)
        associate (jstatic_N77531 => GroupLayout_jstatic_Alignment())
        jtemp65 => j_blankGenericProfileActionsJPanelLayout%jm_createParallelGroup_1(jstatic_N77531%f_LEADING)
        call j_blankGenericProfileActionsJPanelLayout%jm_setHorizontalGroup_1(jtemp65%jm_addGap_3(0, 395, Short_jstatic_MAX_VALUE()))
        end associate
        associate (jstatic_N77632 => GroupLayout_jstatic_Alignment())
        jtemp66 => j_blankGenericProfileActionsJPanelLayout%jm_createParallelGroup_1(jstatic_N77632%f_LEADING)
        call j_blankGenericProfileActionsJPanelLayout%jm_setVerticalGroup_1(jtemp66%jm_addGap_3(0, 275, Short_jstatic_MAX_VALUE()))
        end associate
        call this%f_genericJTabbedPane%jm_addTab_2('Actions', this%f_blankGenericProfileActionsJPanel)
        call this%jm_add_1(this%f_genericJTabbedPane)
  end subroutine

  recursive subroutine GenericModuleConfigurationJPanel_jm_savedCaptureJRadio_d5fa4590(this, j_evt)
    class(GenericModuleConfigurationJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(GenericProfile), pointer :: jtemp67
    class(GenericProfile), pointer :: jtemp68
    class(GenericProfiles), pointer :: jtemp69
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (this%f_savedCaptureJRadioButton%jm_isSelected_0()) then
                call this%f_logUtil%jm_putF_3('Selected', this, 'savedCaptureJRadioButtonActionPerformed')
                jtemp67 => this%jm_getSelectedGenericProfile_0()
                call jtemp67%jm_add_1(GenericProfileDataWorkerType_jstatic_SAVED_CAPTURE())
                jtemp68 => this%jm_getSelectedGenericProfile_0()
                call jtemp68%jm_remove_1(GenericProfileDataWorkerType_jstatic_SCREEN_CAPTURE())
                call this%f_screenCaptureJRadioButton%jm_setSelected_1(.false.)
                jtemp69 => this%jm_getGenericProfiles_0()
                call jtemp69%jm_save_0()
            end if
  end subroutine

  recursive subroutine GenericModuleConfigurationJPanel_jm_screenCaptureJRadi_7b750249(this, j_evt)
    class(GenericModuleConfigurationJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(GenericProfile), pointer :: jtemp70
    class(GenericProfile), pointer :: jtemp71
    class(GenericProfiles), pointer :: jtemp72
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (this%f_screenCaptureJRadioButton%jm_isSelected_0()) then
                call this%f_logUtil%jm_putF_3('Selected', this, 'screenCaptureJRadioButtonActionPerformed')
                jtemp70 => this%jm_getSelectedGenericProfile_0()
                call jtemp70%jm_add_1(GenericProfileDataWorkerType_jstatic_SCREEN_CAPTURE())
                jtemp71 => this%jm_getSelectedGenericProfile_0()
                call jtemp71%jm_remove_1(GenericProfileDataWorkerType_jstatic_SAVED_CAPTURE())
                call this%f_savedCaptureJRadioButton%jm_setSelected_1(.false.)
                jtemp72 => this%jm_getGenericProfiles_0()
                call jtemp72%jm_save_0()
            end if
  end subroutine

  recursive subroutine GenericModuleConfigurationJPanel_jm_captureMotionAnaly_5bf0669d(this, j_evt)
    class(GenericModuleConfigurationJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(GenericProfile), pointer :: jtemp73
    class(GenericProfile), pointer :: jtemp74
    class(GenericProfiles), pointer :: jtemp75
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (this%f_captureMotionAnalysisJCheckBox%jm_isSelected_0()) then
                jtemp74 => this%jm_getSelectedGenericProfile_0()
                call jtemp74%jm_add_1(GenericProfileDataWorkerType_jstatic_MOTION())
            else
                jtemp73 => this%jm_getSelectedGenericProfile_0()
                call jtemp73%jm_remove_1(GenericProfileDataWorkerType_jstatic_MOTION())
            end if
            jtemp75 => this%jm_getGenericProfiles_0()
            call jtemp75%jm_save_0()
  end subroutine

  recursive subroutine GenericModuleConfigurationJPanel_jm_captureComparisonJ_83b93134(this, j_evt)
    class(GenericModuleConfigurationJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(GenericProfile), pointer :: jtemp76
    class(GenericProfile), pointer :: jtemp77
    class(GenericProfiles), pointer :: jtemp78
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (this%f_captureComparisonJCheckBox%jm_isSelected_0()) then
                jtemp77 => this%jm_getSelectedGenericProfile_0()
                call jtemp77%jm_add_1(GenericProfileDataWorkerType_jstatic_COMPARISON())
            else
                jtemp76 => this%jm_getSelectedGenericProfile_0()
                call jtemp76%jm_remove_1(GenericProfileDataWorkerType_jstatic_COMPARISON())
            end if
            jtemp78 => this%jm_getGenericProfiles_0()
            call jtemp78%jm_save_0()
  end subroutine

  recursive subroutine GenericModuleConfigurationJPanel_jm_updateProfileUI_1(this, j_profileNameString)
    class(GenericModuleConfigurationJPanel), target :: this
    character(len=*), intent(in) :: j_profileNameString
    class(GenericProfileActionsJPanel), pointer :: j_genericProfileActionsJPanel
    class(GroupLayout), pointer :: j_layout
    class(JPanel), pointer :: jtemp79
    class(GenericProfiles), pointer :: jtemp80
    class(GenericProfile), pointer :: jtemp81
    class(GenericProfile), pointer :: jtemp82
    class(JPanel), pointer :: jtemp83
    class(JObject), pointer :: jtemp84
    class(JObject), pointer :: jtemp85
    class(JObject), pointer :: jtemp86
    class(JObject), pointer :: jtemp87
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp79 => this%jm_getBlankGenericProfileActionsJPanel_0()
        call jtemp79%jm_removeAll_0()
        if (.true.) then
            j_genericProfileActionsJPanel => GenericProfileActionsJPanel_jnew_0()
            jtemp80 => this%jm_getGenericProfiles_0()
            call this%jm_setSelectedGenericProfile_1(jtemp80%jm_get_1(j_profileNameString))
            jtemp81 => this%jm_getSelectedGenericProfile_0()
            call jtemp81%jm_setGenericProfileActions_1(GenericProfileActions_jnew_2(j_genericProfileActionsJPanel, j_profileNameString))
            jtemp82 => this%jm_getSelectedGenericProfile_0()
            call j_genericProfileActionsJPanel%jm_setGenericProfileActions_1(jtemp82%jm_getGenericProfileActions_0())
            call j_genericProfileActionsJPanel%jm_selectFirstElement_0()
            jtemp83 => this%jm_getBlankGenericProfileActionsJPanel_0()
            j_layout => GroupLayout_jcast(jtemp83%jm_getLayout_0())
            associate (jstatic_N79568 => GroupLayout_jstatic_Alignment())
            jtemp85 => j_layout%jm_createParallelGroup_1(jstatic_N79568%f_LEADING)
            jtemp84 => jtemp85%jm_addGap_3(0, 395, Short_jstatic_MAX_VALUE())
            call j_layout%jm_setHorizontalGroup_1(jtemp84%jm_addComponent_4(j_genericProfileActionsJPanel, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
            end associate
            associate (jstatic_N79736 => GroupLayout_jstatic_Alignment())
            jtemp87 => j_layout%jm_createParallelGroup_1(jstatic_N79736%f_LEADING)
            jtemp86 => jtemp87%jm_addGap_3(0, 256, Short_jstatic_MAX_VALUE())
            call j_layout%jm_setVerticalGroup_1(jtemp86%jm_addComponent_4(j_genericProfileActionsJPanel, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
            end associate
            call this%jm_updateProfileOptions_0()
            call this%f_logUtil%jm_putF_3('Setting Configuration Profile JPanel', this, 'updateProfileUI')
        else
            call this%f_logUtil%jm_putF_3('Null Configuration Profile', this, 'updateProfileUI')
        end if
  end subroutine

  recursive subroutine GenericModuleConfigurationJPanel_jm_selectFirstElement_0(this)
    class(GenericModuleConfigurationJPanel), target :: this
    class(DefaultListModelHelper), pointer :: jtemp88
    class(GenericProfiles), pointer :: jtemp89
    class(JObject), pointer :: jtemp90
    class(JObject), pointer :: jtemp91
    class(JObject), pointer :: jtemp92
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp89 => this%jm_getGenericProfiles_0()
        jtemp88 => jtemp89%jm_getDefaultListModelHelper_0()
        call this%f_genericProfilesJList%jm_setModel_1(jtemp88%jm_getListModel_0())
        jtemp90 => this%f_genericProfilesJList%jm_getModel_0()
        if ((jtemp90%jm_getSize_0() > 0)) then
            jtemp91 => this%f_genericProfilesJList%jm_getModel_0()
            call this%f_genericProfilesJList%jm_setSelectedValue_2(jtemp91%jm_getElementAt_1(0), .true.)
            jtemp92 => this%f_genericProfilesJList%jm_getModel_0()
            call this%jm_updateProfileUI_1(JR_toString(jtemp92%jm_getElementAt_1(0)))
        end if
  end subroutine

  recursive subroutine GenericModuleConfigurationJPanel_jm_updateProfileOptions_0(this)
    class(GenericModuleConfigurationJPanel), target :: this
    class(GenericProfile), pointer :: j_genericProfile
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_size
    class(GenericProfileDataWorkerType), pointer :: j_genericProfileDataWorkerType
    integer(4) :: j_index
    class(GenericProfile), pointer :: jtemp93
    logical :: jsc_N81178
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'updateProfileOptions')
        j_genericProfile => this%jm_getSelectedGenericProfile_0()
        j_vector => j_genericProfile%jm_getGenericProfileDataWorkerTypeVector_0()
        call this%f_screenCaptureJRadioButton%jm_setSelected_1(.false.)
        call this%f_savedCaptureJRadioButton%jm_setSelected_1(.false.)
        call this%f_captureComparisonJCheckBox%jm_setSelected_1(.false.)
        call this%f_captureMotionAnalysisJCheckBox%jm_setSelected_1(.false.)
        j_size = j_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_genericProfileDataWorkerType => GenericProfileDataWorkerType_jcast(j_vector%jm_get_1(j_index))
            call this%f_logUtil%jm_putF_3(((j_genericProfile%jm_getName_0() // ' has GenericProfileDataWorkerType: ') // j_genericProfileDataWorkerType%jm_toString_0()), this, 'updateProfileOptions')
            if (JR_same(j_genericProfileDataWorkerType, GenericProfileDataWorkerType_jstatic_SCREEN_CAPTURE())) then
                call this%f_logUtil%jm_putF_3('Screen Capture Selected', this, 'updateProfileOptions')
                call this%f_screenCaptureJRadioButton%jm_setSelected_1(.true.)
            else if (JR_same(j_genericProfileDataWorkerType, GenericProfileDataWorkerType_jstatic_SAVED_CAPTURE())) then
                call this%f_logUtil%jm_putF_3('Saved Capture Selected', this, 'updateProfileOptions')
                call this%f_savedCaptureJRadioButton%jm_setSelected_1(.true.)
            else if (JR_same(j_genericProfileDataWorkerType, GenericProfileDataWorkerType_jstatic_COMPARISON())) then
                call this%f_logUtil%jm_putF_3('Checking Comparison Box', this, 'updateProfileOptions')
                call this%f_captureComparisonJCheckBox%jm_setSelected_1(.true.)
            else if (JR_same(j_genericProfileDataWorkerType, GenericProfileDataWorkerType_jstatic_MOTION())) then
                call this%f_logUtil%jm_putF_3('Checking Motion Box', this, 'updateProfileOptions')
                call this%f_captureMotionAnalysisJCheckBox%jm_setSelected_1(.true.)
            end if
            j_index = j_index + 1
        end do
        jsc_N81178 = (.not. this%f_screenCaptureJRadioButton%jm_isSelected_0())
        if (jsc_N81178) then
            jsc_N81178 = (.not. this%f_savedCaptureJRadioButton%jm_isSelected_0())
        end if
        if (jsc_N81178) then
            call this%f_screenCaptureJRadioButton%jm_setSelected_1(.true.)
            jtemp93 => this%jm_getSelectedGenericProfile_0()
            call jtemp93%jm_add_1(GenericProfileDataWorkerType_jstatic_SCREEN_CAPTURE())
        end if
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_END, this, 'updateProfileOptions')
  end subroutine

  recursive function GenericModuleConfigurationJPanel_jm_getBlankGenericPro_c75ac18e(this) result(jresult)
    class(GenericModuleConfigurationJPanel), target :: this
    class(JPanel), pointer :: jresult
        jresult => this%f_blankGenericProfileActionsJPanel
        return
  end function

  recursive subroutine GenericModuleConfigurationJPanel_jm_setBlankGenericPro_b338ab9b(this, j_blankGenericProfileActionsJPanel)
    class(GenericModuleConfigurationJPanel), target :: this
    class(JPanel), target, optional :: j_blankGenericProfileActionsJPanel
        this%f_blankGenericProfileActionsJPanel => j_blankGenericProfileActionsJPanel
  end subroutine

  recursive function GenericModuleConfigurationJPanel_jm_getGenericProfiles_0(this) result(jresult)
    class(GenericModuleConfigurationJPanel), target :: this
    class(GenericProfiles), pointer :: jresult
        jresult => this%f_genericProfiles
        return
  end function

  recursive subroutine GenericModuleConfigurationJPanel_jm_setGenericProfiles_1(this, j_genericProfiles)
    class(GenericModuleConfigurationJPanel), target :: this
    class(GenericProfiles), target, optional :: j_genericProfiles
        this%f_genericProfiles => j_genericProfiles
  end subroutine

  recursive function GenericModuleConfigurationJPanel_jm_getSelectedGenericProfile_0(this) result(jresult)
    class(GenericModuleConfigurationJPanel), target :: this
    class(GenericProfile), pointer :: jresult
        jresult => this%f_selectedGenericProfile
        return
  end function

  recursive subroutine GenericModuleConfigurationJPanel_jm_setSelectedGenericProfile_1(this, j_selectedGenericProfile)
    class(GenericModuleConfigurationJPanel), target :: this
    class(GenericProfile), target, optional :: j_selectedGenericProfile
        this%f_selectedGenericProfile => j_selectedGenericProfile
  end subroutine

  recursive subroutine GenericModuleConfigurationJPanel_jm_genericProfilesJLi_2a4486a6(this, j_evt)
    class(GenericModuleConfigurationJPanel), target :: this
    class(ListSelectionEvent), target, optional :: j_evt
    character(len=:), allocatable :: j_profileNameString
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_profileNameString = JR_toString(this%f_genericProfilesJList%jm_getSelectedValue_0())
            call this%jm_updateProfileUI_1(j_profileNameString)
  end subroutine

  recursive subroutine GenericModuleConfigurationJPanel_jm_deleteProfileJButt_0c1c03d4(this, j_evt)
    class(GenericModuleConfigurationJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    type(JRef), allocatable :: j_anyType(:)
    character(len=:), allocatable :: j_nextSelectedValueString
    integer(4) :: j_index
    class(GenericProfiles), pointer :: jtemp94
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_anyType = this%f_genericProfilesJList%jm_getSelectedValues_0()
            j_index = 0
            do while ((j_index < size(j_anyType, 1)))
                j_nextSelectedValueString = JR_toString(j_anyType((j_index) + 1)%v)
                jtemp94 => this%jm_getGenericProfiles_0()
                call jtemp94%jm_remove_1(j_nextSelectedValueString)
                j_index = j_index + 1
            end do
            call this%jm_selectFirstElement_0()
  end subroutine

  recursive subroutine GenericModuleConfigurationJPanel_jm_okNewProfileJButto_e21ff20f(this, j_evt)
    class(GenericModuleConfigurationJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    character(len=:), allocatable :: j_newProfileName
    class(GenericProfiles), pointer :: jtemp95
    class(DefaultListModelHelper), pointer :: jtemp96
    class(GenericProfiles), pointer :: jtemp97
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_newProfileName = this%f_newProfileNameJTextField%jm_getText_0()
            jtemp95 => this%jm_getGenericProfiles_0()
            call jtemp95%jm_add_1(j_newProfileName)
            jtemp97 => this%jm_getGenericProfiles_0()
            jtemp96 => jtemp97%jm_getDefaultListModelHelper_0()
            call this%f_genericProfilesJList%jm_setModel_1(jtemp96%jm_getListModel_0())
            call this%f_genericProfilesJList%jm_setSelectedValue_2(j_newProfileName, .true.)
            call this%f_newProfileJDialog%jm_setVisible_1(.false.)
            call this%jm_updateProfileUI_1(j_newProfileName)
  end subroutine

  recursive subroutine GenericModuleConfigurationJPanel_jm_newProfileJButtonA_676b3993(this, j_evt)
    class(GenericModuleConfigurationJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_newProfileJDialog%jm_setVisible_1(.true.)
  end subroutine
end module GenericModuleConfigurationJPanel_m

function GenericModuleConfigurationJPanel_jnew_0_jext() result(this)
  use GenericModuleConfigurationJPanel_m, only: JObject, GenericModuleConfigurationJPanel_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => GenericModuleConfigurationJPanel_jnew_0()
end function

