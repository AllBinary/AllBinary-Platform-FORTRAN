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
! package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
module LogoData_m
  use JR_m
  implicit none

  type, extends(JObject) :: LogoData
    character(len=:), allocatable :: f_NAME
    character(len=:), allocatable :: f_IMAGEPATH
    character(len=:), allocatable :: f_IMAGEFILENAME
    character(len=:), allocatable :: f_IMAGE
  end type

  class(LogoData), pointer, save :: LogoData_jcell_instance => null()
  logical, save :: LogoData_jset_instance = .false.

contains

  function LogoData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogoData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogoData)
      jresult => object
    end select
  end function

  function LogoData_jstatic_instance() result(jresult)
    class(LogoData), pointer :: jresult
    if (.not. LogoData_jset_instance) then
      LogoData_jset_instance = .true.
      LogoData_jcell_instance => LogoData_jnew_0()
    end if
    jresult => LogoData_jcell_instance
  end function

  subroutine LogoData_jsetstatic_instance(jvalue)
    class(LogoData), target, optional :: jvalue
    LogoData_jset_instance = .true.
    if (present(jvalue)) then
      LogoData_jcell_instance => jvalue
    else
      LogoData_jcell_instance => null()
    end if
  end subroutine

  recursive function LogoData_jnew_0() result(this)
    class(LogoData), pointer :: this
    allocate(this)
    this%jclass = 'LogoData'
    this%f_NAME = ''
    this%f_IMAGEPATH = ''
    this%f_IMAGEFILENAME = ''
    this%f_IMAGE = ''
    this%f_NAME = 'LOGO_NAME'
    this%f_IMAGEPATH = 'LOGO_IMAGE_PATH'
    this%f_IMAGEFILENAME = 'LOGO_IMAGE_FILE_NAME'
    this%f_IMAGE = 'LOGO_IMAGE'
        continue
  end function

  recursive function LogoData_jm_getInstance_0() result(jresult)
    class(LogoData), pointer :: jresult
        jresult => LogoData_jstatic_instance()
        return
  end function
end module LogoData_m

