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
module Ethernet_m
  use JR_m
  use EthernetInterface_m
  use HardwareComponentInterface_m
  implicit none

  type, extends(HardwareComponentInterface) :: Ethernet
    character(len=:), allocatable :: f_data
  contains
    procedure :: jm_compareTo_1 => Ethernet_jm_compareTo_1
    procedure :: jm_toString_0 => Ethernet_jm_toString_0
  end type

  ! Ethernet used as a EthernetInterface
  type, extends(EthernetInterface) :: Ethernet_jas_EthernetInterface
    class(Ethernet), pointer :: jtarget => null()
  end type


contains

  function Ethernet_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Ethernet), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Ethernet)
      jresult => object
    class is (Ethernet_jas_EthernetInterface)
      jresult => object%jtarget
    end select
  end function

  function Ethernet_jas_EthernetInterface_jnew(object) result(jresult)
    class(Ethernet), target :: object
    class(Ethernet_jas_EthernetInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'Ethernet'
    jresult%jtarget => object
  end function

  recursive function Ethernet_jnew_1(j_data) result(this)
    character(len=*), intent(in) :: j_data
    class(Ethernet), pointer :: this
    allocate(this)
    this%jclass = 'Ethernet'
    this%f_data = ''
    
        this%f_data = j_data
  end function

  recursive function Ethernet_jm_compareTo_1(this, j_componentInterface) result(jresult)
    class(Ethernet), target :: this
    class(HardwareComponentInterface), target, optional :: j_componentInterface
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function Ethernet_jm_toString_0(this) result(jresult)
    class(Ethernet), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_data
        return
  end function
end module Ethernet_m

