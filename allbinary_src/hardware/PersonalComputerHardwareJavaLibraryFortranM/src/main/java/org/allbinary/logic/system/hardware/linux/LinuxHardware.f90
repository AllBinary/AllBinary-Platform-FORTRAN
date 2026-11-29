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
module LinuxHardware_m
  use JR_m
  use FileReader_m
  use LineNumberReader_m
  use BasicArrayListD_m
  use StdUtil_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AbFile_m
  use FilePathData_m
  use SubDirectory_m
  use StringMaker_m
  use HardwareInterface_m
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
  use Cpu_m
  use CommonSeps_m
  use CommonStrings_m
  use ABHashtable_m
  use BasicArrayList_m
  use PCComponentFactory_m
  implicit none

  type, extends(HardwareInterface) :: LinuxHardware
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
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
  contains
    procedure :: jm_init_1 => LinuxHardware_jm_init_1
    procedure :: jm_init_2 => LinuxHardware_jm_init_2
    procedure :: jm_getMultimedia_1 => LinuxHardware_jm_getMultimedia_1
    procedure :: jm_getBridge_1 => LinuxHardware_jm_getBridge_1
    procedure :: jm_getCpu_1 => LinuxHardware_jm_getCpu_1
    procedure :: jm_getEthernet_1 => LinuxHardware_jm_getEthernet_1
    procedure :: jm_getFireWire_1 => LinuxHardware_jm_getFireWire_1
    procedure :: jm_getHardDriveController_1 => LinuxHardware_jm_getHardDriveController_1
    procedure :: jm_getHardDrive_1 => LinuxHardware_jm_getHardDrive_1
    procedure :: jm_getMachineAccessControlAddress_1 => LinuxHardware_jm_getMachineAccessControlAddress_1
    procedure :: jm_getMonitor_1 => LinuxHardware_jm_getMonitor_1
    procedure :: jm_getUsb_1 => LinuxHardware_jm_getUsb_1
    procedure :: jm_getVideo_1 => LinuxHardware_jm_getVideo_1
    procedure :: jm_getComponent_1 => LinuxHardware_jm_getComponent_1
    procedure :: jm_toString_0 => LinuxHardware_jm_toString_0
    procedure :: jm_compareTo_1 => LinuxHardware_jm_compareTo_1
    procedure :: jm_difference_1 => LinuxHardware_jm_difference_1
    procedure :: jm_isNextHardware_1 => LinuxHardware_jm_isNextHardware_1
  end type

  character(len=:), allocatable, save :: LinuxHardware_jcell_PCIFILE
  logical, save :: LinuxHardware_jset_PCIFILE = .false.

