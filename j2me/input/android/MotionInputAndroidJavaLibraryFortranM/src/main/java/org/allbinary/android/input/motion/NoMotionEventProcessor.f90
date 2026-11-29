!
! AllBinary Open License Version 1
! Copyright (c) 2009 AllBinary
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
! package org.allbinary.android.input.motion
module NoMotionEventProcessor_m
  use JR_m
  use MotionEventProcessor_m
  implicit none

  type, extends(MotionEventProcessor) :: NoMotionEventProcessor
  end type

  class(MotionEventProcessor), pointer, save :: NoMotionEventProcessor_jcell_SINGLETON => null()
  logical, save :: NoMotionEventProcessor_jset_SINGLETON = .false.

contains

  function NoMotionEventProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NoMotionEventProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NoMotionEventProcessor)
      jresult => object
    end select
  end function

  function NoMotionEventProcessor_jstatic_SINGLETON() result(jresult)
    class(MotionEventProcessor), pointer :: jresult
    if (.not. NoMotionEventProcessor_jset_SINGLETON) then
      NoMotionEventProcessor_jset_SINGLETON = .true.
      NoMotionEventProcessor_jcell_SINGLETON => MotionEventProcessor_jnew_0()
    end if
    jresult => NoMotionEventProcessor_jcell_SINGLETON
  end function

  subroutine NoMotionEventProcessor_jsetstatic_SINGLETON(jvalue)
    class(MotionEventProcessor), target, optional :: jvalue
    NoMotionEventProcessor_jset_SINGLETON = .true.
    if (present(jvalue)) then
      NoMotionEventProcessor_jcell_SINGLETON => jvalue
    else
      NoMotionEventProcessor_jcell_SINGLETON => null()
    end if
  end subroutine

  function NoMotionEventProcessor_jnew_0() result(this)
    class(NoMotionEventProcessor), pointer :: this
    allocate(this)
    this%jclass = 'NoMotionEventProcessor'
  end function

  recursive function NoMotionEventProcessor_jm_getInstance_0() result(jresult)
    class(MotionEventProcessor), pointer :: jresult
        jresult => NoMotionEventProcessor_jstatic_SINGLETON()
        return
  end function
end module NoMotionEventProcessor_m

function NoMotionEventProcessor_jnew_0_jext() result(this)
  use NoMotionEventProcessor_m, only: JObject, NoMotionEventProcessor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => NoMotionEventProcessor_jnew_0()
end function

