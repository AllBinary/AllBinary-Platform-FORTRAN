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
module Cpu_m
  use JR_m
  use FileReader_m
  use LineNumberReader_m
  use HashMap_m
  use StdUtil_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AbFile_m
  use FilePathData_m
  use SubDirectory_m
  use StringMaker_m
  use CpuInterface_m
  use HardwareComponentInterface_m
  use CommonLabels_m
  use CommonSeps_m
  use CommonStrings_m
  use BasicArrayList_m
  use CpuInfo_m
  implicit none

  type, extends(CpuInterface) :: Cpu
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    character(len=:), allocatable :: f_CPUFILE
    class(HashMap), pointer :: f_cpuHashMap => null()
  contains
    procedure :: jm_init_1 => Cpu_jm_init_1
    procedure :: jm_init_2 => Cpu_jm_init_2
    procedure :: jm_getProcessor_0 => Cpu_jm_getProcessor_0
    procedure :: jm_getVendorId_0 => Cpu_jm_getVendorId_0
    procedure :: jm_getCpuFamily_0 => Cpu_jm_getCpuFamily_0
    procedure :: jm_getModel_0 => Cpu_jm_getModel_0
    procedure :: jm_getModelName_0 => Cpu_jm_getModelName_0
    procedure :: jm_getStepping_0 => Cpu_jm_getStepping_0
    procedure :: jm_getCpuSpeed_0 => Cpu_jm_getCpuSpeed_0
    procedure :: jm_getCacheSize_0 => Cpu_jm_getCacheSize_0
    procedure :: jm_compareTo_1 => Cpu_jm_compareTo_1
    procedure :: jm_compareTo_1b => Cpu_jm_compareTo_1b
    procedure :: jm_toString_0 => Cpu_jm_toString_0
  end type

  ! Cpu used as a HardwareComponentInterface
  type, extends(HardwareComponentInterface) :: Cpu_jas_HardwareComponentInterface
    class(Cpu), pointer :: jtarget => null()
  contains
    procedure :: jm_compareTo_1 => Cpu_jas_HardwareComponentInterface_jm_compareTo_1
    procedure :: jm_compareTo_1b => Cpu_jas_HardwareComponentInterface_jm_compareTo_1b
    procedure :: jm_toString_0 => Cpu_jas_HardwareComponentInterface_jm_toString_0
  end type


