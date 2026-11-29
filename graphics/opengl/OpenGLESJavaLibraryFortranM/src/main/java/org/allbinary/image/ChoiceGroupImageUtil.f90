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
! package org.allbinary.image
module ChoiceGroupImageUtil_m
  use JR_m
  use GL_m
  use ChoiceGroupImageFactory_m
  use Graphics_m
  use Image_m
  use OpenGLFeatureFactory_m
  use Features_m
  use PreResourceImageUtil_m
  implicit none

  type, extends(JObject) :: ChoiceGroupImageUtil
  contains
    procedure :: jm_init_0 => ChoiceGroupImageUtil_jm_init_0
    procedure :: jm_update_1 => ChoiceGroupImageUtil_jm_update_1
    procedure :: jm_update_1b => ChoiceGroupImageUtil_jm_update_1b
  end type

  class(ChoiceGroupImageUtil), pointer, save :: ChoiceGroupImageUtil_jcell_instance => null()
  logical, save :: ChoiceGroupImageUtil_jset_instance = .false.

contains

  function ChoiceGroupImageUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ChoiceGroupImageUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ChoiceGroupImageUtil)
      jresult => object
    end select
  end function

  function ChoiceGroupImageUtil_jstatic_instance() result(jresult)
    class(ChoiceGroupImageUtil), pointer :: jresult
    if (.not. ChoiceGroupImageUtil_jset_instance) then
      ChoiceGroupImageUtil_jset_instance = .true.
      ChoiceGroupImageUtil_jcell_instance => ChoiceGroupImageUtil_jnew_0()
    end if
    jresult => ChoiceGroupImageUtil_jcell_instance
  end function

  subroutine ChoiceGroupImageUtil_jsetstatic_instance(jvalue)
    class(ChoiceGroupImageUtil), target, optional :: jvalue
    ChoiceGroupImageUtil_jset_instance = .true.
    if (present(jvalue)) then
      ChoiceGroupImageUtil_jcell_instance => jvalue
    else
      ChoiceGroupImageUtil_jcell_instance => null()
    end if
  end subroutine

  function ChoiceGroupImageUtil_jnew_0() result(this)
    class(ChoiceGroupImageUtil), pointer :: this
    allocate(this)
    this%jclass = 'ChoiceGroupImageUtil'
  end function

  recursive function ChoiceGroupImageUtil_jm_getInstance_0() result(jresult)
    class(ChoiceGroupImageUtil), pointer :: jresult
        jresult => ChoiceGroupImageUtil_jstatic_instance()
        return
  end function

  recursive subroutine ChoiceGroupImageUtil_jm_init_0(this)
    class(ChoiceGroupImageUtil), target :: this
    class(Features), pointer :: j_features
    class(ChoiceGroupImageFactory), pointer :: j_choiceGroupFactory
    type(JRef), allocatable :: j_imageArray(:)
    class(PreResourceImageUtil), pointer :: j_preResourceImageUtil
    integer(4) :: j_size
    integer(4) :: j_index
    class(OpenGLFeatureFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_features => Features_jm_getInstance_0()
        j_choiceGroupFactory => ChoiceGroupImageFactory_jm_getInstance_0()
        j_imageArray = j_choiceGroupFactory%jm_getImageArray_0()
        jtemp1 => OpenGLFeatureFactory_jm_getInstance_0()
        if (j_features%jm_isDefault_1(jtemp1%f_OPENGL)) then
            j_preResourceImageUtil => PreResourceImageUtil_jm_getInstance_0()
            j_size = size(j_imageArray, 1)
            j_index = 0
            do while ((j_index < j_size))
                j_imageArray((j_index) + 1)%v => j_preResourceImageUtil%jm_encapsulate_1(Image_jcast(j_imageArray((j_index) + 1)%v))
                j_index = j_index + 1
            end do
            call j_choiceGroupFactory%jm_init_1(j_imageArray)
        end if
  end subroutine

  recursive subroutine ChoiceGroupImageUtil_jm_update_1(this, j_gl)
    class(ChoiceGroupImageUtil), target :: this
    class(GL), target, optional :: j_gl
    class(Features), pointer :: j_features
    class(ChoiceGroupImageFactory), pointer :: j_choiceGroupFactory
    type(JRef), allocatable :: j_imageArray(:)
    class(PreResourceImageUtil), pointer :: j_preResourceImageUtil
    integer(4) :: j_size
    integer(4) :: j_index
    class(OpenGLFeatureFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_features => Features_jm_getInstance_0()
        j_choiceGroupFactory => ChoiceGroupImageFactory_jm_getInstance_0()
        j_imageArray = j_choiceGroupFactory%jm_getImageArray_0()
        jtemp2 => OpenGLFeatureFactory_jm_getInstance_0()
        if (j_features%jm_isDefault_1(jtemp2%f_OPENGL)) then
            j_preResourceImageUtil => PreResourceImageUtil_jm_getInstance_0()
            j_size = size(j_imageArray, 1)
            j_index = 0
            do while ((j_index < j_size))
                call j_preResourceImageUtil%jm_updateGL_2(j_gl, Image_jcast(j_imageArray((j_index) + 1)%v))
                j_index = j_index + 1
            end do
        end if
        call j_choiceGroupFactory%jm_init_1(j_imageArray)
  end subroutine

  recursive subroutine ChoiceGroupImageUtil_jm_update_1b(this, j_graphics)
    class(ChoiceGroupImageUtil), target :: this
    class(Graphics), target, optional :: j_graphics
    class(Features), pointer :: j_features
    class(ChoiceGroupImageFactory), pointer :: j_choiceGroupFactory
    type(JRef), allocatable :: j_imageArray(:)
    class(PreResourceImageUtil), pointer :: j_preResourceImageUtil
    integer(4) :: j_size
    integer(4) :: j_index
    class(OpenGLFeatureFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_features => Features_jm_getInstance_0()
        j_choiceGroupFactory => ChoiceGroupImageFactory_jm_getInstance_0()
        j_imageArray = j_choiceGroupFactory%jm_getImageArray_0()
        jtemp3 => OpenGLFeatureFactory_jm_getInstance_0()
        if (j_features%jm_isDefault_1(jtemp3%f_OPENGL)) then
            j_preResourceImageUtil => PreResourceImageUtil_jm_getInstance_0()
            j_size = size(j_imageArray, 1)
            j_index = 0
            do while ((j_index < j_size))
                call j_preResourceImageUtil%jm_update_2(j_graphics, Image_jcast(j_imageArray((j_index) + 1)%v))
                j_index = j_index + 1
            end do
        end if
        call j_choiceGroupFactory%jm_init_1(j_imageArray)
  end subroutine
end module ChoiceGroupImageUtil_m

