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
! package org.allbinary.input.media.image.capture
module ProcessingFrameIndexFactory_m
  use JR_m
  implicit none

  type, extends(JObject) :: ProcessingFrameIndexFactory
  end type

  integer(8), save :: ProcessingFrameIndexFactory_jcell_currentFrame
  logical, save :: ProcessingFrameIndexFactory_jset_currentFrame = .false.

contains

  function ProcessingFrameIndexFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ProcessingFrameIndexFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ProcessingFrameIndexFactory)
      jresult => object
    end select
  end function

  function ProcessingFrameIndexFactory_jstatic_currentFrame() result(jresult)
    integer(8) :: jresult
    if (.not. ProcessingFrameIndexFactory_jset_currentFrame) then
      ProcessingFrameIndexFactory_jset_currentFrame = .true.
      ProcessingFrameIndexFactory_jcell_currentFrame = 0_8
    end if
    jresult = ProcessingFrameIndexFactory_jcell_currentFrame
  end function

  subroutine ProcessingFrameIndexFactory_jsetstatic_currentFrame(jvalue)
    integer(8), value :: jvalue
    ProcessingFrameIndexFactory_jset_currentFrame = .true.
    ProcessingFrameIndexFactory_jcell_currentFrame = jvalue
  end subroutine

  recursive function ProcessingFrameIndexFactory_jnew_0() result(this)
    class(ProcessingFrameIndexFactory), pointer :: this
    allocate(this)
    this%jclass = 'ProcessingFrameIndexFactory'
        continue
  end function

  recursive function ProcessingFrameIndexFactory_jm_next_0() result(jresult)
    integer(8) :: jresult
    integer(8) :: jtemp1
        jtemp1 = ProcessingFrameIndexFactory_jstatic_currentFrame()
        call ProcessingFrameIndexFactory_jsetstatic_currentFrame(ProcessingFrameIndexFactory_jstatic_currentFrame() + 1)
        jresult = jtemp1
        return
  end function
end module ProcessingFrameIndexFactory_m