contains

  function Cpu_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Cpu), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Cpu)
      jresult => object
    class is (Cpu_jas_HardwareComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function Cpu_jas_HardwareComponentInterface_jnew(object) result(jresult)
    class(Cpu), target :: object
    class(Cpu_jas_HardwareComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'Cpu'
    jresult%jtarget => object
  end function

  recursive function Cpu_jas_HardwareComponentInterface_jm_compareTo_1(this, j_componentInterface) result(jresult)
    class(Cpu_jas_HardwareComponentInterface), target :: this
    class(CpuInterface), target, optional :: j_componentInterface
    logical :: jresult
    jresult = this%jtarget%jm_compareTo_1(j_componentInterface)
  end function

  recursive function Cpu_jas_HardwareComponentInterface_jm_compareTo_1b(this, j_componentInterface) result(jresult)
    class(Cpu_jas_HardwareComponentInterface), target :: this
    class(HardwareComponentInterface), target, optional :: j_componentInterface
    logical :: jresult
    jresult = this%jtarget%jm_compareTo_1b(j_componentInterface)
  end function

  recursive function Cpu_jas_HardwareComponentInterface_jm_toString_0(this) result(jresult)
    class(Cpu_jas_HardwareComponentInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_toString_0()
  end function

  recursive function Cpu_jnew_1(j_filePath) result(this)
    character(len=*), intent(in) :: j_filePath
    class(Cpu), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'Cpu'
    this%f_CPUFILE = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_CPUFILE = '/proc/cpuinfo'
    
        call this%jm_init_1(j_filePath)
  end function

  recursive function Cpu_jnew_0() result(this)
    class(Cpu), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'Cpu'
    this%f_CPUFILE = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_CPUFILE = '/proc/cpuinfo'
    
        call this%jm_init_1(this%f_CPUFILE)
  end function

  recursive subroutine Cpu_jm_init_1(this, j_filePath)
    class(Cpu), target :: this
    character(len=*), intent(in) :: j_filePath
    class(LineNumberReader), pointer :: j_lineNumberReader
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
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

  recursive subroutine Cpu_jm_init_2(this, j_lineNumberReader, j_filePath)
    class(Cpu), target :: this
    class(LineNumberReader), target, optional :: j_lineNumberReader
    class(LineNumberReader), pointer :: j_lineNumberReader_jlocal
    character(len=*), intent(in) :: j_filePath
    class(FileReader), pointer :: j_fileReader
    class(BasicArrayList), pointer :: j_fileVector
    class(AbFile), pointer :: j_file
    character(len=:), allocatable :: j_nextLine
    integer(4) :: j_index
    character(len=:), allocatable :: j_key
    integer(4) :: j_valueIndex
    character(len=:), allocatable :: j_value
    class(StdUtil), pointer :: jtemp5
    class(SubDirectory), pointer :: jtemp6
    class(FilePathData), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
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
            j_fileReader => FileReader_jnew_1(j_filePath)
            j_lineNumberReader_jlocal => LineNumberReader_jnew_1(j_fileReader)
            jtemp5 => StdUtil_jm_getInstance_0()
            this%f_cpuHashMap => jtemp5%jm_createHashMap_0()
            if ((.not. associated(j_lineNumberReader_jlocal))) then
                jtemp7 => FilePathData_jm_getInstance_0()
                jtemp6 => SubDirectory_jm_getInstance_0()
                j_fileVector => jtemp6%jm_search_2(j_filePath, AbFile_jm_createAbFile_1(jtemp7%f_PATH_START))
                associate (jstatic_N89816 => LogConfigTypes_jstatic_LOGGING())
                jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N89816%jm_contains_1(jtemp8%f_OS)) then
                    jtemp11 => StringMaker_jnew_0()
                    jtemp10 => jtemp11%jm_append_1('Cpu File BasicArrayList Size: ')
                    jtemp9 => jtemp10%jm_appendint_1(j_fileVector%jm_size_0())
                    call this%f_logUtil%jm_putF_3(jtemp9%jm_toString_0(), this, this%f_commonStrings%f_CONSTRUCTOR)
                end if
                end associate
                if ((.not. j_fileVector%jm_isEmpty_0())) then
                    j_file => AbFile_jcast(j_fileVector%jm_get_1(0))
                    j_lineNumberReader_jlocal => LineNumberReader_jnew_1(FileReader_jnew_1(j_file%jm_getPath_0()))
                end if
            end if
            if (associated(j_lineNumberReader_jlocal)) then
                j_nextLine = j_lineNumberReader_jlocal%jm_readLine_0()
                do while (.true.)
                    j_index = JR_indexOf(j_nextLine, iachar(':'))
                    if ((j_index >= 0)) then
                        j_key = JR_substring(j_nextLine, 0, j_index)
                        j_valueIndex = (j_index + 1)
                        j_value = JR_substring(j_nextLine, j_valueIndex, len(j_nextLine))
                        associate (jstatic_N90487 => CpuInfo_jstatic_PROCESSOR())
                        if ((JR_indexOf(j_key, JR_toString(jstatic_N90487)) >= 0)) then
                            jdiscardRef => this%f_cpuHashMap%jm_put_2(CpuInfo_jstatic_PROCESSOR(), j_value)
                        end if
                        end associate
                        associate (jstatic_N90593 => CpuInfo_jstatic_VENDORID())
                        if ((JR_indexOf(j_key, JR_toString(jstatic_N90593)) >= 0)) then
                            jdiscardRef => this%f_cpuHashMap%jm_put_2(CpuInfo_jstatic_VENDORID(), j_value)
                        end if
                        end associate
                        associate (jstatic_N90699 => CpuInfo_jstatic_CPUFAMILY())
                        if ((JR_indexOf(j_key, JR_toString(jstatic_N90699)) >= 0)) then
                            jdiscardRef => this%f_cpuHashMap%jm_put_2(CpuInfo_jstatic_CPUFAMILY(), j_value)
                        end if
                        end associate
                        associate (jstatic_N90805 => CpuInfo_jstatic_MODEL())
                        if ((JR_indexOf(j_key, JR_toString(jstatic_N90805)) >= 0)) then
                            jdiscardRef => this%f_cpuHashMap%jm_put_2(CpuInfo_jstatic_MODEL(), j_value)
                        end if
                        end associate
                        associate (jstatic_N90911 => CpuInfo_jstatic_MODELNAME())
                        if ((JR_indexOf(j_key, JR_toString(jstatic_N90911)) >= 0)) then
                            jdiscardRef => this%f_cpuHashMap%jm_put_2(CpuInfo_jstatic_MODELNAME(), j_value)
                        end if
                        end associate
                        associate (jstatic_N91017 => CpuInfo_jstatic_STEPPING())
                        if ((JR_indexOf(j_key, JR_toString(jstatic_N91017)) >= 0)) then
                            jdiscardRef => this%f_cpuHashMap%jm_put_2(CpuInfo_jstatic_STEPPING(), j_value)
                        end if
                        end associate
                        associate (jstatic_N91123 => CpuInfo_jstatic_CPUMHZ())
                        if ((JR_indexOf(j_key, JR_toString(jstatic_N91123)) >= 0)) then
                            jdiscardRef => this%f_cpuHashMap%jm_put_2(CpuInfo_jstatic_CPUMHZ(), j_value)
                        end if
                        end associate
                        associate (jstatic_N91229 => CpuInfo_jstatic_CACHESIZE())
                        if ((JR_indexOf(j_key, JR_toString(jstatic_N91229)) >= 0)) then
                            jdiscardRef => this%f_cpuHashMap%jm_put_2(CpuInfo_jstatic_CACHESIZE(), j_value)
                        end if
                        end associate
                    end if
                    j_nextLine = j_lineNumberReader_jlocal%jm_readLine_0()
                end do
            end if
            if (associated(j_lineNumberReader_jlocal)) then
                call j_lineNumberReader_jlocal%jm_close_0()
            end if
  end subroutine

  recursive function Cpu_jm_getProcessor_0(this) result(jresult)
    class(Cpu), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_cpuHashMap%jm_get_1(CpuInfo_jstatic_PROCESSOR()))
        return
  end function

  recursive function Cpu_jm_getVendorId_0(this) result(jresult)
    class(Cpu), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_cpuHashMap%jm_get_1(CpuInfo_jstatic_VENDORID()))
        return
  end function

  recursive function Cpu_jm_getCpuFamily_0(this) result(jresult)
    class(Cpu), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_cpuHashMap%jm_get_1(CpuInfo_jstatic_CPUFAMILY()))
        return
  end function

  recursive function Cpu_jm_getModel_0(this) result(jresult)
    class(Cpu), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_cpuHashMap%jm_get_1(CpuInfo_jstatic_MODEL()))
        return
  end function

  recursive function Cpu_jm_getModelName_0(this) result(jresult)
    class(Cpu), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_cpuHashMap%jm_get_1(CpuInfo_jstatic_MODELNAME()))
        return
  end function

  recursive function Cpu_jm_getStepping_0(this) result(jresult)
    class(Cpu), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_cpuHashMap%jm_get_1(CpuInfo_jstatic_STEPPING()))
        return
  end function

  recursive function Cpu_jm_getCpuSpeed_0(this) result(jresult)
    class(Cpu), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_cpuHashMap%jm_get_1(CpuInfo_jstatic_CPUMHZ()))
        return
  end function

  recursive function Cpu_jm_getCacheSize_0(this) result(jresult)
    class(Cpu), target :: this
    character(len=:), allocatable :: jresult
        jresult = JR_toString(this%f_cpuHashMap%jm_get_1(CpuInfo_jstatic_CACHESIZE()))
        return
  end function

  recursive function Cpu_jm_compareTo_1(this, j_cpuInterface) result(jresult)
    class(Cpu), target :: this
    class(CpuInterface), target, optional :: j_cpuInterface
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function Cpu_jm_compareTo_1b(this, j_cpuInterface) result(jresult)
    class(Cpu), target :: this
    class(HardwareComponentInterface), target, optional :: j_cpuInterface
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function Cpu_jm_toString_0(this) result(jresult)
    class(Cpu), target :: this
    character(len=:), allocatable :: jresult
    class(CommonLabels), pointer :: j_commonLabels
    class(CommonSeps), pointer :: j_commonSeps
    class(StringMaker), pointer :: j_stringMaker
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(StringMaker), pointer :: jtemp15
    class(StringMaker), pointer :: jtemp16
    class(StringMaker), pointer :: jtemp17
    class(StringMaker), pointer :: jtemp18
    class(StringMaker), pointer :: jtemp19
    class(StringMaker), pointer :: jtemp20
    class(StringMaker), pointer :: jtemp21
    class(StringMaker), pointer :: jtemp22
    class(StringMaker), pointer :: jtemp23
    class(StringMaker), pointer :: jtemp24
    class(StringMaker), pointer :: jtemp25
    class(StringMaker), pointer :: jtemp26
    class(StringMaker), pointer :: jtemp27
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonLabels => CommonLabels_jm_getInstance_0()
        j_commonSeps => CommonSeps_jm_getInstance_0()
        j_stringMaker => StringMaker_jnew_0()
        associate (jstatic_N92409 => CpuInfo_jstatic_PROCESSOR())
        jtemp13 => j_stringMaker%jm_append_1(JR_toString(jstatic_N92409))
        jtemp12 => jtemp13%jm_append_1(j_commonLabels%f_COLON_SEP)
        jdiscardRef => jtemp12%jm_append_1(this%jm_getProcessor_0())
        end associate
        jdiscardRef => j_stringMaker%jm_append_1(j_commonSeps%f_NEW_LINE)
        associate (jstatic_N92544 => CpuInfo_jstatic_VENDORID())
        jtemp15 => j_stringMaker%jm_append_1(JR_toString(jstatic_N92544))
        jtemp14 => jtemp15%jm_append_1(j_commonLabels%f_COLON_SEP)
        jdiscardRef => jtemp14%jm_append_1(this%jm_getVendorId_0())
        end associate
        jdiscardRef => j_stringMaker%jm_append_1(j_commonSeps%f_NEW_LINE)
        associate (jstatic_N92679 => CpuInfo_jstatic_CPUFAMILY())
        jtemp17 => j_stringMaker%jm_append_1(JR_toString(jstatic_N92679))
        jtemp16 => jtemp17%jm_append_1(j_commonLabels%f_COLON_SEP)
        jdiscardRef => jtemp16%jm_append_1(this%jm_getCpuFamily_0())
        end associate
        jdiscardRef => j_stringMaker%jm_append_1(j_commonSeps%f_NEW_LINE)
        associate (jstatic_N92814 => CpuInfo_jstatic_MODEL())
        jtemp19 => j_stringMaker%jm_append_1(JR_toString(jstatic_N92814))
        jtemp18 => jtemp19%jm_append_1(j_commonLabels%f_COLON_SEP)
        jdiscardRef => jtemp18%jm_append_1(this%jm_getModel_0())
        end associate
        jdiscardRef => j_stringMaker%jm_append_1(j_commonSeps%f_NEW_LINE)
        associate (jstatic_N92949 => CpuInfo_jstatic_MODELNAME())
        jtemp21 => j_stringMaker%jm_append_1(JR_toString(jstatic_N92949))
        jtemp20 => jtemp21%jm_append_1(j_commonLabels%f_COLON_SEP)
        jdiscardRef => jtemp20%jm_append_1(this%jm_getModelName_0())
        end associate
        jdiscardRef => j_stringMaker%jm_append_1(j_commonSeps%f_NEW_LINE)
        associate (jstatic_N93084 => CpuInfo_jstatic_STEPPING())
        jtemp23 => j_stringMaker%jm_append_1(JR_toString(jstatic_N93084))
        jtemp22 => jtemp23%jm_append_1(j_commonLabels%f_COLON_SEP)
        jdiscardRef => jtemp22%jm_append_1(this%jm_getStepping_0())
        end associate
        jdiscardRef => j_stringMaker%jm_append_1(j_commonSeps%f_NEW_LINE)
        associate (jstatic_N93219 => CpuInfo_jstatic_CPUMHZ())
        jtemp25 => j_stringMaker%jm_append_1(JR_toString(jstatic_N93219))
        jtemp24 => jtemp25%jm_append_1(j_commonLabels%f_COLON_SEP)
        jdiscardRef => jtemp24%jm_append_1(this%jm_getCpuSpeed_0())
        end associate
        jdiscardRef => j_stringMaker%jm_append_1(j_commonSeps%f_NEW_LINE)
        associate (jstatic_N93354 => CpuInfo_jstatic_CACHESIZE())
        jtemp27 => j_stringMaker%jm_append_1(JR_toString(jstatic_N93354))
        jtemp26 => jtemp27%jm_append_1(j_commonLabels%f_COLON_SEP)
        jdiscardRef => jtemp26%jm_append_1(this%jm_getCacheSize_0())
        end associate
        jresult = j_stringMaker%jm_toString_0()
        return
  end function
end module Cpu_m

