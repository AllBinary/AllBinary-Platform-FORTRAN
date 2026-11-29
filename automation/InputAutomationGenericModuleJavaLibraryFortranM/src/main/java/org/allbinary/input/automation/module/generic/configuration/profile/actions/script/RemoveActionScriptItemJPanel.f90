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
! package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
module RemoveActionScriptItemJPanel_m
  use JR_m
  use ProfileActionScriptConditionInterface_m
  use GenericProfileAction_m
  use GenericProfileActionJPanel_m
  use LogUtil_m
  use GridLayout_m
  use Panel_m
  use ActionEvent_m
  use ActionListener_m
  use GenericProfileActionScript_m
  implicit none

  type, extends(Panel) :: RemoveActionScriptItemJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(GenericProfileActionJPanel), pointer :: f_genericProfileActionJPanel => null()
    class(ProfileActionScriptConditionInterface), pointer :: f_profileActionScriptConditionInterface => null()
    class(JButton), pointer :: f_removeJButton => null()
  contains
    procedure :: jm_initComponents_0 => RemoveActionScriptItemJPanel_jm_initComponents_0
    procedure :: jm_removeJButtonActionPerformed_1 => RemoveActionScriptItemJPanel_jm_removeJButtonActionPerformed_1
  end type


contains

  function RemoveActionScriptItemJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RemoveActionScriptItemJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RemoveActionScriptItemJPanel)
      jresult => object
    end select
  end function

  recursive function RemoveActionScriptItemJPanel_jnew_2(j_genericProfileActionJPanel, j_profileActionScriptConditionInterface) result(this)
    class(GenericProfileActionJPanel), target, optional :: j_genericProfileActionJPanel
    class(ProfileActionScriptConditionInterface), target, optional :: j_profileActionScriptConditionInterface
    class(RemoveActionScriptItemJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'RemoveActionScriptItemJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        call this%jm_initComponents_0()
        this%f_genericProfileActionJPanel => j_genericProfileActionJPanel
        this%f_profileActionScriptConditionInterface => j_profileActionScriptConditionInterface
  end function

  recursive subroutine RemoveActionScriptItemJPanel_jm_initComponents_0(this)
    class(RemoveActionScriptItemJPanel), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_removeJButton => JButton_jnew_0()
        call this%jm_setLayout_1(GridLayout_jnew_0())
        call this%f_removeJButton%jm_setText_1('Remove')
        call this%f_removeJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%jm_add_1(this%f_removeJButton)
  end subroutine

  recursive subroutine RemoveActionScriptItemJPanel_jm_removeJButtonActionPerformed_1(this, j_evt)
    class(RemoveActionScriptItemJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(GenericProfileAction), pointer :: j_genericProfileAction
    class(GenericProfileActionScript), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_genericProfileAction => this%f_genericProfileActionJPanel%jm_getGenericProfileAction_0()
        if ((.not. associated(j_genericProfileAction))) then
            call this%f_logUtil%jm_putF_3('GenericProfileAction was null', this, 'removeJButtonActionPerformed')
            return
        end if
        jtemp1 => j_genericProfileAction%jm_getGenericProfileActionScript_0()
        call jtemp1%jm_removeCondition_1(this%f_profileActionScriptConditionInterface)
        call this%f_genericProfileActionJPanel%jm_updateProfileActionUI_0()
  end subroutine
end module RemoveActionScriptItemJPanel_m

