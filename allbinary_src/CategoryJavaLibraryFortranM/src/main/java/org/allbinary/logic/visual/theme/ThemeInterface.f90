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
! package org.allbinary.logic.visual.theme
module ThemeInterface_m
  use JR_m
  use TableMappingInterface_m
  implicit none

  type, extends(TableMappingInterface) :: ThemeInterface
  contains
    procedure :: jm_getName_0 => ThemeInterface_jm_getName_0
    procedure :: jm_getPath_0 => ThemeInterface_jm_getPath_0
    procedure :: jm_getPreviewImageName_0 => ThemeInterface_jm_getPreviewImageName_0
    procedure :: jm_getPreviewImagePath_0 => ThemeInterface_jm_getPreviewImagePath_0
  end type


contains

  function ThemeInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ThemeInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ThemeInterface)
      jresult => object
    end select
  end function

  function ThemeInterface_jnew_0() result(this)
    class(ThemeInterface), pointer :: this
    allocate(this)
    this%jclass = 'ThemeInterface'
  end function

  recursive function ThemeInterface_jm_getName_0(this) result(jresult)
    class(ThemeInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ThemeInterface.getName'
  end function

  recursive function ThemeInterface_jm_getPath_0(this) result(jresult)
    class(ThemeInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ThemeInterface.getPath'
  end function

  recursive function ThemeInterface_jm_getPreviewImageName_0(this) result(jresult)
    class(ThemeInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ThemeInterface.getPreviewImageName'
  end function

  recursive function ThemeInterface_jm_getPreviewImagePath_0(this) result(jresult)
    class(ThemeInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: ThemeInterface.getPreviewImagePath'
  end function
end module ThemeInterface_m

