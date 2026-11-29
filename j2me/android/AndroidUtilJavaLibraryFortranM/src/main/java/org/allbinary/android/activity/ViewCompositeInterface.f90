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
! package org.allbinary.android.activity
module ViewCompositeInterface_m
  use JR_m
  use View_m
  implicit none

  type, extends(JObject) :: ViewCompositeInterface
  contains
    procedure :: jm_getRootView_0 => ViewCompositeInterface_jm_getRootView_0
    procedure :: jm_getView_0 => ViewCompositeInterface_jm_getView_0
    procedure :: jm_runOnUiThread_1 => ViewCompositeInterface_jm_runOnUiThread_1
  end type


contains

  function ViewCompositeInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ViewCompositeInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ViewCompositeInterface)
      jresult => object
    end select
  end function

  function ViewCompositeInterface_jnew_0() result(this)
    class(ViewCompositeInterface), pointer :: this
    allocate(this)
    this%jclass = 'ViewCompositeInterface'
  end function

  recursive function ViewCompositeInterface_jm_getRootView_0(this) result(jresult)
    class(ViewCompositeInterface), target :: this
    class(View), pointer :: jresult
    error stop 'AbstractMethodError: ViewCompositeInterface.getRootView'
  end function

  recursive function ViewCompositeInterface_jm_getView_0(this) result(jresult)
    class(ViewCompositeInterface), target :: this
    class(View), pointer :: jresult
    error stop 'AbstractMethodError: ViewCompositeInterface.getView'
  end function

  recursive subroutine ViewCompositeInterface_jm_runOnUiThread_1(this, j_action)
    class(ViewCompositeInterface), target :: this
    class(JObject), target, optional :: j_action
    error stop 'AbstractMethodError: ViewCompositeInterface.runOnUiThread'
  end subroutine
end module ViewCompositeInterface_m

