! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
! package org.allbinary.image.gui
module SpriteSplitterImageJPanel_m
  use JR_m
  use BufferedImage_m
  use RenderedImage_m
  use File_m
  use IOException_m
  use LogUtil_m
  use StringMaker_m
  use StringUtil_m
  use ImageProcessedVisitor_m
  use ImageProcessorInput_m
  use ImageStrings_m
  use SpriteSplitterUtil_m
  use CommonPhoneStrings_m
  use CommonSeps_m
  use CommonStrings_m
  use ActionEvent_m
  use ActionListener_m
  use Integer_m
  use Short_m
  use Thread_m
  use Graphics_m
  use Thread_m
  implicit none

  type, extends(JPanel) :: SpriteSplitterImageJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(CommonSeps), pointer :: f_commonSeps => null()
    class(ImageStrings), pointer :: f_imageStrings => null()
    class(ImageProcessorInput), pointer :: f_imageProcessorInput => null()
    class(BufferedImage), pointer :: f_result => null()
    class(JButton), pointer :: f_generateJButton => null()
    class(JTextField), pointer :: f_heightReductionTextField => null()
    class(JTextField), pointer :: f_increaseHeightTextField => null()
    class(JTextField), pointer :: f_increaseWidthTextField => null()
    class(JLabel), pointer :: f_jLabel1 => null()
    class(JLabel), pointer :: f_jLabel2 => null()
    class(JLabel), pointer :: f_jLabel3 => null()
    class(JLabel), pointer :: f_jLabel4 => null()
    class(JLabel), pointer :: f_jLabel5 => null()
    class(JLabel), pointer :: f_jLabel6 => null()
    class(JLabel), pointer :: f_jLabel7 => null()
    class(JLabel), pointer :: f_jLabel8 => null()
    class(JPanel), pointer :: f_jPanel1 => null()
    class(JPanel), pointer :: f_jPanel2 => null()
    class(JComboBox), pointer :: f_spriteTypeJComboBox => null()
    class(JComboBox), pointer :: f_totalAnimationsJComboBox => null()
    class(JComboBox), pointer :: f_totalFramesJComboBox => null()
    class(JTextField), pointer :: f_widthReductionTextField => null()
    class(JCheckBox), pointer :: f_writeOverOriginalJCheckBox => null()
  contains
    procedure :: jm_process_0 => SpriteSplitterImageJPanel_jm_process_0
    procedure :: jm_initComponents_0 => SpriteSplitterImageJPanel_jm_initComponents_0
    procedure :: jm_writeOverOriginalJCheckBoxActionPerformed_1 => SpriteSplitterImageJPanel_jm_writeOverOriginalJCheckBo_35cf398d
    procedure :: jm_generateJButtonActionPerformed_1 => SpriteSplitterImageJPanel_jm_generateJButtonActionPerformed_1
    procedure :: jm_spriteTypeJComboBoxActionPerformed_1 => SpriteSplitterImageJPanel_jm_spriteTypeJComboBoxAction_b3a954fa
    procedure :: jm_totalAnimationsJComboBoxActionPerformed_1 => SpriteSplitterImageJPanel_jm_totalAnimationsJComboBoxA_aec89462
    procedure :: jm_totalFramesJComboBoxActionPerformed_1 => SpriteSplitterImageJPanel_jm_totalFramesJComboBoxActio_e357fbd9
    procedure :: jm_widthReductionTextFieldActionPerformed_1 => SpriteSplitterImageJPanel_jm_widthReductionTextFieldAc_ae4c5102
    procedure :: jm_increaseWidthTextFieldActionPerformed_1 => SpriteSplitterImageJPanel_jm_increaseWidthTextFieldAct_27408d4d
    procedure :: jm_getImageProcessorInput_0 => SpriteSplitterImageJPanel_jm_getImageProcessorInput_0
    procedure :: jm_setImageProcessorInput_1 => SpriteSplitterImageJPanel_jm_setImageProcessorInput_1
    procedure :: jm_visit_3 => SpriteSplitterImageJPanel_jm_visit_3
  end type

  ! SpriteSplitterImageJPanel used as a ImageProcessedVisitor
  type, extends(ImageProcessedVisitor) :: SpriteSplitterImageJPanel_jas_ImageProcessedVisitor
    class(SpriteSplitterImageJPanel), pointer :: jtarget => null()
  contains
    procedure :: jm_visit_3 => SpriteSplitterImageJPanel_jas_ImageProcessedVisitor_jm_visit_3
  end type


