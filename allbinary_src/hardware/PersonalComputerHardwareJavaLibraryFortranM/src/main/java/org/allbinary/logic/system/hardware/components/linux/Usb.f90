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
! package org.allbinary.logic.system.hardware.components.linux
module Usb_m
  use JR_m
  use HardwareComponentInterface_m
  use UsbInterface_m
  implicit none

  type, extends(HardwareComponentInterface) :: Usb
    character(len=:), allocatable :: f_data
  contains
    procedure :: jm_compareTo_1 => Usb_jm_compareTo_1
    procedure :: jm_toString_0 => Usb_jm_toString_0
  end type

  ! Usb used as a UsbInterface
  type, extends(UsbInterface) :: Usb_jas_UsbInterface
    class(Usb), pointer :: jtarget => null()
  end type


contains

  function Usb_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Usb), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Usb)
      jresult => object
    class is (Usb_jas_UsbInterface)
      jresult => object%jtarget
    end select
  end function

  function Usb_jas_UsbInterface_jnew(object) result(jresult)
    class(Usb), target :: object
    class(Usb_jas_UsbInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'Usb'
    jresult%jtarget => object
  end function

  recursive function Usb_jnew_1(j_data) result(this)
    character(len=*), intent(in) :: j_data
    class(Usb), pointer :: this
    allocate(this)
    this%jclass = 'Usb'
    this%f_data = ''
    
        this%f_data = j_data
  end function

  recursive function Usb_jm_compareTo_1(this, j_componentInterface) result(jresult)
    class(Usb), target :: this
    class(HardwareComponentInterface), target, optional :: j_componentInterface
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function Usb_jm_toString_0(this) result(jresult)
    class(Usb), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_data
        return
  end function
end module Usb_m

