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
! package org.allbinary.graphics.canvas.transition.progress
module ProgressRunnable_m
  use JR_m
  use Activity_m
  use MidletActivityBase_m
  use SimpleProgressActivityInterface_m
  use ARunnable_m
  use ProgressCanvas_m
  implicit none

  type, extends(ARunnable) :: ProgressRunnable
    class(SimpleProgressActivityInterface), pointer :: f_midletActivity => null()
    class(ProgressCanvas), pointer :: f_progressCanvas => null()
  contains
    procedure :: jm_run_0 => ProgressRunnable_jm_run_0
  end type


contains

  function ProgressRunnable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ProgressRunnable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ProgressRunnable)
      jresult => object
    end select
  end function

  recursive function ProgressRunnable_jnew_2(j_midletActivity, j_progressCanvas) result(this)
    class(Activity), target, optional :: j_midletActivity
    class(ProgressCanvas), target, optional :: j_progressCanvas
    class(ProgressRunnable), pointer :: this
    class(MidletActivityBase), pointer :: j_midletActivity2
    allocate(this)
    this%jclass = 'ProgressRunnable'
    
    
        j_midletActivity2 => MidletActivityBase_jcast(j_midletActivity)
        this%f_midletActivity => SimpleProgressActivityInterface_jcast(j_midletActivity2)
        this%f_progressCanvas => j_progressCanvas
  end function

  recursive subroutine ProgressRunnable_jm_run_0(this)
    class(ProgressRunnable), target :: this
    continue
  end subroutine
end module ProgressRunnable_m

