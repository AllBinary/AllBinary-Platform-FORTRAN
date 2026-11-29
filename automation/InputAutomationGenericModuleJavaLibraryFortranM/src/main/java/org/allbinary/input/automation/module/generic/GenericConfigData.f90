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
! package org.allbinary.input.automation.module.generic
module GenericConfigData_m
  use JR_m
  implicit none

  type, extends(JObject) :: GenericConfigData
  end type

  character(len=:), allocatable, save :: GenericConfigData_jcell_RELATIVE_PATH
  logical, save :: GenericConfigData_jset_RELATIVE_PATH = .false.
  character(len=:), allocatable, save :: GenericConfigData_jcell_CONFIG_PATH
  logical, save :: GenericConfigData_jset_CONFIG_PATH = .false.
  character(len=:), allocatable, save :: GenericConfigData_jcell_MODULE_RELATIVE_PATH
  logical, save :: GenericConfigData_jset_MODULE_RELATIVE_PATH = .false.
  character(len=:), allocatable, save :: GenericConfigData_jcell_GAME_MODULE_RELATIVE_PATH
  logical, save :: GenericConfigData_jset_GAME_MODULE_RELATIVE_PATH = .false.
  character(len=:), allocatable, save :: GenericConfigData_jcell_MMO_GAME_MODULE_RELATIVE_PATH
  logical, save :: GenericConfigData_jset_MMO_GAME_MODULE_RELATIVE_PATH = .false.
  character(len=:), allocatable, save :: GenericConfigData_jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH
  logical, save :: GenericConfigData_jset_FREE_MMO_GAME_MODULE_RELATIVE_PATH = .false.

contains

  function GenericConfigData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericConfigData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericConfigData)
      jresult => object
    end select
  end function

  function GenericConfigData_jstatic_RELATIVE_PATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericConfigData_jset_RELATIVE_PATH) then
      GenericConfigData_jset_RELATIVE_PATH = .true.
      GenericConfigData_jcell_RELATIVE_PATH = './'
    end if
    jresult = GenericConfigData_jcell_RELATIVE_PATH
  end function

  subroutine GenericConfigData_jsetstatic_RELATIVE_PATH(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericConfigData_jset_RELATIVE_PATH = .true.
    GenericConfigData_jcell_RELATIVE_PATH = jvalue
  end subroutine

  function GenericConfigData_jstatic_CONFIG_PATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericConfigData_jset_CONFIG_PATH) then
      GenericConfigData_jset_CONFIG_PATH = .true.
      GenericConfigData_jcell_CONFIG_PATH = 'modules/configs/'
    end if
    jresult = GenericConfigData_jcell_CONFIG_PATH
  end function

  subroutine GenericConfigData_jsetstatic_CONFIG_PATH(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericConfigData_jset_CONFIG_PATH = .true.
    GenericConfigData_jcell_CONFIG_PATH = jvalue
  end subroutine

  function GenericConfigData_jstatic_MODULE_RELATIVE_PATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericConfigData_jset_MODULE_RELATIVE_PATH) then
      GenericConfigData_jset_MODULE_RELATIVE_PATH = .true.
      GenericConfigData_jcell_MODULE_RELATIVE_PATH = ((GenericConfigData_jstatic_RELATIVE_PATH() // GenericConfigData_jstatic_CONFIG_PATH()) // 'allbinary/input/automation/module/')
    end if
    jresult = GenericConfigData_jcell_MODULE_RELATIVE_PATH
  end function

  subroutine GenericConfigData_jsetstatic_MODULE_RELATIVE_PATH(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericConfigData_jset_MODULE_RELATIVE_PATH = .true.
    GenericConfigData_jcell_MODULE_RELATIVE_PATH = jvalue
  end subroutine

  function GenericConfigData_jstatic_GAME_MODULE_RELATIVE_PATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericConfigData_jset_GAME_MODULE_RELATIVE_PATH) then
      GenericConfigData_jset_GAME_MODULE_RELATIVE_PATH = .true.
      GenericConfigData_jcell_GAME_MODULE_RELATIVE_PATH = (GenericConfigData_jstatic_MODULE_RELATIVE_PATH() // 'game/')
    end if
    jresult = GenericConfigData_jcell_GAME_MODULE_RELATIVE_PATH
  end function

  subroutine GenericConfigData_jsetstatic_GAME_MODULE_RELATIVE_PATH(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericConfigData_jset_GAME_MODULE_RELATIVE_PATH = .true.
    GenericConfigData_jcell_GAME_MODULE_RELATIVE_PATH = jvalue
  end subroutine

  function GenericConfigData_jstatic_MMO_GAME_MODULE_RELATIVE_PATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericConfigData_jset_MMO_GAME_MODULE_RELATIVE_PATH) then
      GenericConfigData_jset_MMO_GAME_MODULE_RELATIVE_PATH = .true.
      GenericConfigData_jcell_MMO_GAME_MODULE_RELATIVE_PATH = (GenericConfigData_jstatic_GAME_MODULE_RELATIVE_PATH() // 'mmog/')
    end if
    jresult = GenericConfigData_jcell_MMO_GAME_MODULE_RELATIVE_PATH
  end function

  subroutine GenericConfigData_jsetstatic_MMO_GAME_MODULE_RELATIVE_PATH(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericConfigData_jset_MMO_GAME_MODULE_RELATIVE_PATH = .true.
    GenericConfigData_jcell_MMO_GAME_MODULE_RELATIVE_PATH = jvalue
  end subroutine

  function GenericConfigData_jstatic_FREE_MMO_GAME_MODULE_RELATIVE_PATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericConfigData_jset_FREE_MMO_GAME_MODULE_RELATIVE_PATH) then
      GenericConfigData_jset_FREE_MMO_GAME_MODULE_RELATIVE_PATH = .true.
      GenericConfigData_jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH = 'free/'
    end if
    jresult = GenericConfigData_jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH
  end function

  subroutine GenericConfigData_jsetstatic_FREE_MMO_GAME_MODULE_RELATIVE_PATH(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericConfigData_jset_FREE_MMO_GAME_MODULE_RELATIVE_PATH = .true.
    GenericConfigData_jcell_FREE_MMO_GAME_MODULE_RELATIVE_PATH = jvalue
  end subroutine

  recursive function GenericConfigData_jnew_0() result(this)
    class(GenericConfigData), pointer :: this
    allocate(this)
    this%jclass = 'GenericConfigData'
        continue
  end function
end module GenericConfigData_m

