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
! package org.allbinary.logic.system.hardware.windows
module WindowsHardware_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StdUtil_m
  use StringMaker_m
  use HardwareInterface_m
  use ComponentFactory_m
  use BridgeInterface_m
  use CpuInterface_m
  use EthernetInterface_m
  use FireWireInterface_m
  use HardDriveControllerInterface_m
  use HardDriveInterface_m
  use HardwareComponentInterface_m
  use MachineAccessControlAddressInterface_m
  use MediaInterface_m
  use MonitorInterface_m
  use UsbInterface_m
  use VideoInterface_m
  use CommonSeps_m
  use ABHashtable_m
  implicit none

  type, extends(HardwareInterface) :: WindowsHardware
    class(BasicArrayList), pointer :: f_componentInterfaceVector => null()
    class(BasicArrayList), pointer :: f_videoInterfaceVector => null()
    class(BasicArrayList), pointer :: f_hardDriveControllerInterfaceVector => null()
    class(BasicArrayList), pointer :: f_cpuInterfaceVector => null()
    class(BasicArrayList), pointer :: f_usbInterfaceVector => null()
    class(BasicArrayList), pointer :: f_ethernetInterfaceVector => null()
    class(BasicArrayList), pointer :: f_multimediaInterfaceVector => null()
    class(BasicArrayList), pointer :: f_fireWireInterfaceVector => null()
    class(BasicArrayList), pointer :: f_bridgeInterfaceVector => null()
    class(BasicArrayList), pointer :: f_hardDriveInterfaceVector => null()
    class(BasicArrayList), pointer :: f_macInterfaceVector => null()
    class(BasicArrayList), pointer :: f_monitorInterfaceVector => null()
    character(len=:), allocatable :: f_NAME
    integer(4) :: f_MINHARDWARE = 0
    class(ComponentFactory), pointer :: f_componentFactory => null()
  contains
    procedure :: jm_getComponentType_1 => WindowsHardware_jm_getComponentType_1
    procedure :: jm_getMultimedia_1 => WindowsHardware_jm_getMultimedia_1
    procedure :: jm_getBridge_1 => WindowsHardware_jm_getBridge_1
    procedure :: jm_getCpu_1 => WindowsHardware_jm_getCpu_1
    procedure :: jm_getEthernet_1 => WindowsHardware_jm_getEthernet_1
    procedure :: jm_getFireWire_1 => WindowsHardware_jm_getFireWire_1
    procedure :: jm_getHardDriveController_1 => WindowsHardware_jm_getHardDriveController_1
    procedure :: jm_getHardDrive_1 => WindowsHardware_jm_getHardDrive_1
    procedure :: jm_getMachineAccessControlAddress_1 => WindowsHardware_jm_getMachineAccessControlAddress_1
    procedure :: jm_getMonitor_1 => WindowsHardware_jm_getMonitor_1
    procedure :: jm_getUsb_1 => WindowsHardware_jm_getUsb_1
    procedure :: jm_getVideo_1 => WindowsHardware_jm_getVideo_1
    procedure :: jm_getComponent_1 => WindowsHardware_jm_getComponent_1
    procedure :: jm_toString_0 => WindowsHardware_jm_toString_0
    procedure :: jm_compareTo_1 => WindowsHardware_jm_compareTo_1
    procedure :: jm_difference_1 => WindowsHardware_jm_difference_1
  end type


