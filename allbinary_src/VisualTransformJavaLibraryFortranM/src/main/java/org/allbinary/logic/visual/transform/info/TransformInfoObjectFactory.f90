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
! package org.allbinary.logic.visual.transform.info
module TransformInfoObjectFactory_m
  use JR_m
  use LogUtil_m
  use StringMaker_m
  use AbeFactory_m
  use AbeClientInformationInterface_m
  use LicensingException_m
  use TransformInterface_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoInterface_m
  implicit none

  type, extends(JObject) :: TransformInfoObjectFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_2 => TransformInfoObjectFactory_jm_getInstance_2
  end type

  class(TransformInfoObjectFactory), pointer, save :: TransformInfoObjectFactory_jcell_instance => null()
  logical, save :: TransformInfoObjectFactory_jset_instance = .false.

contains

  function TransformInfoObjectFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoObjectFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoObjectFactory)
      jresult => object
    end select
  end function

  function TransformInfoObjectFactory_jstatic_instance() result(jresult)
    class(TransformInfoObjectFactory), pointer :: jresult
    if (.not. TransformInfoObjectFactory_jset_instance) then
      TransformInfoObjectFactory_jset_instance = .true.
      TransformInfoObjectFactory_jcell_instance => TransformInfoObjectFactory_jnew_0()
    end if
    jresult => TransformInfoObjectFactory_jcell_instance
  end function

  subroutine TransformInfoObjectFactory_jsetstatic_instance(jvalue)
    class(TransformInfoObjectFactory), target, optional :: jvalue
    TransformInfoObjectFactory_jset_instance = .true.
    if (present(jvalue)) then
      TransformInfoObjectFactory_jcell_instance => jvalue
    else
      TransformInfoObjectFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function TransformInfoObjectFactory_jnew_0() result(this)
    class(TransformInfoObjectFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoObjectFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function TransformInfoObjectFactory_jm_getInstance_0() result(jresult)
    class(TransformInfoObjectFactory), pointer :: jresult
        jresult => TransformInfoObjectFactory_jstatic_instance()
        return
  end function

  recursive function TransformInfoObjectFactory_jm_getInstance_2(this, j_abeClientInformation, j_transformInfoInterface) result(jresult)
    class(TransformInfoObjectFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(TransformInterface), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    type(JRef), allocatable :: j_params(:)
    type(JRef), allocatable :: j_classes(:)
    class(TransformInterface), pointer :: j_anyType
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(AbeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N70184 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70184%jm_contains_1(jtemp1%f_TAGHELPERFACTORY)) then
                j_commonStrings => CommonStrings_jm_getInstance_0()
                call this%f_logUtil%jm_putF_3(('Creating View: ' // j_transformInfoInterface%jm_getName_0()), this, j_commonStrings%f_GET_INSTANCE)
            end if
            end associate
            j_params = JR_newRefArray(1)
            j_classes = JR_newStringArray(1)
            j_classes((0) + 1)%v => 'TransformInfoInterface'
            j_params((0) + 1)%v => j_transformInfoInterface
            jtemp2 => AbeFactory_jm_getInstance_0()
            j_anyType => TransformInterface_jcast(jtemp2%jm_getInstance_4(j_abeClientInformation, j_transformInfoInterface%jm_getObjectFile_0(), j_classes, j_params))
            if ((.not. associated(j_anyType))) then
                if (present(j_transformInfoInterface)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nNo Such View Name: '))
                    jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoInterface%jm_getName_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nNo Such View Object: '))
                    jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoInterface%jm_getObjectFile_0())
                    error stop JR_toString(JR_newJObject('Exception'))
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
            end if
            jresult => j_anyType
            return
  end function
end module TransformInfoObjectFactory_m

