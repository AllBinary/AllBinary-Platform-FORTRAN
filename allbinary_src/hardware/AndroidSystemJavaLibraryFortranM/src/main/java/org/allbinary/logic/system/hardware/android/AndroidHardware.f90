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
! package org.allbinary.logic.system.hardware.android
module AndroidHardware_m
  use JR_m
  use Closeable_m
  use FileReader_m
  use LineNumberReader_m
  use NullCloseable_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use HardwareInterface_m
  use UnknownHardware_m
  use HardwareComponentInterface_m
  use CommonSeps_m
  use CommonStrings_m
  use ABHashtable_m
  use BasicArrayList_m
  use BasicArrayListD_m
  implicit none

  type, extends(HardwareInterface) :: AndroidHardware
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(BasicArrayList), pointer :: f_componentInterfaceVector => null()
    character(len=:), allocatable :: f_PROC_BUS_INPUT_DIRECTORY
    character(len=:), allocatable :: f_DEVICES
    integer(4) :: f_MINHARDWARE = 0
  contains
    procedure :: jm_init_1 => AndroidHardware_jm_init_1
    procedure :: jm_get_1 => AndroidHardware_jm_get_1
    procedure :: jm_getComponent_1 => AndroidHardware_jm_getComponent_1
    procedure :: jm_toString_0 => AndroidHardware_jm_toString_0
    procedure :: jm_compareTo_1 => AndroidHardware_jm_compareTo_1
    procedure :: jm_difference_1 => AndroidHardware_jm_difference_1
  end type


contains

  function AndroidHardware_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidHardware), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidHardware)
      jresult => object
    end select
  end function

  recursive function AndroidHardware_jnew_0() result(this)
    class(AndroidHardware), pointer :: this
    integer(4) :: j_size
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AndroidHardware'
    this%f_PROC_BUS_INPUT_DIRECTORY = ''
    this%f_DEVICES = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_componentInterfaceVector => BasicArrayListD_jnew_0()
    this%f_PROC_BUS_INPUT_DIRECTORY = '/proc/bus/input/'
    this%f_DEVICES = (this%f_PROC_BUS_INPUT_DIRECTORY // 'devices/')
    this%f_MINHARDWARE = 3
        call this%jm_init_1(this%f_DEVICES)
        j_size = this%f_componentInterfaceVector%jm_size_0()
        if ((j_size < this%f_MINHARDWARE)) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function

  recursive subroutine AndroidHardware_jm_init_1(this, j_filePath)
    class(AndroidHardware), target :: this
    character(len=*), intent(in) :: j_filePath
    class(JObject), pointer :: j_lineNumberReader
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_lineNumberReader => NullCloseable_jstatic_NULL_CLOSEABLE()
        continue ! try
            j_lineNumberReader => this%jm_get_1(j_filePath)
            if (associated(j_lineNumberReader)) then
                call j_lineNumberReader%jm_close_0()
            end if
  end subroutine

  recursive function AndroidHardware_jm_get_1(this, j_filePath) result(jresult)
    class(AndroidHardware), target :: this
    character(len=*), intent(in) :: j_filePath
    class(LineNumberReader), pointer :: jresult
    class(FileReader), pointer :: j_pciFile
    class(LineNumberReader), pointer :: j_lineNumberReader
    character(len=:), allocatable :: j_nextLine
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_componentInterfaceVector => BasicArrayListD_jnew_0()
        j_pciFile => FileReader_jnew_1(j_filePath)
        j_lineNumberReader => LineNumberReader_jnew_1(j_pciFile)
        call this%f_logUtil%jm_putF_3('File Found', this, this%f_commonStrings%f_CONSTRUCTOR)
        j_nextLine = j_lineNumberReader%jm_readLine_0()
        do while (.true.)
            j_nextLine = j_lineNumberReader%jm_readLine_0()
            jdiscardBoolean = this%f_componentInterfaceVector%jm_add_1(UnknownHardware_jnew_1(j_nextLine))
        end do
        jresult => j_lineNumberReader
        return
  end function

  recursive function AndroidHardware_jm_getComponent_1(this, j_index) result(jresult)
    class(AndroidHardware), target :: this
    integer(4), value :: j_index
    class(HardwareComponentInterface), pointer :: jresult
        jresult => HardwareComponentInterface_jcast(this%f_componentInterfaceVector%jm_get_1(j_index))
        return
  end function

  recursive function AndroidHardware_jm_toString_0(this) result(jresult)
    class(AndroidHardware), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuilder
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
        j_stringBuilder => StringMaker_jnew_0()
        j_size = this%f_componentInterfaceVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_componentInterface => HardwareComponentInterface_jcast(this%f_componentInterfaceVector%jm_get_1(j_index))
            jdiscardRef => j_stringBuilder%jm_append_1(j_componentInterface%jm_toString_0())
            jtemp1 => CommonSeps_jm_getInstance_0()
            jdiscardRef => j_stringBuilder%jm_append_1(jtemp1%f_NEW_LINE)
            j_index = j_index + 1
        end do
        jresult = j_stringBuilder%jm_toString_0()
        return
  end function

  recursive function AndroidHardware_jm_compareTo_1(this, j_hardwareInterface) result(jresult)
    class(AndroidHardware), target :: this
    class(HardwareInterface), target, optional :: j_hardwareInterface
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function AndroidHardware_jm_difference_1(this, j_hardwareInterface) result(jresult)
    class(AndroidHardware), target :: this
    class(HardwareInterface), target, optional :: j_hardwareInterface
    class(ABHashtable), pointer :: jresult
    class(StdUtil), pointer :: jtemp2
        jtemp2 => StdUtil_jm_getInstance_0()
        jresult => jtemp2%f_NULL_TABLE
        return
  end function
end module AndroidHardware_m

