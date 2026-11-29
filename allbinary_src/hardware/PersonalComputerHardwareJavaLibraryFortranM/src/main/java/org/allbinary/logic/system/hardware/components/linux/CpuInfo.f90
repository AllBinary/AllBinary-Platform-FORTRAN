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
module CpuInfo_m
  use JR_m
  implicit none

  type, extends(JObject) :: CpuInfo
    character(len=:), allocatable :: f_name
  contains
    procedure :: jm_toString_0 => CpuInfo_jm_toString_0
  end type

  class(CpuInfo), pointer, save :: CpuInfo_jcell_PROCESSOR => null()
  logical, save :: CpuInfo_jset_PROCESSOR = .false.
  class(CpuInfo), pointer, save :: CpuInfo_jcell_VENDORID => null()
  logical, save :: CpuInfo_jset_VENDORID = .false.
  class(CpuInfo), pointer, save :: CpuInfo_jcell_CPUFAMILY => null()
  logical, save :: CpuInfo_jset_CPUFAMILY = .false.
  class(CpuInfo), pointer, save :: CpuInfo_jcell_MODEL => null()
  logical, save :: CpuInfo_jset_MODEL = .false.
  class(CpuInfo), pointer, save :: CpuInfo_jcell_MODELNAME => null()
  logical, save :: CpuInfo_jset_MODELNAME = .false.
  class(CpuInfo), pointer, save :: CpuInfo_jcell_STEPPING => null()
  logical, save :: CpuInfo_jset_STEPPING = .false.
  class(CpuInfo), pointer, save :: CpuInfo_jcell_CPUMHZ => null()
  logical, save :: CpuInfo_jset_CPUMHZ = .false.
  class(CpuInfo), pointer, save :: CpuInfo_jcell_CACHESIZE => null()
  logical, save :: CpuInfo_jset_CACHESIZE = .false.
  class(CpuInfo), pointer, save :: CpuInfo_jcell_FDIVBUG => null()
  logical, save :: CpuInfo_jset_FDIVBUG = .false.
  class(CpuInfo), pointer, save :: CpuInfo_jcell_HLTBUG => null()
  logical, save :: CpuInfo_jset_HLTBUG = .false.
  class(CpuInfo), pointer, save :: CpuInfo_jcell_F00FBUG => null()
  logical, save :: CpuInfo_jset_F00FBUG = .false.
  class(CpuInfo), pointer, save :: CpuInfo_jcell_COMABUG => null()
  logical, save :: CpuInfo_jset_COMABUG = .false.
  class(CpuInfo), pointer, save :: CpuInfo_jcell_FPU => null()
  logical, save :: CpuInfo_jset_FPU = .false.
  class(CpuInfo), pointer, save :: CpuInfo_jcell_FPUEXCEPTION => null()
  logical, save :: CpuInfo_jset_FPUEXCEPTION = .false.
  class(CpuInfo), pointer, save :: CpuInfo_jcell_CPUIDLEVEL => null()
  logical, save :: CpuInfo_jset_CPUIDLEVEL = .false.
  class(CpuInfo), pointer, save :: CpuInfo_jcell_WP => null()
  logical, save :: CpuInfo_jset_WP = .false.
  class(CpuInfo), pointer, save :: CpuInfo_jcell_FLAGS => null()
  logical, save :: CpuInfo_jset_FLAGS = .false.
  class(CpuInfo), pointer, save :: CpuInfo_jcell_BOGOMIPS => null()
  logical, save :: CpuInfo_jset_BOGOMIPS = .false.

