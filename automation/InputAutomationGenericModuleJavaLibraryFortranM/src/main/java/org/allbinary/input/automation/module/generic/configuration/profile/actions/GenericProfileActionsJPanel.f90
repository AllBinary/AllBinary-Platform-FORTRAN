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
! package org.allbinary.input.automation.module.generic.configuration.profile.actions
module GenericProfileActionsJPanel_m
  use JR_m
  use DefaultListModelHelper_m
  use LogUtil_m
  use CommonStrings_m
  use Dimension_m
  use ActionEvent_m
  use ActionListener_m
  use Short_m
  use GenericProfileActions_m
  use GenericProfileActionJPanel_m
  use GenericProfileAction_m
  implicit none

  type, extends(JPanel) :: GenericProfileActionsJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(GenericProfileActions), pointer :: f_genericProfileActions => null()
    class(GenericProfileActionJPanel), pointer :: f_genericProfileActionJPanel => null()
    class(JPanel), pointer :: f_blankGenericProfileActionJPanel => null()
    class(JButton), pointer :: f_deleteActionJButton => null()
    class(JList), pointer :: f_genericProfileActionsJList => null()
    class(JPanel), pointer :: f_genericProfileActionsJPanel => null()
    class(JScrollPane), pointer :: f_genericProfileActionsJScrollPane => null()
    class(JButton), pointer :: f_newActionJButton => null()
    class(JDialog), pointer :: f_newProfileActionJDialog => null()
    class(JLabel), pointer :: f_newProfileActionJLabel => null()
    class(JTextField), pointer :: f_newProfileActionJTextField => null()
    class(JButton), pointer :: f_okNewProfileActionJButton => null()
    class(JButton), pointer :: f_saveJButton => null()
  contains
    procedure :: jm_initComponents_0 => GenericProfileActionsJPanel_jm_initComponents_0
    procedure :: jm_setModel_0 => GenericProfileActionsJPanel_jm_setModel_0
    procedure :: jm_saveJButtonActionPerformed_1 => GenericProfileActionsJPanel_jm_saveJButtonActionPerformed_1
    procedure :: jm_updateProfileActionUI_1 => GenericProfileActionsJPanel_jm_updateProfileActionUI_1
    procedure :: jm_genericProfileActionsJListValueChanged_1 => GenericProfileActionsJPanel_jm_genericProfileActionsJL_6dcfccf4
    procedure :: jm_okNewProfileActionJButtonActionPerformed_1 => GenericProfileActionsJPanel_jm_okNewProfileActionJButt_d45f051d
    procedure :: jm_deleteActionJButtonActionPerformed_1 => GenericProfileActionsJPanel_jm_deleteActionJButtonActi_04606ae3
    procedure :: jm_selectFirstElement_0 => GenericProfileActionsJPanel_jm_selectFirstElement_0
    procedure :: jm_getGenericProfileActionJPanel_0 => GenericProfileActionsJPanel_jm_getGenericProfileActionJPanel_0
    procedure :: jm_setGenericProfileActionJPanel_1 => GenericProfileActionsJPanel_jm_setGenericProfileActionJPanel_1
    procedure :: jm_getGenericProfileActions_0 => GenericProfileActionsJPanel_jm_getGenericProfileActions_0
    procedure :: jm_setGenericProfileActions_1 => GenericProfileActionsJPanel_jm_setGenericProfileActions_1
    procedure :: jm_newActionJButtonActionPerformed_1 => GenericProfileActionsJPanel_jm_newActionJButtonActionP_fca4dc54
  end type


