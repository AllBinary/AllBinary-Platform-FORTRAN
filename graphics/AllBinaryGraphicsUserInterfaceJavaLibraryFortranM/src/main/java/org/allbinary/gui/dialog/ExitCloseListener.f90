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
module ExitCloseListener_m
  use JR_m
  use System_m
  use CloseJDialogListenerInterface_m
  implicit none

  type, extends(CloseJDialogListenerInterface) :: ExitCloseListener
  contains
    procedure :: jm_onClose_0 => ExitCloseListener_jm_onClose_0
  end type


contains

  function ExitCloseListener_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ExitCloseListener), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ExitCloseListener)
      jresult => object
    end select
  end function

  recursive function ExitCloseListener_jnew_0() result(this)
    class(ExitCloseListener), pointer :: this
    allocate(this)
    this%jclass = 'ExitCloseListener'
        continue
  end function

  recursive subroutine ExitCloseListener_jm_onClose_0(this)
    class(ExitCloseListener), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call System_jm_exit_1((-1))
  end subroutine
end module ExitCloseListener_m

