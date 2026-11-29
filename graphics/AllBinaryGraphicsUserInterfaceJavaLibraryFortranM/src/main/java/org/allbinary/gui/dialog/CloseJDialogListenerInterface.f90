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
! package org.allbinary.gui.dialog
module CloseJDialogListenerInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: CloseJDialogListenerInterface
  contains
    procedure :: jm_onClose_0 => CloseJDialogListenerInterface_jm_onClose_0
  end type


contains

  function CloseJDialogListenerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CloseJDialogListenerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CloseJDialogListenerInterface)
      jresult => object
    end select
  end function

  function CloseJDialogListenerInterface_jnew_0() result(this)
    class(CloseJDialogListenerInterface), pointer :: this
    allocate(this)
    this%jclass = 'CloseJDialogListenerInterface'
  end function

  recursive subroutine CloseJDialogListenerInterface_jm_onClose_0(this)
    class(CloseJDialogListenerInterface), target :: this
    error stop 'AbstractMethodError: CloseJDialogListenerInterface.onClose'
  end subroutine
end module CloseJDialogListenerInterface_m

