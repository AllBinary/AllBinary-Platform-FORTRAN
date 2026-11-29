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
! package org.allbinary.data.tree.dom
module URIResolverStrings_m
  use JR_m
  implicit none

  type, extends(JObject) :: URIResolverStrings
    character(len=:), allocatable :: f_IMPORT_URL
    character(len=:), allocatable :: f_ATTEMPT
    character(len=:), allocatable :: f_BASE
    character(len=:), allocatable :: f_NEW_PATH
    character(len=:), allocatable :: f_NOTE
    character(len=:), allocatable :: f_URL_GLOBAL
    character(len=:), allocatable :: f_REQUIRED_EXTENSION
    character(len=:), allocatable :: f_RESOLVE
  end type

  class(URIResolverStrings), pointer, save :: URIResolverStrings_jcell_instance => null()
  logical, save :: URIResolverStrings_jset_instance = .false.

contains

  function URIResolverStrings_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(URIResolverStrings), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (URIResolverStrings)
      jresult => object
    end select
  end function

  function URIResolverStrings_jstatic_instance() result(jresult)
    class(URIResolverStrings), pointer :: jresult
    if (.not. URIResolverStrings_jset_instance) then
      URIResolverStrings_jset_instance = .true.
      URIResolverStrings_jcell_instance => URIResolverStrings_jnew_0()
    end if
    jresult => URIResolverStrings_jcell_instance
  end function

  subroutine URIResolverStrings_jsetstatic_instance(jvalue)
    class(URIResolverStrings), target, optional :: jvalue
    URIResolverStrings_jset_instance = .true.
    if (present(jvalue)) then
      URIResolverStrings_jcell_instance => jvalue
    else
      URIResolverStrings_jcell_instance => null()
    end if
  end subroutine

  function URIResolverStrings_jnew_0() result(this)
    class(URIResolverStrings), pointer :: this
    allocate(this)
    this%jclass = 'URIResolverStrings'
    this%f_IMPORT_URL = ''
    this%f_ATTEMPT = ''
    this%f_BASE = ''
    this%f_NEW_PATH = ''
    this%f_NOTE = ''
    this%f_URL_GLOBAL = ''
    this%f_REQUIRED_EXTENSION = ''
    this%f_RESOLVE = ''
    this%f_IMPORT_URL = '/{import url}'
    this%f_ATTEMPT = 'attempt to use xsl:import: href='
    this%f_BASE = JR_unescape('\nBase= ')
    this%f_NEW_PATH = JR_unescape('\nNew path= ')
    this%f_NOTE = JR_unescape('\nNote: ')
    this%f_URL_GLOBAL = ' is a urlglobal'
    this%f_REQUIRED_EXTENSION = JR_unescape('\nRequired Extension: ')
    this%f_RESOLVE = 'resolve'
  end function

  recursive function URIResolverStrings_jm_getInstance_0() result(jresult)
    class(URIResolverStrings), pointer :: jresult
        jresult => URIResolverStrings_jstatic_instance()
        return
  end function
end module URIResolverStrings_m

