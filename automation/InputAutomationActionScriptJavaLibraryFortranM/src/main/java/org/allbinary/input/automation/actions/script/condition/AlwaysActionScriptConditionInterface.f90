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
! package org.allbinary.input.automation.actions.script.condition
module AlwaysActionScriptConditionInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: AlwaysActionScriptConditionInterface
  contains
    procedure :: jm_setIsOn_1 => AlwaysActionScriptConditionInterface_jm_setIsOn_1
    procedure :: jm_isIsOn_0 => AlwaysActionScriptConditionInterface_jm_isIsOn_0
    procedure :: jm_log_0 => AlwaysActionScriptConditionInterface_jm_log_0
  end type


contains

  function AlwaysActionScriptConditionInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AlwaysActionScriptConditionInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AlwaysActionScriptConditionInterface)
      jresult => object
    end select
  end function

  function AlwaysActionScriptConditionInterface_jnew_0() result(this)
    class(AlwaysActionScriptConditionInterface), pointer :: this
    allocate(this)
    this%jclass = 'AlwaysActionScriptConditionInterface'
  end function

  recursive subroutine AlwaysActionScriptConditionInterface_jm_setIsOn_1(this, j_isOn)
    class(AlwaysActionScriptConditionInterface), target :: this
    logical, value :: j_isOn
    error stop 'AbstractMethodError: AlwaysActionScriptConditionInterface.setIsOn'
  end subroutine

  recursive function AlwaysActionScriptConditionInterface_jm_isIsOn_0(this) result(jresult)
    class(AlwaysActionScriptConditionInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: AlwaysActionScriptConditionInterface.isIsOn'
  end function

  recursive subroutine AlwaysActionScriptConditionInterface_jm_log_0(this)
    class(AlwaysActionScriptConditionInterface), target :: this
    error stop 'AbstractMethodError: AlwaysActionScriptConditionInterface.log'
  end subroutine
end module AlwaysActionScriptConditionInterface_m