contains

  function GenericProfileActionsJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfileActionsJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfileActionsJPanel)
      jresult => object
    end select
  end function

  recursive function GenericProfileActionsJPanel_jnew_0() result(this)
    class(GenericProfileActionsJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericProfileActionsJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    
        call this%jm_initComponents_0()
  end function

  recursive subroutine GenericProfileActionsJPanel_jm_initComponents_0(this)
    class(GenericProfileActionsJPanel), target :: this
    class(GroupLayout), pointer :: j_newProfileActionJDialogLayout
    class(GroupLayout), pointer :: j_blankGenericProfileActionJPanelLayout
    class(GroupLayout), pointer :: j_genericProfileActionsJPanelLayout
    class(GroupLayout), pointer :: j_layout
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
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_newProfileActionJDialog => JDialog_jnew_0()
        this%f_newProfileActionJLabel => JLabel_jnew_0()
        this%f_okNewProfileActionJButton => JButton_jnew_0()
        this%f_newProfileActionJTextField => JTextField_jnew_0()
        this%f_genericProfileActionsJPanel => JPanel_jnew_0()
        this%f_genericProfileActionsJScrollPane => JScrollPane_jnew_0()
        this%f_genericProfileActionsJList => JList_jnew_0()
        this%f_newActionJButton => JButton_jnew_0()
        this%f_deleteActionJButton => JButton_jnew_0()
        this%f_saveJButton => JButton_jnew_0()
        this%f_blankGenericProfileActionJPanel => JPanel_jnew_0()
        call this%f_newProfileActionJDialog%jm_setMinimumSize_1(Dimension_jnew_2(250, 150))
        call this%f_newProfileActionJDialog%jm_setResizable_1(.false.)
        call this%f_newProfileActionJLabel%jm_setText_1('New Action Name')
        call this%f_okNewProfileActionJButton%jm_setText_1('Ok')
        call this%f_okNewProfileActionJButton%jm_addActionListener_1(ActionListener_jnew_0())
        j_newProfileActionJDialogLayout => GroupLayout_jnew_1(this%f_newProfileActionJDialog%jm_getContentPane_0())
        jtemp1 => this%f_newProfileActionJDialog%jm_getContentPane_0()
        call jtemp1%jm_setLayout_1(j_newProfileActionJDialogLayout)
        associate (jstatic_N71014 => GroupLayout_jstatic_Alignment(), jstatic_N71112 => GroupLayout_jstatic_Alignment())
        jtemp9 => j_newProfileActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp8 => jtemp9%jm_addGap_3(93, 93, 93)
        jtemp11 => j_newProfileActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp10 => jtemp11%jm_addGap_3(75, 75, 75)
        jtemp13 => j_newProfileActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp7 => j_newProfileActionJDialogLayout%jm_createParallelGroup_1(jstatic_N71112%f_LEADING)
        jtemp12 => jtemp13%jm_addGap_3(29, 29, 29)
        jtemp6 => jtemp7%jm_addGroup_1(jtemp8%jm_addComponent_1(this%f_okNewProfileActionJButton))
        jtemp5 => jtemp6%jm_addGroup_1(jtemp10%jm_addComponent_1(this%f_newProfileActionJLabel))
        jtemp4 => j_newProfileActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp3 => jtemp4%jm_addGroup_1(jtemp5%jm_addGroup_1(jtemp12%jm_addComponent_4(this%f_newProfileActionJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), 178, GroupLayout_jstatic_PREFERRED_SIZE())))
        jtemp2 => j_newProfileActionJDialogLayout%jm_createParallelGroup_1(jstatic_N71014%f_LEADING)
        call j_newProfileActionJDialogLayout%jm_setHorizontalGroup_1(jtemp2%jm_addGroup_1(jtemp3%jm_addContainerGap_2(34, Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstatic_N71435 => GroupLayout_jstatic_Alignment(), jstatic_N71463 => GroupLayout_jstatic_Alignment(), jstatic_N71643 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp21 => j_newProfileActionJDialogLayout%jm_createSequentialGroup_0()
        jtemp20 => jtemp21%jm_addContainerGap_0()
        jtemp19 => jtemp20%jm_addComponent_1(this%f_newProfileActionJLabel)
        jtemp18 => jtemp19%jm_addGap_3(21, 21, 21)
        jtemp17 => jtemp18%jm_addComponent_4(this%f_newProfileActionJTextField, GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp16 => jtemp17%jm_addPreferredGap_3(jstatic_N71643%f_RELATED, 20, Short_jstatic_MAX_VALUE())
        jtemp15 => jtemp16%jm_addComponent_1(this%f_okNewProfileActionJButton)
        jtemp14 => j_newProfileActionJDialogLayout%jm_createParallelGroup_1(jstatic_N71435%f_LEADING)
        call j_newProfileActionJDialogLayout%jm_setVerticalGroup_1(jtemp14%jm_addGroup_2(jstatic_N71463%f_TRAILING, jtemp15%jm_addContainerGap_0()))
        end associate
        call this%f_genericProfileActionsJPanel%jm_setPreferredSize_1(Dimension_jnew_2(10000, 10000))
        call this%f_genericProfileActionsJList%jm_addListSelectionListener_1(ListSelectionListener_jnew_0())
        call this%f_genericProfileActionsJScrollPane%jm_setViewportView_1(this%f_genericProfileActionsJList)
        call this%f_newActionJButton%jm_setText_1('New')
        call this%f_newActionJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_deleteActionJButton%jm_setText_1('Delete')
        call this%f_deleteActionJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_saveJButton%jm_setText_1('Save')
        call this%f_saveJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_blankGenericProfileActionJPanel%jm_setMinimumSize_1(Dimension_jnew_2(500, 300))
        j_blankGenericProfileActionJPanelLayout => GroupLayout_jnew_1(this%f_blankGenericProfileActionJPanel)
        call this%f_blankGenericProfileActionJPanel%jm_setLayout_1(j_blankGenericProfileActionJPanelLayout)
        associate (jstatic_N72499 => GroupLayout_jstatic_Alignment())
        jtemp22 => j_blankGenericProfileActionJPanelLayout%jm_createParallelGroup_1(jstatic_N72499%f_LEADING)
        call j_blankGenericProfileActionJPanelLayout%jm_setHorizontalGroup_1(jtemp22%jm_addGap_3(0, 500, Short_jstatic_MAX_VALUE()))
        end associate
        associate (jstatic_N72600 => GroupLayout_jstatic_Alignment())
        jtemp23 => j_blankGenericProfileActionJPanelLayout%jm_createParallelGroup_1(jstatic_N72600%f_LEADING)
        call j_blankGenericProfileActionJPanelLayout%jm_setVerticalGroup_1(jtemp23%jm_addGap_3(0, 296, Short_jstatic_MAX_VALUE()))
        end associate
        j_genericProfileActionsJPanelLayout => GroupLayout_jnew_1(this%f_genericProfileActionsJPanel)
        call this%f_genericProfileActionsJPanel%jm_setLayout_1(j_genericProfileActionsJPanelLayout)
        associate (jstatic_N72795 => GroupLayout_jstatic_Alignment(), jstatic_N72910 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N73072 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N73112 => LayoutStyle_jstatic_ComponentPlacement())
        jtemp34 => j_genericProfileActionsJPanelLayout%jm_createSequentialGroup_0()
        jtemp33 => jtemp34%jm_addComponent_1(this%f_newActionJButton)
        jtemp28 => j_genericProfileActionsJPanelLayout%jm_createSequentialGroup_0()
        jtemp32 => jtemp33%jm_addPreferredGap_1(jstatic_N73072%f_RELATED)
        jtemp27 => jtemp28%jm_addComponent_4(this%f_genericProfileActionsJScrollPane, GroupLayout_jstatic_PREFERRED_SIZE(), 95, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp31 => jtemp32%jm_addComponent_1(this%f_deleteActionJButton)
        jtemp26 => jtemp27%jm_addPreferredGap_1(jstatic_N72910%f_RELATED)
        jtemp30 => jtemp31%jm_addPreferredGap_1(jstatic_N73112%f_RELATED)
        jtemp29 => jtemp30%jm_addComponent_1(this%f_saveJButton)
        jtemp25 => j_genericProfileActionsJPanelLayout%jm_createParallelGroup_1(jstatic_N72795%f_LEADING)
        jtemp24 => jtemp25%jm_addGroup_1(jtemp26%jm_addComponent_4(this%f_blankGenericProfileActionJPanel, GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE()))
        call j_genericProfileActionsJPanelLayout%jm_setHorizontalGroup_1(jtemp24%jm_addGroup_1(jtemp29%jm_addContainerGap_0()))
        end associate
        associate (jstatic_N73200 => GroupLayout_jstatic_Alignment(), jstatic_N73312 => GroupLayout_jstatic_Alignment(), jstatic_N73378 => LayoutStyle_jstatic_ComponentPlacement(), jstatic_N73437 => GroupLayout_jstatic_Alignment())
        jtemp42 => j_genericProfileActionsJPanelLayout%jm_createParallelGroup_1(jstatic_N73312%f_BASELINE)
        jtemp41 => jtemp42%jm_addComponent_1(this%f_newActionJButton)
        jtemp40 => jtemp41%jm_addComponent_1(this%f_deleteActionJButton)
        jtemp44 => j_genericProfileActionsJPanelLayout%jm_createParallelGroup_2(jstatic_N73437%f_LEADING, .false.)
        jtemp39 => j_genericProfileActionsJPanelLayout%jm_createSequentialGroup_0()
        jtemp43 => jtemp44%jm_addComponent_4(this%f_blankGenericProfileActionJPanel, 0, 296, Short_jstatic_MAX_VALUE())
        jtemp38 => jtemp39%jm_addGroup_1(jtemp40%jm_addComponent_1(this%f_saveJButton))
        jtemp37 => jtemp38%jm_addPreferredGap_1(jstatic_N73378%f_RELATED)
        jtemp36 => jtemp37%jm_addGroup_1(jtemp43%jm_addComponent_4(this%f_genericProfileActionsJScrollPane, GroupLayout_jstatic_DEFAULT_SIZE(), 296, Short_jstatic_MAX_VALUE()))
        jtemp35 => j_genericProfileActionsJPanelLayout%jm_createParallelGroup_1(jstatic_N73200%f_LEADING)
        call j_genericProfileActionsJPanelLayout%jm_setVerticalGroup_1(jtemp35%jm_addGroup_1(jtemp36%jm_addContainerGap_2(GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())))
        end associate
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        associate (jstatic_N73709 => GroupLayout_jstatic_Alignment())
        jtemp47 => j_layout%jm_createSequentialGroup_0()
        jtemp46 => jtemp47%jm_addComponent_4(this%f_genericProfileActionsJPanel, GroupLayout_jstatic_PREFERRED_SIZE(), 596, GroupLayout_jstatic_PREFERRED_SIZE())
        jtemp45 => j_layout%jm_createParallelGroup_1(jstatic_N73709%f_LEADING)
        call j_layout%jm_setHorizontalGroup_1(jtemp45%jm_addGroup_1(jtemp46%jm_addContainerGap_2(GroupLayout_jstatic_DEFAULT_SIZE(), Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstatic_N73900 => GroupLayout_jstatic_Alignment())
        jtemp48 => j_layout%jm_createParallelGroup_1(jstatic_N73900%f_LEADING)
        call j_layout%jm_setVerticalGroup_1(jtemp48%jm_addComponent_4(this%f_genericProfileActionsJPanel, GroupLayout_jstatic_PREFERRED_SIZE(), 336, GroupLayout_jstatic_PREFERRED_SIZE()))
        end associate
  end subroutine

  recursive subroutine GenericProfileActionsJPanel_jm_setModel_0(this)
    class(GenericProfileActionsJPanel), target :: this
    class(DefaultListModelHelper), pointer :: j_defaultListModelHelper
    class(GenericProfileActions), pointer :: jtemp49
    class(ListModel), pointer :: jtemp50
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp49 => this%jm_getGenericProfileActions_0()
        j_defaultListModelHelper => jtemp49%jm_getDefaultListModelHelper_0()
        jtemp50 => j_defaultListModelHelper%jm_getListModel_0()
        if ((jtemp50%jm_getSize_0() > 0)) then
            call this%f_genericProfileActionsJList%jm_setModel_1(j_defaultListModelHelper%jm_getListModel_0())
        end if
  end subroutine

  recursive subroutine GenericProfileActionsJPanel_jm_saveJButtonActionPerformed_1(this, j_evt)
    class(GenericProfileActionsJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(GenericProfileActions), pointer :: jtemp51
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp51 => this%jm_getGenericProfileActions_0()
            call jtemp51%jm_save_0()
  end subroutine

  recursive subroutine GenericProfileActionsJPanel_jm_updateProfileActionUI_1(this, j_profileActionNameString)
    class(GenericProfileActionsJPanel), target :: this
    character(len=*), intent(in) :: j_profileActionNameString
    class(GenericProfileAction), pointer :: j_genericProfileAction
    class(GroupLayout), pointer :: j_layout
    class(GenericProfileActions), pointer :: jtemp52
    class(GenericProfileActionJPanel), pointer :: jtemp53
    class(GenericProfileActionJPanel), pointer :: jtemp54
    class(JObject), pointer :: jtemp55
    class(JObject), pointer :: jtemp56
    class(JObject), pointer :: jtemp57
    class(JObject), pointer :: jtemp58
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_blankGenericProfileActionJPanel%jm_removeAll_0()
        if (.true.) then
            jtemp52 => this%jm_getGenericProfileActions_0()
            j_genericProfileAction => jtemp52%jm_getAction_1(j_profileActionNameString)
            call this%jm_setGenericProfileActionJPanel_1(GenericProfileActionJPanel_jnew_0())
            jtemp53 => this%jm_getGenericProfileActionJPanel_0()
            call jtemp53%jm_setGenericProfileAction_1(j_genericProfileAction)
            jtemp54 => this%jm_getGenericProfileActionJPanel_0()
            call jtemp54%jm_updateProfileActionUI_0()
            j_layout => GroupLayout_jcast(this%f_blankGenericProfileActionJPanel%jm_getLayout_0())
            associate (jstatic_N74655 => GroupLayout_jstatic_Alignment())
            jtemp56 => j_layout%jm_createParallelGroup_1(jstatic_N74655%f_LEADING)
            jtemp55 => jtemp56%jm_addGap_3(0, 395, Short_jstatic_MAX_VALUE())
            call j_layout%jm_setHorizontalGroup_1(jtemp55%jm_addComponent_4(this%jm_getGenericProfileActionJPanel_0(), GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
            end associate
            associate (jstatic_N74826 => GroupLayout_jstatic_Alignment())
            jtemp58 => j_layout%jm_createParallelGroup_1(jstatic_N74826%f_LEADING)
            jtemp57 => jtemp58%jm_addGap_3(0, 256, Short_jstatic_MAX_VALUE())
            call j_layout%jm_setVerticalGroup_1(jtemp57%jm_addComponent_4(this%jm_getGenericProfileActionJPanel_0(), GroupLayout_jstatic_PREFERRED_SIZE(), GroupLayout_jstatic_DEFAULT_SIZE(), GroupLayout_jstatic_PREFERRED_SIZE()))
            end associate
            call this%f_logUtil%jm_putF_3('Setting Configuration Profile Actions JPanel', this, 'genericProfileActionsJListValueChanged')
        end if
  end subroutine

  recursive subroutine GenericProfileActionsJPanel_jm_genericProfileActionsJL_6dcfccf4(this, j_evt)
    class(GenericProfileActionsJPanel), target :: this
    class(ListSelectionEvent), target, optional :: j_evt
    character(len=:), allocatable :: j_profileActionNameString
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_profileActionNameString = JR_toString(this%f_genericProfileActionsJList%jm_getSelectedValue_0())
            call this%jm_updateProfileActionUI_1(j_profileActionNameString)
  end subroutine

  recursive subroutine GenericProfileActionsJPanel_jm_okNewProfileActionJButt_d45f051d(this, j_evt)
    class(GenericProfileActionsJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    character(len=:), allocatable :: j_newActionName
    class(GenericProfileActions), pointer :: jtemp59
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_newActionName = this%f_newProfileActionJTextField%jm_getText_0()
            jtemp59 => this%jm_getGenericProfileActions_0()
            call jtemp59%jm_add_1(j_newActionName)
            call this%jm_setModel_0()
            call this%f_genericProfileActionsJList%jm_setSelectedValue_2(j_newActionName, .true.)
            call this%f_newProfileActionJDialog%jm_setVisible_1(.false.)
            call this%jm_updateProfileActionUI_1(j_newActionName)
  end subroutine

  recursive subroutine GenericProfileActionsJPanel_jm_deleteActionJButtonActi_04606ae3(this, j_evt)
    class(GenericProfileActionsJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    type(JRef), allocatable :: j_anyType(:)
    character(len=:), allocatable :: j_nextSelectedValueString
    integer(4) :: j_index
    class(GenericProfileActions), pointer :: jtemp60
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_anyType = this%f_genericProfileActionsJList%jm_getSelectedValues_0()
            j_index = 0
            do while ((j_index < size(j_anyType, 1)))
                j_nextSelectedValueString = JR_toString(j_anyType((j_index) + 1)%v)
                jtemp60 => this%jm_getGenericProfileActions_0()
                call jtemp60%jm_remove_1(j_nextSelectedValueString)
                j_index = j_index + 1
            end do
            call this%jm_selectFirstElement_0()
  end subroutine

  recursive subroutine GenericProfileActionsJPanel_jm_selectFirstElement_0(this)
    class(GenericProfileActionsJPanel), target :: this
    class(JObject), pointer :: jtemp61
    class(JObject), pointer :: jtemp62
    class(JObject), pointer :: jtemp63
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setModel_0()
        jtemp61 => this%f_genericProfileActionsJList%jm_getModel_0()
        if ((jtemp61%jm_getSize_0() > 0)) then
            jtemp62 => this%f_genericProfileActionsJList%jm_getModel_0()
            call this%f_genericProfileActionsJList%jm_setSelectedValue_2(jtemp62%jm_getElementAt_1(0), .true.)
            jtemp63 => this%f_genericProfileActionsJList%jm_getModel_0()
            call this%jm_updateProfileActionUI_1(JR_toString(jtemp63%jm_getElementAt_1(0)))
        else
            call this%f_blankGenericProfileActionJPanel%jm_removeAll_0()
            call this%f_blankGenericProfileActionJPanel%jm_repaint_0()
        end if
  end subroutine

  recursive function GenericProfileActionsJPanel_jm_getGenericProfileActionJPanel_0(this) result(jresult)
    class(GenericProfileActionsJPanel), target :: this
    class(GenericProfileActionJPanel), pointer :: jresult
        jresult => this%f_genericProfileActionJPanel
        return
  end function

  recursive subroutine GenericProfileActionsJPanel_jm_setGenericProfileActionJPanel_1(this, j_genericProfileActionJPanel)
    class(GenericProfileActionsJPanel), target :: this
    class(GenericProfileActionJPanel), target, optional :: j_genericProfileActionJPanel
        this%f_genericProfileActionJPanel => j_genericProfileActionJPanel
  end subroutine

  recursive function GenericProfileActionsJPanel_jm_getGenericProfileActions_0(this) result(jresult)
    class(GenericProfileActionsJPanel), target :: this
    class(GenericProfileActions), pointer :: jresult
        jresult => this%f_genericProfileActions
        return
  end function

  recursive subroutine GenericProfileActionsJPanel_jm_setGenericProfileActions_1(this, j_genericProfileActions)
    class(GenericProfileActionsJPanel), target :: this
    class(GenericProfileActions), target, optional :: j_genericProfileActions
        this%f_genericProfileActions => j_genericProfileActions
  end subroutine

  recursive subroutine GenericProfileActionsJPanel_jm_newActionJButtonActionP_fca4dc54(this, j_evt)
    class(GenericProfileActionsJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_newProfileActionJDialog%jm_setVisible_1(.true.)
  end subroutine
end module GenericProfileActionsJPanel_m

function GenericProfileActionsJPanel_jnew_0_jext() result(this)
  use GenericProfileActionsJPanel_m, only: JObject, GenericProfileActionsJPanel_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => GenericProfileActionsJPanel_jnew_0()
end function

