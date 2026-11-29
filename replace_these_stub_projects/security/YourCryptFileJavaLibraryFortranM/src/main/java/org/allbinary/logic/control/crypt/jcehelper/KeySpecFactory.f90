! 
! AllBinary Open License Version 1 
! Copyright (c) 2002 AllBinary 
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
! package org.allbinary.logic.control.crypt.jcehelper
module KeySpecFactory_m
  use JR_m
  use KeySpec_m
  implicit none

  type, extends(JObject) :: KeySpecFactory
  end type

  character(len=:), allocatable, save :: KeySpecFactory_jcell_DES
  logical, save :: KeySpecFactory_jset_DES = .false.
  character(len=:), allocatable, save :: KeySpecFactory_jcell_DESEDE
  logical, save :: KeySpecFactory_jset_DESEDE = .false.

contains

  function KeySpecFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(KeySpecFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (KeySpecFactory)
      jresult => object
    end select
  end function

  function KeySpecFactory_jstatic_DES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. KeySpecFactory_jset_DES) then
      KeySpecFactory_jset_DES = .true.
      KeySpecFactory_jcell_DES = 'DES'
    end if
    jresult = KeySpecFactory_jcell_DES
  end function

  subroutine KeySpecFactory_jsetstatic_DES(jvalue)
    character(len=*), intent(in) :: jvalue
    KeySpecFactory_jset_DES = .true.
    KeySpecFactory_jcell_DES = jvalue
  end subroutine

  function KeySpecFactory_jstatic_DESEDE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. KeySpecFactory_jset_DESEDE) then
      KeySpecFactory_jset_DESEDE = .true.
      KeySpecFactory_jcell_DESEDE = 'DESede'
    end if
    jresult = KeySpecFactory_jcell_DESEDE
  end function

  subroutine KeySpecFactory_jsetstatic_DESEDE(jvalue)
    character(len=*), intent(in) :: jvalue
    KeySpecFactory_jset_DESEDE = .true.
    KeySpecFactory_jcell_DESEDE = jvalue
  end subroutine

  recursive function KeySpecFactory_jnew_0() result(this)
    class(KeySpecFactory), pointer :: this
    allocate(this)
    this%jclass = 'KeySpecFactory'
        continue
  end function

  recursive function KeySpecFactory_jm_getInstance_2(j_algorithm, j_keyData) result(jresult)
    character(len=*), intent(in) :: j_algorithm
    integer(4) :: j_keyData(:)
    class(KeySpec), pointer :: jresult
        jresult => null()
        return
  end function
end module KeySpecFactory_m

