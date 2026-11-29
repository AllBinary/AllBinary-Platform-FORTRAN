! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
! package org.allbinary.graphics.opengles.shader
module ShaderStrings_m
  use JR_m
  implicit none

  type, extends(JObject) :: ShaderStrings
    character(len=:), allocatable :: f_NO_PROGRAM_HANDLE
    character(len=:), allocatable :: f_UNIFORM_BLOCK_HANDLE
    character(len=:), allocatable :: f_UNIFORM_HANDLE
    character(len=:), allocatable :: f_UNIFORM_ATTRIBUTE_HANDLE
  end type

  class(ShaderStrings), pointer, save :: ShaderStrings_jcell_instance => null()
  logical, save :: ShaderStrings_jset_instance = .false.

contains

  function ShaderStrings_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShaderStrings), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShaderStrings)
      jresult => object
    end select
  end function

  function ShaderStrings_jstatic_instance() result(jresult)
    class(ShaderStrings), pointer :: jresult
    if (.not. ShaderStrings_jset_instance) then
      ShaderStrings_jset_instance = .true.
      ShaderStrings_jcell_instance => ShaderStrings_jnew_0()
    end if
    jresult => ShaderStrings_jcell_instance
  end function

  subroutine ShaderStrings_jsetstatic_instance(jvalue)
    class(ShaderStrings), target, optional :: jvalue
    ShaderStrings_jset_instance = .true.
    if (present(jvalue)) then
      ShaderStrings_jcell_instance => jvalue
    else
      ShaderStrings_jcell_instance => null()
    end if
  end subroutine

  function ShaderStrings_jnew_0() result(this)
    class(ShaderStrings), pointer :: this
    allocate(this)
    this%jclass = 'ShaderStrings'
    this%f_NO_PROGRAM_HANDLE = ''
    this%f_UNIFORM_BLOCK_HANDLE = ''
    this%f_UNIFORM_HANDLE = ''
    this%f_UNIFORM_ATTRIBUTE_HANDLE = ''
    this%f_NO_PROGRAM_HANDLE = 'No program handle'
    this%f_UNIFORM_BLOCK_HANDLE = 'Uniform Block Handle: '
    this%f_UNIFORM_HANDLE = 'Uniform Handle: '
    this%f_UNIFORM_ATTRIBUTE_HANDLE = 'Uniform Attribute Handle: '
  end function

  recursive function ShaderStrings_jm_getInstance_0() result(jresult)
    class(ShaderStrings), pointer :: jresult
        jresult => ShaderStrings_jstatic_instance()
        return
  end function
end module ShaderStrings_m