contains

  function WindowsHardware_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WindowsHardware), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WindowsHardware)
      jresult => object
    end select
  end function

  recursive function WindowsHardware_jnew_0() result(this)
    class(WindowsHardware), pointer :: this
    allocate(this)
    this%jclass = 'WindowsHardware'
    this%f_NAME = ''
    
    
    
    
    
    
    
    
    
    
    
    
    this%f_NAME = 'Windows Hardware Profile'
    this%f_MINHARDWARE = 0
    this%f_componentFactory => ComponentFactory_jm_getInstance_0()
        continue ! try
            this%f_componentInterfaceVector => BasicArrayListD_jnew_0()
            this%f_videoInterfaceVector => BasicArrayListD_jnew_0()
            this%f_hardDriveControllerInterfaceVector => BasicArrayListD_jnew_0()
            this%f_cpuInterfaceVector => BasicArrayListD_jnew_0()
            this%f_usbInterfaceVector => BasicArrayListD_jnew_0()
            this%f_ethernetInterfaceVector => BasicArrayListD_jnew_0()
            this%f_multimediaInterfaceVector => BasicArrayListD_jnew_0()
            this%f_fireWireInterfaceVector => BasicArrayListD_jnew_0()
            this%f_bridgeInterfaceVector => BasicArrayListD_jnew_0()
            this%f_hardDriveInterfaceVector => BasicArrayListD_jnew_0()
            this%f_macInterfaceVector => BasicArrayListD_jnew_0()
            this%f_monitorInterfaceVector => BasicArrayListD_jnew_0()
            if ((this%f_componentInterfaceVector%jm_size_0() < this%f_MINHARDWARE)) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
  end function

  recursive function WindowsHardware_jm_getComponentType_1(this, j_component) result(jresult)
    class(WindowsHardware), target :: this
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
        else
            jresult = null()
        return
        end if
  end function

  recursive function WindowsHardware_jm_getMultimedia_1(this, j_index) result(jresult)
    class(WindowsHardware), target :: this
    integer(4), value :: j_index
    class(MediaInterface), pointer :: jresult
        jresult => MediaInterface_jcast(this%f_multimediaInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function WindowsHardware_jm_getBridge_1(this, j_index) result(jresult)
    class(WindowsHardware), target :: this
    integer(4), value :: j_index
    class(BridgeInterface), pointer :: jresult
        jresult => BridgeInterface_jcast(this%f_bridgeInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function WindowsHardware_jm_getCpu_1(this, j_index) result(jresult)
    class(WindowsHardware), target :: this
    integer(4), value :: j_index
    class(CpuInterface), pointer :: jresult
        jresult => CpuInterface_jcast(this%f_cpuInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function WindowsHardware_jm_getEthernet_1(this, j_index) result(jresult)
    class(WindowsHardware), target :: this
    integer(4), value :: j_index
    class(EthernetInterface), pointer :: jresult
        jresult => EthernetInterface_jcast(this%f_ethernetInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function WindowsHardware_jm_getFireWire_1(this, j_index) result(jresult)
    class(WindowsHardware), target :: this
    integer(4), value :: j_index
    class(FireWireInterface), pointer :: jresult
        jresult => FireWireInterface_jcast(this%f_fireWireInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function WindowsHardware_jm_getHardDriveController_1(this, j_index) result(jresult)
    class(WindowsHardware), target :: this
    integer(4), value :: j_index
    class(HardDriveControllerInterface), pointer :: jresult
        jresult => HardDriveControllerInterface_jcast(this%f_hardDriveControllerInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function WindowsHardware_jm_getHardDrive_1(this, j_index) result(jresult)
    class(WindowsHardware), target :: this
    integer(4), value :: j_index
    class(HardDriveInterface), pointer :: jresult
        jresult => HardDriveInterface_jcast(this%f_hardDriveInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function WindowsHardware_jm_getMachineAccessControlAddress_1(this, j_index) result(jresult)
    class(WindowsHardware), target :: this
    integer(4), value :: j_index
    class(MachineAccessControlAddressInterface), pointer :: jresult
        jresult => MachineAccessControlAddressInterface_jcast(this%f_macInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function WindowsHardware_jm_getMonitor_1(this, j_index) result(jresult)
    class(WindowsHardware), target :: this
    integer(4), value :: j_index
    class(MonitorInterface), pointer :: jresult
        jresult => MonitorInterface_jcast(this%f_monitorInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function WindowsHardware_jm_getUsb_1(this, j_index) result(jresult)
    class(WindowsHardware), target :: this
    integer(4), value :: j_index
    class(UsbInterface), pointer :: jresult
        jresult => UsbInterface_jcast(this%f_usbInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function WindowsHardware_jm_getVideo_1(this, j_index) result(jresult)
    class(WindowsHardware), target :: this
    integer(4), value :: j_index
    class(VideoInterface), pointer :: jresult
        jresult => VideoInterface_jcast(this%f_videoInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function WindowsHardware_jm_getComponent_1(this, j_index) result(jresult)
    class(WindowsHardware), target :: this
    integer(4), value :: j_index
    class(HardwareComponentInterface), pointer :: jresult
        jresult => HardwareComponentInterface_jcast(this%f_componentInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function WindowsHardware_jm_toString_0(this) result(jresult)
    class(WindowsHardware), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_hardwareBuffer
    integer(4) :: j_size
    class(HardwareComponentInterface), pointer :: j_componentInterface
    integer(4) :: j_index
    class(CommonSeps), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_hardwareBuffer => StringMaker_jnew_0()
        j_size = this%f_componentInterfaceVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_componentInterface => HardwareComponentInterface_jcast(this%f_componentInterfaceVector%jm_get_1(j_index))
            jdiscardRef => j_hardwareBuffer%jm_append_1(j_componentInterface%jm_toString_0())
            jtemp1 => CommonSeps_jm_getInstance_0()
            jdiscardRef => j_hardwareBuffer%jm_append_1(jtemp1%f_NEW_LINE)
            j_index = j_index + 1
        end do
        jresult = j_hardwareBuffer%jm_toString_0()
        return
  end function

  recursive function WindowsHardware_jm_compareTo_1(this, j_hardwareInterface) result(jresult)
    class(WindowsHardware), target :: this
    class(HardwareInterface), target, optional :: j_hardwareInterface
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function WindowsHardware_jm_difference_1(this, j_hardwareInterface) result(jresult)
    class(WindowsHardware), target :: this
    class(HardwareInterface), target, optional :: j_hardwareInterface
    class(ABHashtable), pointer :: jresult
    class(StdUtil), pointer :: jtemp2
        jtemp2 => StdUtil_jm_getInstance_0()
        jresult => jtemp2%f_NULL_TABLE
        return
  end function
end module WindowsHardware_m

