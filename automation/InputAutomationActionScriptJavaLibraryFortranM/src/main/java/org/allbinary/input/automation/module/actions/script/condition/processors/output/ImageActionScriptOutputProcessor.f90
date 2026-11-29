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
! package org.allbinary.input.automation.module.actions.script.condition.processors.output
module ImageActionScriptOutputProcessor_m
  use JR_m
  use BasicArrayList_m
  use InputImageIOInterfaceFactory_m
  use InputImageType_m
  use LogUtil_m
  use ImageIOInterface_m
  use CommonStrings_m
  use Long_m
  use ImageTypes_m
  use ImageActionScriptOutputInterface_m
  implicit none

  type, extends(JObject) :: ImageActionScriptOutputProcessor
    class(LogUtil), pointer :: f_logUtil => null()
  end type


contains

  function ImageActionScriptOutputProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageActionScriptOutputProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageActionScriptOutputProcessor)
      jresult => object
    end select
  end function

  recursive function ImageActionScriptOutputProcessor_jnew_0() result(this)
    class(ImageActionScriptOutputProcessor), pointer :: this
    allocate(this)
    this%jclass = 'ImageActionScriptOutputProcessor'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive subroutine ImageActionScriptOutputProcessor_jm_process_2(j_imageActionScriptOutputInterface, j_frame)
    class(ImageActionScriptOutputInterface), target, optional :: j_imageActionScriptOutputInterface
    integer(8), value :: j_frame
    class(LogUtil), pointer :: j_logUtil
    class(CommonStrings), pointer :: j_commonStrings
    class(ImageTypes), pointer :: j_imageTypes
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_size
    class(InputImageType), pointer :: j_imageType
    class(ImageIOInterface), pointer :: j_imageIOInterface
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        j_commonStrings => CommonStrings_jm_getInstance_0()
        call j_logUtil%jm_putF_3(('Start - Processing at: ' // j_imageActionScriptOutputInterface%jm_toString_0()), JR_boxString('ImageActionScriptOutputProcessor'), j_commonStrings%f_PROCESS)
        j_imageTypes => j_imageActionScriptOutputInterface%jm_getImageTypes_0()
        j_vector => j_imageTypes%jm_getVector_0()
        j_size = j_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_imageType => InputImageType_jcast(j_vector%jm_get_1(j_index))
            j_imageIOInterface => InputImageIOInterfaceFactory_jm_getInstance_1(j_imageType)
            call j_imageIOInterface%jm_save_1(j_frame)
            j_index = j_index + 1
        end do
  end subroutine
end module ImageActionScriptOutputProcessor_m

