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
! package org.allbinary.input.automation.actions.script
module ProfileActionScriptItemInterface_m
  use JR_m
  use Long_m
  implicit none

  type, extends(JObject) :: ProfileActionScriptItemInterface
  contains
    procedure :: jm_process_1 => ProfileActionScriptItemInterface_jm_process_1
  end type


contains

  function ProfileActionScriptItemInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ProfileActionScriptItemInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ProfileActionScriptItemInterface)
      jresult => object
    end select
  end function

  function ProfileActionScriptItemInterface_jnew_0() result(this)
    class(ProfileActionScriptItemInterface), pointer :: this
    allocate(this)
    this%jclass = 'ProfileActionScriptItemInterface'
  end function

  recursive subroutine ProfileActionScriptItemInterface_jm_process_1(this, j_frame)
    class(ProfileActionScriptItemInterface), target :: this
    integer(8), value :: j_frame
    error stop 'AbstractMethodError: ProfileActionScriptItemInterface.process'
  end subroutine
end module ProfileActionScriptItemInterface_m

