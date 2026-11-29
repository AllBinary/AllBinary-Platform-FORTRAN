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
! package org.allbinary.input.automation.actions.script.condition.processors.input
module ProfileActionScriptInputInterface_m
  use JR_m
  use ProfileActionScriptProcessorInterface_m
  use InputRobotInterface_m
  implicit none

  type, extends(ProfileActionScriptProcessorInterface) :: ProfileActionScriptInputInterface
  contains
    procedure :: jm_setInputRobotInterface_1 => ProfileActionScriptInputInterface_jm_setInputRobotInterface_1
    procedure :: jm_getInputRobotInterface_0 => ProfileActionScriptInputInterface_jm_getInputRobotInterface_0
    procedure :: jm_getTime_0 => ProfileActionScriptInputInterface_jm_getTime_0
    procedure :: jm_setTime_1 => ProfileActionScriptInputInterface_jm_setTime_1
  end type


contains

  function ProfileActionScriptInputInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ProfileActionScriptInputInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ProfileActionScriptInputInterface)
      jresult => object
    end select
  end function

  function ProfileActionScriptInputInterface_jnew_0() result(this)
    class(ProfileActionScriptInputInterface), pointer :: this
    allocate(this)
    this%jclass = 'ProfileActionScriptInputInterface'
  end function

  recursive subroutine ProfileActionScriptInputInterface_jm_setInputRobotInterface_1(this, j_inputRobotInterface)
    class(ProfileActionScriptInputInterface), target :: this
    class(InputRobotInterface), target, optional :: j_inputRobotInterface
    error stop 'AbstractMethodError: ProfileActionScriptInputInterface.setInputRobotInterface'
  end subroutine

  recursive function ProfileActionScriptInputInterface_jm_getInputRobotInterface_0(this) result(jresult)
    class(ProfileActionScriptInputInterface), target :: this
    class(InputRobotInterface), pointer :: jresult
    error stop 'AbstractMethodError: ProfileActionScriptInputInterface.getInputRobotInterface'
  end function

  recursive function ProfileActionScriptInputInterface_jm_getTime_0(this) result(jresult)
    class(ProfileActionScriptInputInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: ProfileActionScriptInputInterface.getTime'
  end function

  recursive subroutine ProfileActionScriptInputInterface_jm_setTime_1(this, j_time)
    class(ProfileActionScriptInputInterface), target :: this
    integer(4), value :: j_time
    error stop 'AbstractMethodError: ProfileActionScriptInputInterface.setTime'
  end subroutine
end module ProfileActionScriptInputInterface_m

