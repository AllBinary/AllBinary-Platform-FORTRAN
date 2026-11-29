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
! package org.allbinary.media.image
module ImageRotationUtil_m
  use JR_m
  use Image_m
  use Features_m
  use OpenGLFeatureFactory_m
  use OpenGLESImage_m
  use PreLogUtil_m
  use GC_m
  use SwtMutableImage_m
  use ImageSwtRotationUtil_m
  use SwtOpenGLESImageBridge_m
  implicit none

  type, extends(JObject) :: ImageRotationUtil
    class(ImageSwtRotationUtil), pointer :: f_imageSwtRotationUtil => null()
    class(Features), pointer :: f_features => null()
  contains
    procedure :: jm_rotateImage_3 => ImageRotationUtil_jm_rotateImage_3
    procedure :: jm_createRotatedImage_2 => ImageRotationUtil_jm_createRotatedImage_2
  end type

  class(ImageRotationUtil), pointer, save :: ImageRotationUtil_jcell_instance => null()
  logical, save :: ImageRotationUtil_jset_instance = .false.

contains

  function ImageRotationUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageRotationUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageRotationUtil)
      jresult => object
    end select
  end function

  function ImageRotationUtil_jstatic_instance() result(jresult)
    class(ImageRotationUtil), pointer :: jresult
    if (.not. ImageRotationUtil_jset_instance) then
      ImageRotationUtil_jset_instance = .true.
      ImageRotationUtil_jcell_instance => ImageRotationUtil_jnew_0()
    end if
    jresult => ImageRotationUtil_jcell_instance
  end function

  subroutine ImageRotationUtil_jsetstatic_instance(jvalue)
    class(ImageRotationUtil), target, optional :: jvalue
    ImageRotationUtil_jset_instance = .true.
    if (present(jvalue)) then
      ImageRotationUtil_jcell_instance => jvalue
    else
      ImageRotationUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function ImageRotationUtil_jnew_0() result(this)
    class(ImageRotationUtil), pointer :: this
    allocate(this)
    this%jclass = 'ImageRotationUtil'
    this%f_imageSwtRotationUtil => ImageSwtRotationUtil_jm_getInstance_0()
    this%f_features => Features_jm_getInstance_0()
        continue
  end function

  recursive function ImageRotationUtil_jm_getInstance_0() result(jresult)
    class(ImageRotationUtil), pointer :: jresult
        jresult => ImageRotationUtil_jstatic_instance()
        return
  end function

  recursive subroutine ImageRotationUtil_jm_rotateImage_3(this, j_originalImage, j_image, j_totalAngle)
    class(ImageRotationUtil), target :: this
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_image
    integer(4), value :: j_totalAngle
    class(Image), pointer :: j_originalImage2
    class(OpenGLESImage), pointer :: j_openGLESImage
    class(Image), pointer :: j_originalSwtImage
    class(GC), pointer :: j_gc
    class(Image), pointer :: j_copySwtImage
    class(SwtMutableImage), pointer :: j_swtImage
    class(OpenGLFeatureFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_originalImage2 => j_originalImage
        jtemp1 => OpenGLFeatureFactory_jm_getInstance_0()
        if (this%f_features%jm_isFeature_1(jtemp1%f_OPENGL)) then
            if ((j_image%jm_getType_0() >= OpenGLESImage_jstatic_TYPE())) then
                j_openGLESImage => SwtOpenGLESImageBridge_jm_getOpenGLESImage_1(j_image)
                j_openGLESImage%f_openGLESImageProperties%f_angle = j_totalAngle
                return
            else
                call PreLogUtil_jm_put_3(((('OpenGL but image is: ' // JR_toString(j_image)) // ' type: ') // JR_intString(j_image%jm_getType_0())), this, 'rotateImage')
            end if
        end if
        j_originalSwtImage => Image_jcast(j_originalImage2%jm_getImage_0())
        j_gc => null()
        j_copySwtImage => null()
        if (j_image%jm_isMutable_0()) then
            j_swtImage => SwtMutableImage_jcast(j_image)
            j_copySwtImage => Image_jcast(j_swtImage%jm_getImage_0())
            j_gc => j_swtImage%jm_getGc_0()
            jdiscardRef => this%f_imageSwtRotationUtil%jm_rotateImage_4(j_originalSwtImage, j_copySwtImage, j_gc, j_totalAngle)
        else
            call PreLogUtil_jm_put_3(('No rotation for: ' // j_image%jm_toString_0()), this, 'rotateImage')
        end if
  end subroutine

  recursive function ImageRotationUtil_jm_createRotatedImage_2(this, j_originalImage, j_rotationInDegrees) result(jresult)
    class(ImageRotationUtil), target :: this
    class(Image), target, optional :: j_originalImage
    integer(4), value :: j_rotationInDegrees
    class(Image), pointer :: jresult
        jresult => j_originalImage
        return
  end function
end module ImageRotationUtil_m

