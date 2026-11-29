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
! package org.allbinary.image.opengles
module OpenGLESGL10ImageFactory_m
  use JR_m
  use Image_m
  use PlatformBitmapBaseFactory_m
  use PlatformTextureBaseFactory_m
  use OpenGLImageFactory_m
  use OpenGLESGL10Image_m
  implicit none

  type, extends(OpenGLImageFactory) :: OpenGLESGL10ImageFactory
  contains
    procedure :: jm_getInstance_3 => OpenGLESGL10ImageFactory_jm_getInstance_3
  end type


contains

  function OpenGLESGL10ImageFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLESGL10ImageFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLESGL10ImageFactory)
      jresult => object
    end select
  end function

  function OpenGLESGL10ImageFactory_jnew_0() result(this)
    class(OpenGLESGL10ImageFactory), pointer :: this
    allocate(this)
    this%jclass = 'OpenGLESGL10ImageFactory'
  end function

  recursive function OpenGLESGL10ImageFactory_jm_getInstance_3(this, j_image, j_bitmapFactory, j_textureFactory) result(jresult)
    class(OpenGLESGL10ImageFactory), target :: this
    class(Image), target, optional :: j_image
    class(PlatformBitmapBaseFactory), target, optional :: j_bitmapFactory
    class(PlatformTextureBaseFactory), target, optional :: j_textureFactory
    class(Image), pointer :: jresult
        jresult => OpenGLESGL10Image_jnew_3(j_image, j_bitmapFactory, j_textureFactory)
        return
  end function
end module OpenGLESGL10ImageFactory_m

function OpenGLESGL10ImageFactory_jnew_0_jext() result(this)
  use OpenGLESGL10ImageFactory_m, only: JObject, OpenGLESGL10ImageFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => OpenGLESGL10ImageFactory_jnew_0()
end function

