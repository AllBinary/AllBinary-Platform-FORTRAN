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
! package org.allbinary.input.media.image
module InputImageIOInterfaceFactory_m
  use JR_m
  use CapturedImageInputOutput_m
  use ComparisonImageInputOutput_m
  use MotionRectanglesImageInputOutput_m
  use ImageIOInterface_m
  use InputImageType_m
  implicit none

  type, extends(JObject) :: InputImageIOInterfaceFactory
  end type


contains

  function InputImageIOInterfaceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputImageIOInterfaceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputImageIOInterfaceFactory)
      jresult => object
    end select
  end function

  recursive function InputImageIOInterfaceFactory_jnew_0() result(this)
    class(InputImageIOInterfaceFactory), pointer :: this
    allocate(this)
    this%jclass = 'InputImageIOInterfaceFactory'
        continue
  end function

  recursive function InputImageIOInterfaceFactory_jm_getInstance_1(j_imageType) result(jresult)
    class(InputImageType), target, optional :: j_imageType
    class(ImageIOInterface), pointer :: jresult
        if (JR_same(j_imageType, InputImageType_jstatic_CAPTURE())) then
            jresult => CapturedImageInputOutput_jnew_0()
            return
        else if (JR_same(j_imageType, InputImageType_jstatic_COMPARISON())) then
            jresult => ComparisonImageInputOutput_jnew_0()
            return
        else if (JR_same(j_imageType, InputImageType_jstatic_MOTION())) then
            jresult => MotionRectanglesImageInputOutput_jnew_0()
            return
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function
end module InputImageIOInterfaceFactory_m

