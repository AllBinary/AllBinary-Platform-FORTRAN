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
module TimeIntervalActionScriptConditionInterface_m
  use JR_m
  use TimeDelayHelper_m
  implicit none

  type, extends(JObject) :: TimeIntervalActionScriptConditionInterface
  contains
    procedure :: jm_getTimeDelayHelper_0 => TimeIntervalActionScriptConditionInterface_jm_getTimeD_e4e3158d
    procedure :: jm_log_0 => TimeIntervalActionScriptConditionInterface_jm_log_0
  end type


contains

  function TimeIntervalActionScriptConditionInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TimeIntervalActionScriptConditionInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TimeIntervalActionScriptConditionInterface)
      jresult => object
    end select
  end function

  function TimeIntervalActionScriptConditionInterface_jnew_0() result(this)
    class(TimeIntervalActionScriptConditionInterface), pointer :: this
    allocate(this)
    this%jclass = 'TimeIntervalActionScriptConditionInterface'
  end function

  recursive function TimeIntervalActionScriptConditionInterface_jm_getTimeD_e4e3158d(this) result(jresult)
    class(TimeIntervalActionScriptConditionInterface), target :: this
    class(TimeDelayHelper), pointer :: jresult
    error stop 'AbstractMethodError: TimeIntervalActionScriptConditionInterface.getTimeDelayHelper'
  end function

  recursive subroutine TimeIntervalActionScriptConditionInterface_jm_log_0(this)
    class(TimeIntervalActionScriptConditionInterface), target :: this
    error stop 'AbstractMethodError: TimeIntervalActionScriptConditionInterface.log'
  end subroutine
end module TimeIntervalActionScriptConditionInterface_m