contains

  function CpuInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CpuInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CpuInfo)
      jresult => object
    end select
  end function

  function CpuInfo_jstatic_PROCESSOR() result(jresult)
    class(CpuInfo), pointer :: jresult
    if (.not. CpuInfo_jset_PROCESSOR) then
      CpuInfo_jset_PROCESSOR = .true.
      CpuInfo_jcell_PROCESSOR => CpuInfo_jnew_1('processor')
    end if
    jresult => CpuInfo_jcell_PROCESSOR
  end function

  subroutine CpuInfo_jsetstatic_PROCESSOR(jvalue)
    class(CpuInfo), target, optional :: jvalue
    CpuInfo_jset_PROCESSOR = .true.
    if (present(jvalue)) then
      CpuInfo_jcell_PROCESSOR => jvalue
    else
      CpuInfo_jcell_PROCESSOR => null()
    end if
  end subroutine

  function CpuInfo_jstatic_VENDORID() result(jresult)
    class(CpuInfo), pointer :: jresult
    if (.not. CpuInfo_jset_VENDORID) then
      CpuInfo_jset_VENDORID = .true.
      CpuInfo_jcell_VENDORID => CpuInfo_jnew_1('vendor_id')
    end if
    jresult => CpuInfo_jcell_VENDORID
  end function

  subroutine CpuInfo_jsetstatic_VENDORID(jvalue)
    class(CpuInfo), target, optional :: jvalue
    CpuInfo_jset_VENDORID = .true.
    if (present(jvalue)) then
      CpuInfo_jcell_VENDORID => jvalue
    else
      CpuInfo_jcell_VENDORID => null()
    end if
  end subroutine

  function CpuInfo_jstatic_CPUFAMILY() result(jresult)
    class(CpuInfo), pointer :: jresult
    if (.not. CpuInfo_jset_CPUFAMILY) then
      CpuInfo_jset_CPUFAMILY = .true.
      CpuInfo_jcell_CPUFAMILY => CpuInfo_jnew_1('cpu family')
    end if
    jresult => CpuInfo_jcell_CPUFAMILY
  end function

  subroutine CpuInfo_jsetstatic_CPUFAMILY(jvalue)
    class(CpuInfo), target, optional :: jvalue
    CpuInfo_jset_CPUFAMILY = .true.
    if (present(jvalue)) then
      CpuInfo_jcell_CPUFAMILY => jvalue
    else
      CpuInfo_jcell_CPUFAMILY => null()
    end if
  end subroutine

  function CpuInfo_jstatic_MODEL() result(jresult)
    class(CpuInfo), pointer :: jresult
    if (.not. CpuInfo_jset_MODEL) then
      CpuInfo_jset_MODEL = .true.
      CpuInfo_jcell_MODEL => CpuInfo_jnew_1('model')
    end if
    jresult => CpuInfo_jcell_MODEL
  end function

  subroutine CpuInfo_jsetstatic_MODEL(jvalue)
    class(CpuInfo), target, optional :: jvalue
    CpuInfo_jset_MODEL = .true.
    if (present(jvalue)) then
      CpuInfo_jcell_MODEL => jvalue
    else
      CpuInfo_jcell_MODEL => null()
    end if
  end subroutine

  function CpuInfo_jstatic_MODELNAME() result(jresult)
    class(CpuInfo), pointer :: jresult
    if (.not. CpuInfo_jset_MODELNAME) then
      CpuInfo_jset_MODELNAME = .true.
      CpuInfo_jcell_MODELNAME => CpuInfo_jnew_1('model name')
    end if
    jresult => CpuInfo_jcell_MODELNAME
  end function

  subroutine CpuInfo_jsetstatic_MODELNAME(jvalue)
    class(CpuInfo), target, optional :: jvalue
    CpuInfo_jset_MODELNAME = .true.
    if (present(jvalue)) then
      CpuInfo_jcell_MODELNAME => jvalue
    else
      CpuInfo_jcell_MODELNAME => null()
    end if
  end subroutine

  function CpuInfo_jstatic_STEPPING() result(jresult)
    class(CpuInfo), pointer :: jresult
    if (.not. CpuInfo_jset_STEPPING) then
      CpuInfo_jset_STEPPING = .true.
      CpuInfo_jcell_STEPPING => CpuInfo_jnew_1('stepping')
    end if
    jresult => CpuInfo_jcell_STEPPING
  end function

  subroutine CpuInfo_jsetstatic_STEPPING(jvalue)
    class(CpuInfo), target, optional :: jvalue
    CpuInfo_jset_STEPPING = .true.
    if (present(jvalue)) then
      CpuInfo_jcell_STEPPING => jvalue
    else
      CpuInfo_jcell_STEPPING => null()
    end if
  end subroutine

  function CpuInfo_jstatic_CPUMHZ() result(jresult)
    class(CpuInfo), pointer :: jresult
    if (.not. CpuInfo_jset_CPUMHZ) then
      CpuInfo_jset_CPUMHZ = .true.
      CpuInfo_jcell_CPUMHZ => CpuInfo_jnew_1('cpu MHz')
    end if
    jresult => CpuInfo_jcell_CPUMHZ
  end function

  subroutine CpuInfo_jsetstatic_CPUMHZ(jvalue)
    class(CpuInfo), target, optional :: jvalue
    CpuInfo_jset_CPUMHZ = .true.
    if (present(jvalue)) then
      CpuInfo_jcell_CPUMHZ => jvalue
    else
      CpuInfo_jcell_CPUMHZ => null()
    end if
  end subroutine

  function CpuInfo_jstatic_CACHESIZE() result(jresult)
    class(CpuInfo), pointer :: jresult
    if (.not. CpuInfo_jset_CACHESIZE) then
      CpuInfo_jset_CACHESIZE = .true.
      CpuInfo_jcell_CACHESIZE => CpuInfo_jnew_1('cache size')
    end if
    jresult => CpuInfo_jcell_CACHESIZE
  end function

  subroutine CpuInfo_jsetstatic_CACHESIZE(jvalue)
    class(CpuInfo), target, optional :: jvalue
    CpuInfo_jset_CACHESIZE = .true.
    if (present(jvalue)) then
      CpuInfo_jcell_CACHESIZE => jvalue
    else
      CpuInfo_jcell_CACHESIZE => null()
    end if
  end subroutine

  function CpuInfo_jstatic_FDIVBUG() result(jresult)
    class(CpuInfo), pointer :: jresult
    if (.not. CpuInfo_jset_FDIVBUG) then
      CpuInfo_jset_FDIVBUG = .true.
      CpuInfo_jcell_FDIVBUG => CpuInfo_jnew_1('fdiv_bug')
    end if
    jresult => CpuInfo_jcell_FDIVBUG
  end function

  subroutine CpuInfo_jsetstatic_FDIVBUG(jvalue)
    class(CpuInfo), target, optional :: jvalue
    CpuInfo_jset_FDIVBUG = .true.
    if (present(jvalue)) then
      CpuInfo_jcell_FDIVBUG => jvalue
    else
      CpuInfo_jcell_FDIVBUG => null()
    end if
  end subroutine

  function CpuInfo_jstatic_HLTBUG() result(jresult)
    class(CpuInfo), pointer :: jresult
    if (.not. CpuInfo_jset_HLTBUG) then
      CpuInfo_jset_HLTBUG = .true.
      CpuInfo_jcell_HLTBUG => CpuInfo_jnew_1('hlt_bug')
    end if
    jresult => CpuInfo_jcell_HLTBUG
  end function

  subroutine CpuInfo_jsetstatic_HLTBUG(jvalue)
    class(CpuInfo), target, optional :: jvalue
    CpuInfo_jset_HLTBUG = .true.
    if (present(jvalue)) then
      CpuInfo_jcell_HLTBUG => jvalue
    else
      CpuInfo_jcell_HLTBUG => null()
    end if
  end subroutine

  function CpuInfo_jstatic_F00FBUG() result(jresult)
    class(CpuInfo), pointer :: jresult
    if (.not. CpuInfo_jset_F00FBUG) then
      CpuInfo_jset_F00FBUG = .true.
      CpuInfo_jcell_F00FBUG => CpuInfo_jnew_1('f00f_bug')
    end if
    jresult => CpuInfo_jcell_F00FBUG
  end function

  subroutine CpuInfo_jsetstatic_F00FBUG(jvalue)
    class(CpuInfo), target, optional :: jvalue
    CpuInfo_jset_F00FBUG = .true.
    if (present(jvalue)) then
      CpuInfo_jcell_F00FBUG => jvalue
    else
      CpuInfo_jcell_F00FBUG => null()
    end if
  end subroutine

  function CpuInfo_jstatic_COMABUG() result(jresult)
    class(CpuInfo), pointer :: jresult
    if (.not. CpuInfo_jset_COMABUG) then
      CpuInfo_jset_COMABUG = .true.
      CpuInfo_jcell_COMABUG => CpuInfo_jnew_1('coma_bug')
    end if
    jresult => CpuInfo_jcell_COMABUG
  end function

  subroutine CpuInfo_jsetstatic_COMABUG(jvalue)
    class(CpuInfo), target, optional :: jvalue
    CpuInfo_jset_COMABUG = .true.
    if (present(jvalue)) then
      CpuInfo_jcell_COMABUG => jvalue
    else
      CpuInfo_jcell_COMABUG => null()
    end if
  end subroutine

  function CpuInfo_jstatic_FPU() result(jresult)
    class(CpuInfo), pointer :: jresult
    if (.not. CpuInfo_jset_FPU) then
      CpuInfo_jset_FPU = .true.
      CpuInfo_jcell_FPU => CpuInfo_jnew_1('fpu')
    end if
    jresult => CpuInfo_jcell_FPU
  end function

  subroutine CpuInfo_jsetstatic_FPU(jvalue)
    class(CpuInfo), target, optional :: jvalue
    CpuInfo_jset_FPU = .true.
    if (present(jvalue)) then
      CpuInfo_jcell_FPU => jvalue
    else
      CpuInfo_jcell_FPU => null()
    end if
  end subroutine

  function CpuInfo_jstatic_FPUEXCEPTION() result(jresult)
    class(CpuInfo), pointer :: jresult
    if (.not. CpuInfo_jset_FPUEXCEPTION) then
      CpuInfo_jset_FPUEXCEPTION = .true.
      CpuInfo_jcell_FPUEXCEPTION => CpuInfo_jnew_1('fpu_exception')
    end if
    jresult => CpuInfo_jcell_FPUEXCEPTION
  end function

  subroutine CpuInfo_jsetstatic_FPUEXCEPTION(jvalue)
    class(CpuInfo), target, optional :: jvalue
    CpuInfo_jset_FPUEXCEPTION = .true.
    if (present(jvalue)) then
      CpuInfo_jcell_FPUEXCEPTION => jvalue
    else
      CpuInfo_jcell_FPUEXCEPTION => null()
    end if
  end subroutine

  function CpuInfo_jstatic_CPUIDLEVEL() result(jresult)
    class(CpuInfo), pointer :: jresult
    if (.not. CpuInfo_jset_CPUIDLEVEL) then
      CpuInfo_jset_CPUIDLEVEL = .true.
      CpuInfo_jcell_CPUIDLEVEL => CpuInfo_jnew_1('cache size')
    end if
    jresult => CpuInfo_jcell_CPUIDLEVEL
  end function

  subroutine CpuInfo_jsetstatic_CPUIDLEVEL(jvalue)
    class(CpuInfo), target, optional :: jvalue
    CpuInfo_jset_CPUIDLEVEL = .true.
    if (present(jvalue)) then
      CpuInfo_jcell_CPUIDLEVEL => jvalue
    else
      CpuInfo_jcell_CPUIDLEVEL => null()
    end if
  end subroutine

  function CpuInfo_jstatic_WP() result(jresult)
    class(CpuInfo), pointer :: jresult
    if (.not. CpuInfo_jset_WP) then
      CpuInfo_jset_WP = .true.
      CpuInfo_jcell_WP => CpuInfo_jnew_1('yes')
    end if
    jresult => CpuInfo_jcell_WP
  end function

  subroutine CpuInfo_jsetstatic_WP(jvalue)
    class(CpuInfo), target, optional :: jvalue
    CpuInfo_jset_WP = .true.
    if (present(jvalue)) then
      CpuInfo_jcell_WP => jvalue
    else
      CpuInfo_jcell_WP => null()
    end if
  end subroutine

  function CpuInfo_jstatic_FLAGS() result(jresult)
    class(CpuInfo), pointer :: jresult
    if (.not. CpuInfo_jset_FLAGS) then
      CpuInfo_jset_FLAGS = .true.
      CpuInfo_jcell_FLAGS => CpuInfo_jnew_1('flags')
    end if
    jresult => CpuInfo_jcell_FLAGS
  end function

  subroutine CpuInfo_jsetstatic_FLAGS(jvalue)
    class(CpuInfo), target, optional :: jvalue
    CpuInfo_jset_FLAGS = .true.
    if (present(jvalue)) then
      CpuInfo_jcell_FLAGS => jvalue
    else
      CpuInfo_jcell_FLAGS => null()
    end if
  end subroutine

  function CpuInfo_jstatic_BOGOMIPS() result(jresult)
    class(CpuInfo), pointer :: jresult
    if (.not. CpuInfo_jset_BOGOMIPS) then
      CpuInfo_jset_BOGOMIPS = .true.
      CpuInfo_jcell_BOGOMIPS => CpuInfo_jnew_1('bogomips')
    end if
    jresult => CpuInfo_jcell_BOGOMIPS
  end function

  subroutine CpuInfo_jsetstatic_BOGOMIPS(jvalue)
    class(CpuInfo), target, optional :: jvalue
    CpuInfo_jset_BOGOMIPS = .true.
    if (present(jvalue)) then
      CpuInfo_jcell_BOGOMIPS => jvalue
    else
      CpuInfo_jcell_BOGOMIPS => null()
    end if
  end subroutine

  recursive function CpuInfo_jnew_1(j_name) result(this)
    character(len=*), intent(in) :: j_name
    class(CpuInfo), pointer :: this
    allocate(this)
    this%jclass = 'CpuInfo'
    this%f_name = ''
    
        this%f_name = j_name
  end function

  recursive function CpuInfo_jm_toString_0(this) result(jresult)
    class(CpuInfo), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function
end module CpuInfo_m