contains

  function LinuxHardware_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LinuxHardware), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LinuxHardware)
      jresult => object
    end select
  end function

  function LinuxHardware_jstatic_PCIFILE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. LinuxHardware_jset_PCIFILE) then
      LinuxHardware_jset_PCIFILE = .true.
      LinuxHardware_jcell_PCIFILE = '/proc/pci'
    end if
    jresult = LinuxHardware_jcell_PCIFILE
  end function

  subroutine LinuxHardware_jsetstatic_PCIFILE(jvalue)
    character(len=*), intent(in) :: jvalue
    LinuxHardware_jset_PCIFILE = .true.
    LinuxHardware_jcell_PCIFILE = jvalue
  end subroutine

  recursive function LinuxHardware_jnew_1(j_path) result(this)
    character(len=*), intent(in) :: j_path
    class(LinuxHardware), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'LinuxHardware'
    this%f_NAME = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    this%f_NAME = 'Linux Hardware Profile'
    this%f_MINHARDWARE = 5
        call this%jm_init_1(j_path)
  end function

  recursive function LinuxHardware_jnew_0() result(this)
    class(LinuxHardware), pointer :: this
    class(Cpu), pointer :: j_cpu
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'LinuxHardware'
    this%f_NAME = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
    
    this%f_NAME = 'Linux Hardware Profile'
    this%f_MINHARDWARE = 5
        call this%jm_init_1(LinuxHardware_jstatic_PCIFILE())
        if ((this%f_componentInterfaceVector%jm_size_0() < this%f_MINHARDWARE)) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        j_cpu => Cpu_jnew_0()
        if (associated(j_cpu)) then
            jdiscardBoolean = this%f_cpuInterfaceVector%jm_add_1(j_cpu)
            jdiscardBoolean = this%f_componentInterfaceVector%jm_add_1(j_cpu)
        end if
        associate (jstatic_N90852 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N90852%jm_contains_1(jtemp1%f_OS)) then
            call this%f_logUtil%jm_putF_3(('Hardware Data: ' // this%jm_toString_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
  end function

  recursive subroutine LinuxHardware_jm_init_1(this, j_filePath)
    class(LinuxHardware), target :: this
    character(len=*), intent(in) :: j_filePath
    class(LineNumberReader), pointer :: j_lineNumberReader
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_lineNumberReader => null()
        continue ! try
            call this%jm_init_2(j_lineNumberReader, j_filePath)
  end subroutine

  recursive subroutine LinuxHardware_jm_init_2(this, j_lineNumberReader, j_filePath)
    class(LinuxHardware), target :: this
    class(LineNumberReader), target, optional :: j_lineNumberReader
    class(LineNumberReader), pointer :: j_lineNumberReader_jlocal
    character(len=*), intent(in) :: j_filePath
    class(FileReader), pointer :: j_pciFile
    class(BasicArrayList), pointer :: j_fileVector
    class(AbFile), pointer :: j_file
    character(len=:), allocatable :: j_nextLine
    class(StringMaker), pointer :: j_componentData
    character(len=:), allocatable :: j_componentType
    class(HardwareComponentInterface), pointer :: j_componentInterface
    class(SubDirectory), pointer :: jtemp3
    class(FilePathData), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(CommonSeps), pointer :: jtemp8
    class(PCComponentFactory), pointer :: jtemp9
    class(CommonSeps), pointer :: jtemp10
    class(PCComponentFactory), pointer :: jtemp11
    logical :: jsc_N93097
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    j_lineNumberReader_jlocal => null()
    if (present(j_lineNumberReader)) j_lineNumberReader_jlocal => j_lineNumberReader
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
            j_pciFile => FileReader_jnew_1(j_filePath)
            j_lineNumberReader_jlocal => LineNumberReader_jnew_1(j_pciFile)
            if ((.not. associated(j_lineNumberReader_jlocal))) then
                jtemp4 => FilePathData_jm_getInstance_0()
                jtemp3 => SubDirectory_jm_getInstance_0()
                j_fileVector => jtemp3%jm_search_2(j_filePath, AbFile_jm_createAbFile_1(jtemp4%f_PATH_START))
                if ((.not. j_fileVector%jm_isEmpty_0())) then
                    j_file => AbFile_jcast(j_fileVector%jm_get_1(0))
                    j_lineNumberReader_jlocal => LineNumberReader_jnew_1(FileReader_jnew_1(j_file%jm_getPath_0()))
                end if
                if ((.not. associated(j_lineNumberReader_jlocal))) then
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
            end if
            if (associated(j_lineNumberReader_jlocal)) then
                associate (jstatic_N92362 => LogConfigTypes_jstatic_LOGGING())
                jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N92362%jm_contains_1(jtemp6%f_OS)) then
                    call this%f_logUtil%jm_putF_3('PCI File Found', this, this%f_commonStrings%f_CONSTRUCTOR)
                end if
                end associate
                j_nextLine = j_lineNumberReader_jlocal%jm_readLine_0()
                do while (.true.)
                    if (this%jm_isNextHardware_1(j_nextLine)) then
                        exit
                    end if
                    j_nextLine = j_lineNumberReader_jlocal%jm_readLine_0()
                end do
                do while (this%jm_isNextHardware_1(j_nextLine))
                    j_componentData => StringMaker_jnew_0()
                    associate (jstatic_N92670 => LogConfigTypes_jstatic_LOGGING())
                    jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N92670%jm_contains_1(jtemp7%f_OS)) then
                        call this%f_logUtil%jm_putF_3(('Found Hardware Device: ' // JR_intString(this%f_componentInterfaceVector%jm_size_0())), this, this%f_commonStrings%f_CONSTRUCTOR)
                    end if
                    end associate
                    jdiscardRef => j_componentData%jm_append_1(j_nextLine)
                    jtemp8 => CommonSeps_jm_getInstance_0()
                    jdiscardRef => j_componentData%jm_append_1(jtemp8%f_NEW_LINE)
                    j_nextLine = j_lineNumberReader_jlocal%jm_readLine_0()
                    jtemp9 => PCComponentFactory_jm_getInstance_0()
                    j_componentType = jtemp9%jm_getComponentType_1(j_nextLine)
                    do while (.true.)
                        jdiscardRef => j_componentData%jm_append_1(j_nextLine)
                        jtemp10 => CommonSeps_jm_getInstance_0()
                        jdiscardRef => j_componentData%jm_append_1(jtemp10%f_NEW_LINE)
                        j_nextLine = j_lineNumberReader_jlocal%jm_readLine_0()
                        jsc_N93097 = .false.
                        if (.not. jsc_N93097) then
                            jsc_N93097 = this%jm_isNextHardware_1(j_nextLine)
                        end if
                        if (jsc_N93097) then
                            exit
                        end if
                    end do
                    jtemp11 => PCComponentFactory_jm_getInstance_0()
                    j_componentInterface => jtemp11%jm_getInstance_2(j_componentType, j_componentData%jm_toString_0())
                    if (associated(j_componentInterface)) then
                        jdiscardBoolean = this%f_componentInterfaceVector%jm_add_1(j_componentInterface)
                    end if
                end do
            else
                associate (jstatic_N92241 => LogConfigTypes_jstatic_LOGGING())
                jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N92241%jm_contains_1(jtemp5%f_OS)) then
                    call this%f_logUtil%jm_putF_3('Could not load PCI File', this, this%f_commonStrings%f_CONSTRUCTOR)
                end if
                end associate
            end if
            call j_lineNumberReader_jlocal%jm_close_0()
            if (associated(j_lineNumberReader_jlocal)) then
                call j_lineNumberReader_jlocal%jm_close_0()
            end if
  end subroutine

  recursive function LinuxHardware_jm_getMultimedia_1(this, j_index) result(jresult)
    class(LinuxHardware), target :: this
    integer(4), value :: j_index
    class(MediaInterface), pointer :: jresult
        jresult => MediaInterface_jcast(this%f_multimediaInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function LinuxHardware_jm_getBridge_1(this, j_index) result(jresult)
    class(LinuxHardware), target :: this
    integer(4), value :: j_index
    class(BridgeInterface), pointer :: jresult
        jresult => BridgeInterface_jcast(this%f_bridgeInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function LinuxHardware_jm_getCpu_1(this, j_index) result(jresult)
    class(LinuxHardware), target :: this
    integer(4), value :: j_index
    class(CpuInterface), pointer :: jresult
        jresult => CpuInterface_jcast(this%f_cpuInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function LinuxHardware_jm_getEthernet_1(this, j_index) result(jresult)
    class(LinuxHardware), target :: this
    integer(4), value :: j_index
    class(EthernetInterface), pointer :: jresult
        jresult => EthernetInterface_jcast(this%f_ethernetInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function LinuxHardware_jm_getFireWire_1(this, j_index) result(jresult)
    class(LinuxHardware), target :: this
    integer(4), value :: j_index
    class(FireWireInterface), pointer :: jresult
        jresult => FireWireInterface_jcast(this%f_fireWireInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function LinuxHardware_jm_getHardDriveController_1(this, j_index) result(jresult)
    class(LinuxHardware), target :: this
    integer(4), value :: j_index
    class(HardDriveControllerInterface), pointer :: jresult
        jresult => HardDriveControllerInterface_jcast(this%f_hardDriveControllerInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function LinuxHardware_jm_getHardDrive_1(this, j_index) result(jresult)
    class(LinuxHardware), target :: this
    integer(4), value :: j_index
    class(HardDriveInterface), pointer :: jresult
        jresult => HardDriveInterface_jcast(this%f_hardDriveInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function LinuxHardware_jm_getMachineAccessControlAddress_1(this, j_index) result(jresult)
    class(LinuxHardware), target :: this
    integer(4), value :: j_index
    class(MachineAccessControlAddressInterface), pointer :: jresult
        jresult => MachineAccessControlAddressInterface_jcast(this%f_macInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function LinuxHardware_jm_getMonitor_1(this, j_index) result(jresult)
    class(LinuxHardware), target :: this
    integer(4), value :: j_index
    class(MonitorInterface), pointer :: jresult
        jresult => MonitorInterface_jcast(this%f_monitorInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function LinuxHardware_jm_getUsb_1(this, j_index) result(jresult)
    class(LinuxHardware), target :: this
    integer(4), value :: j_index
    class(UsbInterface), pointer :: jresult
        jresult => UsbInterface_jcast(this%f_usbInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function LinuxHardware_jm_getVideo_1(this, j_index) result(jresult)
    class(LinuxHardware), target :: this
    integer(4), value :: j_index
    class(VideoInterface), pointer :: jresult
        jresult => VideoInterface_jcast(this%f_videoInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function LinuxHardware_jm_getComponent_1(this, j_index) result(jresult)
    class(LinuxHardware), target :: this
    integer(4), value :: j_index
    class(HardwareComponentInterface), pointer :: jresult
        jresult => HardwareComponentInterface_jcast(this%f_componentInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function LinuxHardware_jm_toString_0(this) result(jresult)
    class(LinuxHardware), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_hardwareBuffer
    integer(4) :: j_size
    class(HardwareComponentInterface), pointer :: j_componentInterface
    integer(4) :: j_index
    class(CommonSeps), pointer :: jtemp12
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
            jdiscardRef => j_hardwareBuffer%jm_append_1('Component ')
            jdiscardRef => j_hardwareBuffer%jm_appendint_1(j_index)
            jdiscardRef => j_hardwareBuffer%jm_append_1(JR_unescape(': \n'))
            jdiscardRef => j_hardwareBuffer%jm_append_1(j_componentInterface%jm_toString_0())
            jtemp12 => CommonSeps_jm_getInstance_0()
            jdiscardRef => j_hardwareBuffer%jm_append_1(jtemp12%f_NEW_LINE)
            j_index = j_index + 1
        end do
        jresult = j_hardwareBuffer%jm_toString_0()
        return
  end function

  recursive function LinuxHardware_jm_compareTo_1(this, j_hardwareInterface) result(jresult)
    class(LinuxHardware), target :: this
    class(HardwareInterface), target, optional :: j_hardwareInterface
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function LinuxHardware_jm_difference_1(this, j_hardwareInterface) result(jresult)
    class(LinuxHardware), target :: this
    class(HardwareInterface), target, optional :: j_hardwareInterface
    class(ABHashtable), pointer :: jresult
    class(StdUtil), pointer :: jtemp13
        jtemp13 => StdUtil_jm_getInstance_0()
        jresult => jtemp13%f_NULL_TABLE
        return
  end function

  recursive function LinuxHardware_jm_isNextHardware_1(this, j_nextLine) result(jresult)
    class(LinuxHardware), target :: this
    character(len=*), intent(in) :: j_nextLine
    logical :: jresult
    integer(4) :: j_index
        if (.true.) then
            j_index = JR_indexOf(j_nextLine, 'Bus')
            if (((j_index >= 0) .and. (j_index < 4))) then
                jresult = .true.
                return
            end if
        end if
        jresult = .false.
        return
  end function
end module LinuxHardware_m

