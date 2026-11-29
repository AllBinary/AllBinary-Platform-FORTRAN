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
! package org.allbinary.globals
module FREEBLISKET_PATH_GLOBALS_m
  use JR_m
  use AbPathData_m
  use StringMaker_m
  use PATH_GLOBALS_m
  implicit none

  type, extends(JObject) :: FREEBLISKET_PATH_GLOBALS
    character(len=:), allocatable :: f_INSTALLPATH
    character(len=:), allocatable :: f_XSLPATH
    character(len=:), allocatable :: f_TEMPLATEPATH
    character(len=:), allocatable :: f_STYLEPATH
    character(len=:), allocatable :: f_THEMEPATH
    character(len=:), allocatable :: f_DBINITPATH
    character(len=:), allocatable :: f_LINEDATAPATH
    character(len=:), allocatable :: f_CONFIGURATIONPATH
    character(len=:), allocatable :: f_USERCONFIGURATIONPATH
    character(len=:), allocatable :: f_CONTEXTCONFIGURATIONPATH
    character(len=:), allocatable :: f_LICENSEERRORPAGE
    character(len=:), allocatable :: f_ERRORPAGE
  end type

  class(FREEBLISKET_PATH_GLOBALS), pointer, save :: FREEBLISKET_PATH_GLOBALS_jcell_instance => null()
  logical, save :: FREEBLISKET_PATH_GLOBALS_jset_instance = .false.

contains

  function FREEBLISKET_PATH_GLOBALS_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FREEBLISKET_PATH_GLOBALS)
      jresult => object
    end select
  end function

  function FREEBLISKET_PATH_GLOBALS_jstatic_instance() result(jresult)
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jresult
    if (.not. FREEBLISKET_PATH_GLOBALS_jset_instance) then
      FREEBLISKET_PATH_GLOBALS_jset_instance = .true.
      FREEBLISKET_PATH_GLOBALS_jcell_instance => FREEBLISKET_PATH_GLOBALS_jnew_0()
    end if
    jresult => FREEBLISKET_PATH_GLOBALS_jcell_instance
  end function

  subroutine FREEBLISKET_PATH_GLOBALS_jsetstatic_instance(jvalue)
    class(FREEBLISKET_PATH_GLOBALS), target, optional :: jvalue
    FREEBLISKET_PATH_GLOBALS_jset_instance = .true.
    if (present(jvalue)) then
      FREEBLISKET_PATH_GLOBALS_jcell_instance => jvalue
    else
      FREEBLISKET_PATH_GLOBALS_jcell_instance => null()
    end if
  end subroutine

  recursive function FREEBLISKET_PATH_GLOBALS_jnew_0() result(this)
    class(FREEBLISKET_PATH_GLOBALS), pointer :: this
    class(StringMaker), pointer :: j_stringBuffer
    class(AbPathData), pointer :: jtemp8
    class(PATH_GLOBALS), pointer :: jtemp9
    class(AbPathData), pointer :: jtemp10
    class(AbPathData), pointer :: jtemp11
    class(AbPathData), pointer :: jtemp12
    class(AbPathData), pointer :: jtemp13
    class(AbPathData), pointer :: jtemp1
    class(AbPathData), pointer :: jtemp2
    class(AbPathData), pointer :: jtemp3
    class(PATH_GLOBALS), pointer :: jtemp4
    class(AbPathData), pointer :: jtemp5
    class(PATH_GLOBALS), pointer :: jtemp6
    class(AbPathData), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'FREEBLISKET_PATH_GLOBALS'
    this%f_INSTALLPATH = ''
    this%f_XSLPATH = ''
    this%f_TEMPLATEPATH = ''
    this%f_STYLEPATH = ''
    this%f_THEMEPATH = ''
    this%f_DBINITPATH = ''
    this%f_LINEDATAPATH = ''
    this%f_CONFIGURATIONPATH = ''
    this%f_USERCONFIGURATIONPATH = ''
    this%f_CONTEXTCONFIGURATIONPATH = ''
    this%f_LICENSEERRORPAGE = ''
    this%f_ERRORPAGE = ''
    
    
    jtemp1 => AbPathData_jm_getInstance_0()
    this%f_TEMPLATEPATH = ('template' // jtemp1%f_SEPARATOR)
    jtemp2 => AbPathData_jm_getInstance_0()
    this%f_STYLEPATH = ((this%f_TEMPLATEPATH // 'style') // jtemp2%f_SEPARATOR)
    jtemp3 => AbPathData_jm_getInstance_0()
    this%f_THEMEPATH = ((this%f_STYLEPATH // 'theme') // jtemp3%f_SEPARATOR)
    jtemp4 => PATH_GLOBALS_jm_getInstance_0()
    jtemp5 => AbPathData_jm_getInstance_0()
    this%f_DBINITPATH = ((jtemp4%f_INIT_PATH // 'db') // jtemp5%f_SEPARATOR)
    jtemp6 => PATH_GLOBALS_jm_getInstance_0()
    jtemp7 => AbPathData_jm_getInstance_0()
    this%f_LINEDATAPATH = ((jtemp6%f_INIT_PATH // 'lineData') // jtemp7%f_SEPARATOR)
    
    
    
    this%f_LICENSEERRORPAGE = 'LicensingError.jsp'
    this%f_ERRORPAGE = 'Error.jsp'
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('install')
        jtemp8 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp8%f_SEPARATOR)
        this%f_INSTALLPATH = j_stringBuffer%jm_toString_0()
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jtemp9 => PATH_GLOBALS_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp9%f_INIT_PATH)
        jdiscardRef => j_stringBuffer%jm_append_1('views')
        jtemp10 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp10%f_SEPARATOR)
        this%f_XSLPATH = j_stringBuffer%jm_toString_0()
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_XSLPATH)
        jdiscardRef => j_stringBuffer%jm_append_1('configuration')
        jtemp11 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp11%f_SEPARATOR)
        this%f_CONFIGURATIONPATH = j_stringBuffer%jm_toString_0()
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_CONFIGURATIONPATH)
        jdiscardRef => j_stringBuffer%jm_append_1('user')
        jtemp12 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp12%f_SEPARATOR)
        this%f_USERCONFIGURATIONPATH = j_stringBuffer%jm_toString_0()
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_CONFIGURATIONPATH)
        jdiscardRef => j_stringBuffer%jm_append_1('context')
        jtemp13 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp13%f_SEPARATOR)
        this%f_CONTEXTCONFIGURATIONPATH = j_stringBuffer%jm_toString_0()
        jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
  end function

  recursive function FREEBLISKET_PATH_GLOBALS_jm_getInstance_0() result(jresult)
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jresult
        jresult => FREEBLISKET_PATH_GLOBALS_jstatic_instance()
        return
  end function
end module FREEBLISKET_PATH_GLOBALS_m

