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
! package org.allbinary.game.gd.resource
module GDLazyResources_m
  use JR_m
  implicit none

  type, extends(JObject) :: GDLazyResources
    integer(4), allocatable :: f_imageResourceWidthArray(:)
    integer(4), allocatable :: f_imageResourceHeightArray(:)
    type(JString), allocatable :: f_requiredResourcesBeforeLoadingArray(:)
  end type

  class(GDLazyResources), pointer, save :: GDLazyResources_jcell_instance => null()
  logical, save :: GDLazyResources_jset_instance = .false.

contains

  function GDLazyResources_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GDLazyResources), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GDLazyResources)
      jresult => object
    end select
  end function

  function GDLazyResources_jstatic_instance() result(jresult)
    class(GDLazyResources), pointer :: jresult
    if (.not. GDLazyResources_jset_instance) then
      GDLazyResources_jset_instance = .true.
      GDLazyResources_jcell_instance => GDLazyResources_jnew_0()
    end if
    jresult => GDLazyResources_jcell_instance
  end function

  subroutine GDLazyResources_jsetstatic_instance(jvalue)
    class(GDLazyResources), target, optional :: jvalue
    GDLazyResources_jset_instance = .true.
    if (present(jvalue)) then
      GDLazyResources_jcell_instance => jvalue
    else
      GDLazyResources_jcell_instance => null()
    end if
  end subroutine

  function GDLazyResources_jnew_0() result(this)
    class(GDLazyResources), pointer :: this
    allocate(this)
    this%jclass = 'GDLazyResources'
    this%f_imageResourceWidthArray = [integer(4) :: ]
    this%f_imageResourceHeightArray = [integer(4) :: ]
    this%f_requiredResourcesBeforeLoadingArray = [JString :: ]
  end function

  recursive function GDLazyResources_jm_getInstance_0() result(jresult)
    class(GDLazyResources), pointer :: jresult
        jresult => GDLazyResources_jstatic_instance()
        return
  end function
end module GDLazyResources_m

