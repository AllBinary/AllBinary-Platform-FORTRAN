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
! package org.allbinary.logic.system.hardware.linux
module PCComponentFactory_m
  use JR_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ComponentFactory_m
  use HardwareComponentInterface_m
  use Bridge_m
  use Ethernet_m
  use HardDriveController_m
  use Media_m
  use PCI_m
  use Unknown_m
  use Usb_m
  use Video_m
  use CommonStrings_m
  implicit none

  type, extends(JObject) :: PCComponentFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(ComponentFactory), pointer :: f_componentFactory => null()
  contains
    procedure :: jm_getInstance_2 => PCComponentFactory_jm_getInstance_2
    procedure :: jm_getComponentType_1 => PCComponentFactory_jm_getComponentType_1
  end type

  class(PCComponentFactory), pointer, save :: PCComponentFactory_jcell_instance => null()
  logical, save :: PCComponentFactory_jset_instance = .false.

contains

  function PCComponentFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PCComponentFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PCComponentFactory)
      jresult => object
    end select
  end function

  function PCComponentFactory_jstatic_instance() result(jresult)
    class(PCComponentFactory), pointer :: jresult
    if (.not. PCComponentFactory_jset_instance) then
      PCComponentFactory_jset_instance = .true.
      PCComponentFactory_jcell_instance => PCComponentFactory_jnew_0()
    end if
    jresult => PCComponentFactory_jcell_instance
  end function

  subroutine PCComponentFactory_jsetstatic_instance(jvalue)
    class(PCComponentFactory), target, optional :: jvalue
    PCComponentFactory_jset_instance = .true.
    if (present(jvalue)) then
      PCComponentFactory_jcell_instance => jvalue
    else
      PCComponentFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function PCComponentFactory_jnew_0() result(this)
    class(PCComponentFactory), pointer :: this
    allocate(this)
    this%jclass = 'PCComponentFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_componentFactory => ComponentFactory_jm_getInstance_0()
        continue
  end function

  recursive function PCComponentFactory_jm_getInstance_0() result(jresult)
    class(PCComponentFactory), pointer :: jresult
        jresult => PCComponentFactory_jstatic_instance()
        return
  end function

  recursive function PCComponentFactory_jm_getInstance_2(this, j_component, j_componentData) result(jresult)
    class(PCComponentFactory), target :: this
    character(len=*), intent(in) :: j_component
    character(len=*), intent(in) :: j_componentData
    class(HardwareComponentInterface), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (.true.) then
                if ((JR_compareTo(j_component, JR_toString(this%f_componentFactory%f_ETHERNET)) == 0)) then
                    jresult => HardwareComponentInterface_jcast(Ethernet_jnew_1(j_componentData))
                    return
                else if ((JR_compareTo(j_component, JR_toString(this%f_componentFactory%f_BRIDGE)) == 0)) then
                    jresult => HardwareComponentInterface_jcast(Bridge_jnew_1(j_componentData))
                    return
                else if ((JR_compareTo(j_component, JR_toString(this%f_componentFactory%f_IDE)) == 0)) then
                    jresult => HardwareComponentInterface_jcast(HardDriveController_jnew_1(j_componentData))
                    return
                else if ((JR_compareTo(j_component, JR_toString(this%f_componentFactory%f_MULTIMEDIA)) == 0)) then
                    jresult => HardwareComponentInterface_jcast(Media_jnew_1(j_componentData))
                    return
                else if ((JR_compareTo(j_component, JR_toString(this%f_componentFactory%f_SCSI)) == 0)) then
                    jresult => HardwareComponentInterface_jcast(HardDriveController_jnew_1(j_componentData))
                    return
                else if ((JR_compareTo(j_component, JR_toString(this%f_componentFactory%f_USB)) == 0)) then
                    jresult => HardwareComponentInterface_jcast(Usb_jnew_1(j_componentData))
                    return
                else if ((JR_compareTo(j_component, JR_toString(this%f_componentFactory%f_VGA)) == 0)) then
                    jresult => HardwareComponentInterface_jcast(Video_jnew_1(j_componentData))
                    return
                else if ((JR_compareTo(j_component, JR_toString(this%f_componentFactory%f_PCI)) == 0)) then
                    jresult => HardwareComponentInterface_jcast(PCI_jnew_1(j_componentData))
                    return
                end if
            end if
            jresult => HardwareComponentInterface_jcast(Unknown_jnew_1(j_componentData))
            return
  end function

  recursive function PCComponentFactory_jm_getComponentType_1(this, j_component) result(jresult)
    class(PCComponentFactory), target :: this
    character(len=*), intent(in) :: j_component
    character(len=:), allocatable :: jresult
        if ((JR_indexOf(j_component, JR_toString(this%f_componentFactory%f_ETHERNET)) >= 0)) then
            jresult = JR_toString(this%f_componentFactory%f_ETHERNET)
            return
        else if ((JR_indexOf(j_component, JR_toString(this%f_componentFactory%f_BRIDGE)) >= 0)) then
            jresult = JR_toString(this%f_componentFactory%f_BRIDGE)
            return
        else if ((JR_indexOf(j_component, JR_toString(this%f_componentFactory%f_IDE)) >= 0)) then
            jresult = JR_toString(this%f_componentFactory%f_IDE)
            return
        else if ((JR_indexOf(j_component, JR_toString(this%f_componentFactory%f_MULTIMEDIA)) >= 0)) then
            jresult = JR_toString(this%f_componentFactory%f_MULTIMEDIA)
            return
        else if ((JR_indexOf(j_component, JR_toString(this%f_componentFactory%f_SCSI)) >= 0)) then
            jresult = JR_toString(this%f_componentFactory%f_SCSI)
            return
        else if ((JR_indexOf(j_component, JR_toString(this%f_componentFactory%f_USB)) >= 0)) then
            jresult = JR_toString(this%f_componentFactory%f_USB)
            return
        else if ((JR_indexOf(j_component, JR_toString(this%f_componentFactory%f_VGA)) >= 0)) then
            jresult = JR_toString(this%f_componentFactory%f_VGA)
            return
        else if ((JR_compareTo(j_component, JR_toString(this%f_componentFactory%f_PCI)) == 0)) then
            jresult = JR_toString(this%f_componentFactory%f_PCI)
            return
        end if
        jresult = JR_toString(this%f_componentFactory%f_UNKNOWN)
        return
  end function
end module PCComponentFactory_m

