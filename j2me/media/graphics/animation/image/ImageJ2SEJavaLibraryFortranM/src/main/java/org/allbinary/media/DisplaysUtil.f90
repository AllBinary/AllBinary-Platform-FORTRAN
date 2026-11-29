! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
! package org.allbinary.media
module DisplaysUtil_m
  use JR_m
  use Dimension_m
  use DisplayMode_m
  use GraphicsDevice_m
  use GraphicsEnvironment_m
  use Toolkit_m
  use PointFactory_m
  use Rectangle_m
  implicit none

  type, extends(JObject) :: DisplaysUtil
  contains
    procedure :: jm_getPrimaryScreenSize_0 => DisplaysUtil_jm_getPrimaryScreenSize_0
    procedure :: jm_getScreenSizesAsRectangleArray_0 => DisplaysUtil_jm_getScreenSizesAsRectangleArray_0
  end type

  class(DisplaysUtil), pointer, save :: DisplaysUtil_jcell_instance => null()
  logical, save :: DisplaysUtil_jset_instance = .false.

contains

  function DisplaysUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DisplaysUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DisplaysUtil)
      jresult => object
    end select
  end function

  function DisplaysUtil_jstatic_instance() result(jresult)
    class(DisplaysUtil), pointer :: jresult
    if (.not. DisplaysUtil_jset_instance) then
      DisplaysUtil_jset_instance = .true.
      DisplaysUtil_jcell_instance => DisplaysUtil_jnew_0()
    end if
    jresult => DisplaysUtil_jcell_instance
  end function

  subroutine DisplaysUtil_jsetstatic_instance(jvalue)
    class(DisplaysUtil), target, optional :: jvalue
    DisplaysUtil_jset_instance = .true.
    if (present(jvalue)) then
      DisplaysUtil_jcell_instance => jvalue
    else
      DisplaysUtil_jcell_instance => null()
    end if
  end subroutine

  function DisplaysUtil_jnew_0() result(this)
    class(DisplaysUtil), pointer :: this
    allocate(this)
    this%jclass = 'DisplaysUtil'
  end function

  recursive function DisplaysUtil_jm_getInstance_0() result(jresult)
    class(DisplaysUtil), pointer :: jresult
        jresult => DisplaysUtil_jstatic_instance()
        return
  end function

  recursive function DisplaysUtil_jm_getPrimaryScreenSize_0(this) result(jresult)
    class(DisplaysUtil), target :: this
    class(Rectangle), pointer :: jresult
    class(Dimension), pointer :: j_dimension
    class(JObject), pointer :: jtemp1
    class(PointFactory), pointer :: jtemp2
        jtemp1 => Toolkit_jm_getDefaultToolkit_0()
        j_dimension => jtemp1%jm_getScreenSize_0()
        jtemp2 => PointFactory_jm_getInstance_0()
        jresult => Rectangle_jnew_3(jtemp2%f_ZERO_ZERO, j_dimension%f_width, j_dimension%f_height)
        return
  end function

  recursive function DisplaysUtil_jm_getScreenSizesAsRectangleArray_0(this) result(jresult)
    class(DisplaysUtil), target :: this
    type(JRef), allocatable :: jresult(:)
    class(GraphicsEnvironment), pointer :: j_graphicsEnvironment
    type(JRef), allocatable :: j_graphicsDeviceArray(:)
    class(GraphicsDevice), pointer :: j_graphicsDevice
    class(DisplayMode), pointer :: j_displayMode
    class(Rectangle), pointer :: j_rectangle
    integer(4) :: j_size
    type(JRef), allocatable :: j_rectangleArray(:)
    integer(4) :: j_index
    class(PointFactory), pointer :: jtemp3
        j_graphicsEnvironment => GraphicsEnvironment_jm_getLocalGraphicsEnvironment_0()
        j_graphicsDeviceArray = j_graphicsEnvironment%jm_getScreenDevices_0()
        continue
        continue
        continue
        j_size = size(j_graphicsDeviceArray, 1)
        j_rectangleArray = JR_newRefArray(j_size)
        j_index = 0
        do while ((j_index < j_size))
            j_graphicsDevice => GraphicsDevice_jcast(j_graphicsDeviceArray((j_index) + 1)%v)
            j_displayMode => j_graphicsDevice%jm_getDisplayMode_0()
            jtemp3 => PointFactory_jm_getInstance_0()
            j_rectangle => Rectangle_jnew_3(jtemp3%f_ZERO_ZERO, j_displayMode%jm_getWidth_0(), j_displayMode%jm_getHeight_0())
            j_rectangleArray((j_index) + 1)%v => j_rectangle
            j_index = j_index + 1
        end do
        jresult = j_rectangleArray
        return
  end function
end module DisplaysUtil_m