contains

  function SpriteSplitterImageJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SpriteSplitterImageJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SpriteSplitterImageJPanel)
      jresult => object
    class is (SpriteSplitterImageJPanel_jas_ImageProcessedVisitor)
      jresult => object%jtarget
    end select
  end function

  function SpriteSplitterImageJPanel_jas_ImageProcessedVisitor_jnew(object) result(jresult)
    class(SpriteSplitterImageJPanel), target :: object
    class(SpriteSplitterImageJPanel_jas_ImageProcessedVisitor), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'SpriteSplitterImageJPanel'
    jresult%jtarget => object
  end function

  recursive subroutine SpriteSplitterImageJPanel_jas_ImageProcessedVisitor_jm_visit_3(this, j_generatedBufferedImage, j_nameEnding, j_index)
    class(SpriteSplitterImageJPanel_jas_ImageProcessedVisitor), target :: this
    class(BufferedImage), target, optional :: j_generatedBufferedImage
    character(len=*), intent(in) :: j_nameEnding
    integer(4), value :: j_index
    call this%jtarget%jm_visit_3(j_generatedBufferedImage, j_nameEnding, j_index)
  end subroutine

  recursive function SpriteSplitterImageJPanel_jnew_1(j_imageProcessorInput) result(this)
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    class(SpriteSplitterImageJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'SpriteSplitterImageJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    this%f_imageStrings => ImageStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
        continue ! super()
        call this%jm_initComponents_0()
        this%f_imageProcessorInput => j_imageProcessorInput
  end function

  recursive subroutine SpriteSplitterImageJPanel_jm_process_0(this)
    class(SpriteSplitterImageJPanel), target :: this
    class(LogUtil), pointer :: j_logUtil
    class(SpriteSplitterUtil), pointer :: j_spriteSplitterUtil
    character(len=:), allocatable :: j_spriteType
    integer(4) :: j_totalFrames
    integer(4) :: j_totalAnimations
    integer(4) :: j_widthReduction
    integer(4) :: j_heightReduction
    integer(4) :: j_increaseWidth
    integer(4) :: j_increaseHeight
    class(Thread), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => Thread_jnew_0()
        call jtemp1%jm_start_0()
  end subroutine

  recursive subroutine SpriteSplitterImageJPanel_jm_initComponents_0(this)
    class(SpriteSplitterImageJPanel), target :: this
    integer(4) :: j_size
    type(JString), allocatable :: j_animationStringArray2(:)
    integer(4) :: j_index
    type(JString), allocatable :: j_animationStringArray(:)
    class(GroupLayout), pointer :: j_jPanel1Layout
    class(GroupLayout), pointer :: j_jPanel2Layout
    class(GroupLayout), pointer :: j_layout
    class(SpriteSplitterUtil), pointer :: jtemp2
    class(SpriteSplitterUtil), pointer :: jtemp3
    class(SpriteSplitterUtil), pointer :: jtemp4
    class(CommonPhoneStrings), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
    class(JObject), pointer :: jtemp11
    class(CommonPhoneStrings), pointer :: jtemp12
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
    class(CommonPhoneStrings), pointer :: jtemp36
    class(CommonPhoneStrings), pointer :: jtemp37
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
    class(JObject), pointer :: jtemp67
    class(JObject), pointer :: jtemp68
    class(JObject), pointer :: jtemp69
    class(JObject), pointer :: jtemp70
    class(JObject), pointer :: jtemp71
    class(JObject), pointer :: jtemp72
    class(JObject), pointer :: jtemp73
    class(JObject), pointer :: jtemp74
    class(JObject), pointer :: jtemp75
    class(JObject), pointer :: jtemp76
    class(JObject), pointer :: jtemp77
    class(JObject), pointer :: jtemp78
    class(JObject), pointer :: jtemp79
    class(JObject), pointer :: jtemp80
    class(JObject), pointer :: jtemp81
    class(JObject), pointer :: jtemp82
    class(JObject), pointer :: jtemp83
    class(JObject), pointer :: jtemp84
    class(JObject), pointer :: jtemp85
    class(JObject), pointer :: jtemp86
    class(JObject), pointer :: jtemp87
    class(JObject), pointer :: jtemp88
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_writeOverOriginalJCheckBox => JCheckBox_jnew_0()
        this%f_widthReductionTextField => JTextField_jnew_0()
        this%f_jLabel5 => JLabel_jnew_0()
        this%f_jPanel1 => JPanel_jnew_0()
        this%f_jLabel4 => JLabel_jnew_0()
        this%f_jLabel6 => JLabel_jnew_0()
        this%f_heightReductionTextField => JTextField_jnew_0()
        this%f_generateJButton => JButton_jnew_0()
        this%f_jPanel2 => JPanel_jnew_0()
        this%f_jLabel1 => JLabel_jnew_0()
        this%f_totalFramesJComboBox => JComboBox_jnew_0()
        j_size = 70
        j_animationStringArray2 = JR_newStringArray((j_size - 1))
        j_index = 1
        do while ((j_index < j_size))
            j_animationStringArray2(((j_index - 1)) + 1)%v = JR_intString(j_index)
            j_index = j_index + 1
        end do
        call this%f_totalFramesJComboBox%jm_setModel_1(DefaultComboBoxModel_jnew_1(j_animationStringArray2))
        this%f_jLabel2 => JLabel_jnew_0()
        this%f_totalAnimationsJComboBox => JComboBox_jnew_0()
        j_animationStringArray = JR_newStringArray((j_size - 1))
        j_index = 1
        do while ((j_index < j_size))
            j_animationStringArray(((j_index - 1)) + 1)%v = JR_intString(j_index)
            j_index = j_index + 1
        end do
        call this%f_totalAnimationsJComboBox%jm_setModel_1(DefaultComboBoxModel_jnew_1(j_animationStringArray))
        this%f_jLabel3 => JLabel_jnew_0()
        this%f_spriteTypeJComboBox => JComboBox_jnew_0()
        jtemp2 => SpriteSplitterUtil_jm_getInstance_0()
        jtemp3 => SpriteSplitterUtil_jm_getInstance_0()
        jtemp4 => SpriteSplitterUtil_jm_getInstance_0()
        call this%f_spriteTypeJComboBox%jm_setModel_1(DefaultComboBoxModel_jnew_1([JString :: JString(jtemp2%f_DIRECTIONAL_ANIMATIONS), JString(jtemp3%f_HORIZONTAL_ANIMATIONS), JString(jtemp4%f_HORIZONTAL_SPRITE)]))
        this%f_jLabel7 => JLabel_jnew_0()
        this%f_increaseWidthTextField => JTextField_jnew_0()
        this%f_jLabel8 => JLabel_jnew_0()
        this%f_increaseHeightTextField => JTextField_jnew_0()
        call this%f_writeOverOriginalJCheckBox%jm_setText_1('Write Over Original')
        call this%f_writeOverOriginalJCheckBox%jm_addActionListener_1(ActionListener_jnew_0())
        jtemp5 => CommonPhoneStrings_jm_getInstance_0()
        call this%f_widthReductionTextField%jm_setText_1(jtemp5%f_ZERO)
        call this%f_widthReductionTextField%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel5%jm_setText_1('Less Width:')
        call this%f_jLabel4%jm_setText_1('Results:')
        j_jPanel1Layout => GroupLayout_jnew_1(this%f_jPanel1)
        call this%f_jPanel1%jm_setLayout_1(j_jPanel1Layout)
        associate (jstatic_N74644 => GroupLayout_jstatic_Alignment())
        jtemp8 => j_jPanel1Layout%jm_createSequentialGroup_0()
        jtemp7 => jtemp8%jm_addComponent_1(this%f_jLabel4)
        jtemp6 => j_jPanel1Layout%jm_createParallelGroup_1(jstatic_N74644%f_LEADING)
        call j_jPanel1Layout%jm_setHorizontalGroup_1(jtemp6%jm_addGroup_1(jtemp7%jm_addGap_3(0, 0, Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstatic_N74791 => GroupLayout_jstatic_Alignment())
        jtemp11 => j_jPanel1Layout%jm_createSequentialGroup_0()
        jtemp10 => jtemp11%jm_addComponent_1(this%f_jLabel4)
        jtemp9 => j_jPanel1Layout%jm_createParallelGroup_1(jstatic_N74791%f_LEADING)
        call j_jPanel1Layout%jm_setVerticalGroup_1(jtemp9%jm_addGroup_1(jtemp10%jm_addGap_3(0, 184, Short_jstatic_MAX_VALUE())))
        end associate
        call this%f_jLabel6%jm_setText_1('Less Height:')
        jtemp12 => CommonPhoneStrings_jm_getInstance_0()
        call this%f_heightReductionTextField%jm_setText_1(jtemp12%f_ZERO)
        call this%f_generateJButton%jm_setText_1('Generate')
        call this%f_generateJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel1%jm_setText_1('Row Total:')
        call this%f_totalFramesJComboBox%jm_setSelectedIndex_1(1)
        call this%f_totalFramesJComboBox%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel2%jm_setText_1('Column Total :')
        call this%f_totalAnimationsJComboBox%jm_setSelectedIndex_1(3)
        call this%f_totalAnimationsJComboBox%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel3%jm_setText_1('Type:')
        call this%f_spriteTypeJComboBox%jm_addActionListener_1(ActionListener_jnew_0())
        j_jPanel2Layout => GroupLayout_jnew_1(this%f_jPanel2)
        call this%f_jPanel2%jm_setLayout_1(j_jPanel2Layout)
        associate (jstatic_N75721 => GroupLayout_jstatic_Alignment(), jstatic_N75749 => GroupLayout_jstatic_Alignment(), jstatic_N75895 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N75971 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76011 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76087 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N76127 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp26 => j_jPanel2Layout%jm_createSequentialGroup_0()
        jtemp25 => jtemp26%jm_addContainerGap_0()
        jtemp24 => jtemp25%jm_addComponent_1(this%f_jLabel1)
        jtemp23 => jtemp24%jm_addPreferredGap_1(jstatic_N75895%f_RELATED)
        jtemp22 => jtemp23%jm_addComponent_4(this%f_totalFramesJComboBox, GroupLayout_jstatic_PREFERRED_SIZE(), 48, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp21 => jtemp22%jm_addPreferredGap_1(jstatic_N75971%f_RELATED)
        jtemp20 => jtemp21%jm_addComponent_1(this%f_jLabel2)
        jtemp19 => jtemp20%jm_addPreferredGap_1(jstatic_N76011%f_RELATED)
        jtemp18 => jtemp19%jm_addComponent_4(this%f_totalAnimationsJComboBox, GroupLayout_jstatic_PREFERRED_SIZE(), 39, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp17 => jtemp18%jm_addPreferredGap_1(jstatic_N76087%f_RELATED)
        jtemp16 => jtemp17%jm_addComponent_1(this%f_jLabel3)
        jtemp15 => jtemp16%jm_addPreferredGap_1(jstatic_N76127%f_RELATED)
        jtemp14 => jtemp15%jm_addComponent_4(this%f_spriteTypeJComboBox, GroupLayout_jstatic_PREFERRED_SIZE(), 172, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp13 => j_jPanel2Layout%jm_createParallelGroup_1(jstatic_N75721%f_LEADING)
        call j_jPanel2Layout%jm_setHorizontalGroup_1(jtemp13%jm_addGroup_2(jstatic_N75749%f_TRAILING, jtemp14%jm_addContainerGap_2(GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstatic_N76286 => GroupLayout_jstatic_Alignment(), jstatic_N76441 => GroupLayout_jstatic_Alignment())
        jtemp35 => j_jPanel2Layout%jm_createParallelGroup_1(jstatic_N76441%f_BASELINE)
        jtemp34 => jtemp35%jm_addComponent_1(this%f_jLabel1)
        jtemp33 => jtemp34%jm_addComponent_4(this%f_totalFramesJComboBox, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp32 => jtemp33%jm_addComponent_1(this%f_jLabel2)
        jtemp31 => jtemp32%jm_addComponent_4(this%f_totalAnimationsJComboBox, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp30 => jtemp31%jm_addComponent_1(this%f_jLabel3)
        jtemp29 => j_jPanel2Layout%jm_createSequentialGroup_0()
        jtemp28 => jtemp29%jm_addContainerGap_2(GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())
        jtemp27 => j_jPanel2Layout%jm_createParallelGroup_1(jstatic_N76286%f_LEADING)
        call j_jPanel2Layout%jm_setVerticalGroup_1(jtemp27%jm_addGroup_1(jtemp28%jm_addGroup_1(jtemp30%jm_addComponent_4(this%f_spriteTypeJComboBox, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))))
        end associate
        call this%f_jLabel7%jm_setText_1('More Width:')
        jtemp36 => CommonPhoneStrings_jm_getInstance_0()
        call this%f_increaseWidthTextField%jm_setText_1(jtemp36%f_ZERO)
        call this%f_increaseWidthTextField%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel8%jm_setText_1('More Height:')
        jtemp37 => CommonPhoneStrings_jm_getInstance_0()
        call this%f_increaseHeightTextField%jm_setText_1(jtemp37%f_ZERO)
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        associate (jstatic_N77081 => GroupLayout_jstatic_Alignment(), jstatic_N77278 => GroupLayout_jstatic_Alignment(), jstatic_N77429 => GroupLayout_jstatic_Alignment(), jstatic_N77508 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N77685 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N77761 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N77801 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N77877 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N77917 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N77993 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N78033 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp68 => j_layout%jm_createSequentialGroup_0()
        jtemp67 => jtemp68%jm_addComponent_1(this%f_jLabel5)
        jtemp66 => jtemp67%jm_addPreferredGap_1(jstatic_N77685%f_RELATED)
        jtemp65 => jtemp66%jm_addComponent_4(this%f_widthReductionTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 41, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp64 => jtemp65%jm_addPreferredGap_1(jstatic_N77761%f_RELATED)
        jtemp63 => jtemp64%jm_addComponent_1(this%f_jLabel6)
        jtemp62 => jtemp63%jm_addPreferredGap_1(jstatic_N77801%f_RELATED)
        jtemp61 => jtemp62%jm_addComponent_4(this%f_heightReductionTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 46, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp60 => jtemp61%jm_addPreferredGap_1(jstatic_N77877%f_RELATED)
        jtemp59 => jtemp60%jm_addComponent_1(this%f_jLabel7)
        jtemp58 => jtemp59%jm_addPreferredGap_1(jstatic_N77917%f_RELATED)
        jtemp53 => j_layout%jm_createSequentialGroup_0()
        jtemp57 => jtemp58%jm_addComponent_4(this%f_increaseWidthTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 41, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp52 => jtemp53%jm_addComponent_1(this%f_writeOverOriginalJCheckBox)
        jtemp56 => jtemp57%jm_addPreferredGap_1(jstatic_N77993%f_RELATED)
        jtemp51 => jtemp52%jm_addPreferredGap_1(jstatic_N77508%f_RELATED)
        jtemp55 => jtemp56%jm_addComponent_1(this%f_jLabel8)
        jtemp54 => jtemp55%jm_addPreferredGap_1(jstatic_N78033%f_RELATED)
        jtemp50 => j_layout%jm_createParallelGroup_1(jstatic_N77429%f_LEADING)
        jtemp49 => jtemp50%jm_addGroup_1(jtemp51%jm_addComponent_1(this%f_generateJButton))
        jtemp48 => j_layout%jm_createSequentialGroup_0()
        jtemp47 => jtemp48%jm_addGroup_1(jtemp49%jm_addGroup_1(jtemp54%jm_addComponent_4(this%f_increaseHeightTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 46, GroupLayout_jstatic_PREFERRED_SIZE())))
        jtemp46 => j_layout%jm_createParallelGroup_1(jstatic_N77278%f_LEADING)
        jtemp45 => jtemp46%jm_addComponent_4(this%f_jPanel1, GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())
        jtemp41 => j_layout%jm_createSequentialGroup_0()
        jtemp44 => j_layout%jm_createSequentialGroup_0()
        jtemp40 => jtemp41%jm_addComponent_4(this%f_jPanel2, GroupLayout_jstatic_PREFERRED_SIZE(), 415, Short_jstatic_MAX_VALUE())
        jtemp43 => jtemp44%jm_addContainerGap_0()
        jtemp42 => jtemp43%jm_addGroup_1(jtemp45%jm_addGroup_1(jtemp47%jm_addGap_3(0, 0, Short_jstatic_MAX_VALUE())))
        jtemp39 => j_layout%jm_createParallelGroup_1(jstatic_N77081%f_LEADING)
        jtemp38 => jtemp39%jm_addGroup_1(jtemp40%jm_addGap_3(78, 78, 78))
        call j_layout%jm_setHorizontalGroup_1(jtemp38%jm_addGroup_1(jtemp42%jm_addContainerGap_0()))
        end associate
        associate (jstatic_N78193 => GroupLayout_jstatic_Alignment(), jstatic_N78348 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N78407 => GroupLayout_jstatic_Alignment(), jstatic_N78480 => GroupLayout_jstatic_Alignment(), jstatic_N78687 => GroupLayout_jstatic_Alignment(), jstatic_N78851 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N78910 => GroupLayout_jstatic_Alignment(), jstatic_N78964 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp82 => j_layout%jm_createParallelGroup_1(jstatic_N78480%f_BASELINE)
        jtemp81 => jtemp82%jm_addComponent_1(this%f_jLabel7)
        jtemp86 => j_layout%jm_createParallelGroup_1(jstatic_N78687%f_BASELINE)
        jtemp80 => jtemp81%jm_addComponent_4(this%f_increaseWidthTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 22, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp85 => jtemp86%jm_addComponent_1(this%f_jLabel5)
        jtemp79 => jtemp80%jm_addComponent_1(this%f_jLabel8)
        jtemp84 => jtemp85%jm_addComponent_4(this%f_widthReductionTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 22, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp83 => jtemp84%jm_addComponent_1(this%f_jLabel6)
        jtemp78 => j_layout%jm_createParallelGroup_1(jstatic_N78407%f_LEADING)
        jtemp76 => j_layout%jm_createSequentialGroup_0()
        jtemp77 => jtemp78%jm_addGroup_1(jtemp79%jm_addComponent_4(this%f_increaseHeightTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
        jtemp75 => jtemp76%jm_addComponent_4(this%f_jPanel2, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp88 => j_layout%jm_createParallelGroup_1(jstatic_N78910%f_BASELINE)
        jtemp74 => jtemp75%jm_addPreferredGap_1(jstatic_N78348%f_RELATED)
        jtemp87 => jtemp88%jm_addComponent_1(this%f_writeOverOriginalJCheckBox)
        jtemp73 => jtemp74%jm_addGroup_1(jtemp77%jm_addGroup_1(jtemp83%jm_addComponent_4(this%f_heightReductionTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())))
        jtemp72 => jtemp73%jm_addPreferredGap_1(jstatic_N78851%f_RELATED)
        jtemp71 => jtemp72%jm_addGroup_1(jtemp87%jm_addComponent_1(this%f_generateJButton))
        jtemp70 => jtemp71%jm_addPreferredGap_1(jstatic_N78964%f_RELATED)
        jtemp69 => j_layout%jm_createParallelGroup_1(jstatic_N78193%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp69%jm_addGroup_1(jtemp70%jm_addComponent_4(this%f_jPanel1, GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())))
        end associate
  end subroutine

  recursive subroutine SpriteSplitterImageJPanel_jm_writeOverOriginalJCheckBo_35cf398d(this, j_evt)
    class(SpriteSplitterImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine SpriteSplitterImageJPanel_jm_generateJButtonActionPerformed_1(this, j_evt)
    class(SpriteSplitterImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_process_0()
  end subroutine

  recursive subroutine SpriteSplitterImageJPanel_jm_spriteTypeJComboBoxAction_b3a954fa(this, j_evt)
    class(SpriteSplitterImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(SpriteSplitterUtil), pointer :: j_spriteSplitterUtil
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_spriteSplitterUtil => SpriteSplitterUtil_jm_getInstance_0()
        call this%f_jLabel1%jm_setText_1(j_spriteSplitterUtil%f_ANIMATIONS_LABELS((this%f_spriteTypeJComboBox%jm_getSelectedIndex_0()) + 1)%v)
        call this%f_jLabel2%jm_setText_1(j_spriteSplitterUtil%f_ANIMATIONS_LABELS(((this%f_spriteTypeJComboBox%jm_getSelectedIndex_0() + 1)) + 1)%v)
  end subroutine

  recursive subroutine SpriteSplitterImageJPanel_jm_totalAnimationsJComboBoxA_aec89462(this, j_evt)
    class(SpriteSplitterImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine SpriteSplitterImageJPanel_jm_totalFramesJComboBoxActio_e357fbd9(this, j_evt)
    class(SpriteSplitterImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine SpriteSplitterImageJPanel_jm_widthReductionTextFieldAc_ae4c5102(this, j_evt)
    class(SpriteSplitterImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive subroutine SpriteSplitterImageJPanel_jm_increaseWidthTextFieldAct_27408d4d(this, j_evt)
    class(SpriteSplitterImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive function SpriteSplitterImageJPanel_jm_getImageProcessorInput_0(this) result(jresult)
    class(SpriteSplitterImageJPanel), target :: this
    class(ImageProcessorInput), pointer :: jresult
        jresult => this%f_imageProcessorInput
        return
  end function

  recursive subroutine SpriteSplitterImageJPanel_jm_setImageProcessorInput_1(this, j_imageProcessorInput)
    class(SpriteSplitterImageJPanel), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
        this%f_imageProcessorInput => j_imageProcessorInput
  end subroutine

  recursive subroutine SpriteSplitterImageJPanel_jm_visit_3(this, j_generatedBufferedImage, j_name, j_index)
    class(SpriteSplitterImageJPanel), target :: this
    class(BufferedImage), target, optional :: j_generatedBufferedImage
    character(len=*), intent(in) :: j_name
    integer(4), value :: j_index
    class(File), pointer :: j_file
    character(len=:), allocatable :: j_filePath
    integer(4) :: j_extensionIndex
    logical :: j_isWritten
    class(JObject), pointer :: jtemp89
    class(StringMaker), pointer :: jtemp90
    class(StringMaker), pointer :: jtemp91
    class(StringMaker), pointer :: jtemp92
    class(StringMaker), pointer :: jtemp93
    class(StringMaker), pointer :: jtemp94
    class(StringMaker), pointer :: jtemp95
    class(StringMaker), pointer :: jtemp96
    class(StringMaker), pointer :: jtemp97
    class(StringMaker), pointer :: jtemp98
    class(StringMaker), pointer :: jtemp99
    class(StringUtil), pointer :: jtemp100
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_VISIT, this, this%f_commonStrings%f_VISIT)
        this%f_result => j_generatedBufferedImage
        jtemp89 => this%jm_getParent_0()
        call jtemp89%jm_repaint_0()
        associate (jstaticref1 => this%f_imageProcessorInput%jm_getFiles_0())
        j_file => jstaticref1((j_index) + 1)
        end associate
        if ((.not. this%f_writeOverOriginalJCheckBox%jm_isSelected_0())) then
            j_filePath = j_file%jm_getAbsolutePath_0()
            j_extensionIndex = JR_indexOf(j_filePath, this%f_imageStrings%f_PNG_EXTENSION)
            jtemp94 => StringMaker_jnew_0()
            jtemp93 => jtemp94%jm_append_1(JR_substring(j_filePath, 0, j_extensionIndex))
            jtemp92 => jtemp93%jm_append_1(this%f_commonSeps%f_UNDERSCORE)
            jtemp91 => jtemp92%jm_append_1(j_name)
            jtemp90 => jtemp91%jm_append_1(this%f_imageStrings%f_PNG_EXTENSION)
            j_filePath = jtemp90%jm_toString_0()
            j_file => File_jnew_1(j_filePath)
        end if
        j_isWritten = ImageIO_jm_write_3(RenderedImage_jcast(this%f_result), this%f_imageStrings%f_PNG, j_file)
        jtemp100 => StringUtil_jm_getInstance_0()
        jtemp99 => StringMaker_jnew_0()
        jtemp98 => jtemp99%jm_append_1('File: ')
        jtemp97 => jtemp98%jm_append_1(jtemp100%jm_toString_1(j_file))
        jtemp96 => jtemp97%jm_append_1(' Wrote: ')
        jtemp95 => jtemp96%jm_appendboolean_1(j_isWritten)
        call this%f_logUtil%jm_putF_3(jtemp95%jm_toString_0(), this, this%f_commonStrings%f_RUN)
  end subroutine
end module SpriteSplitterImageJPanel_m

