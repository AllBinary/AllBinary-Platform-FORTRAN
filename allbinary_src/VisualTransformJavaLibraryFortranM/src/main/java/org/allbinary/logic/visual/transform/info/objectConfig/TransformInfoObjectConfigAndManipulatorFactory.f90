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
! package org.allbinary.logic.visual.transform.info.objectConfig
module TransformInfoObjectConfigAndManipulatorFactory_m
  use JR_m
  use DomDocumentHelper_m
  use LogUtil_m
  use CryptFileReader_m
  use AbPath_m
  use StringValidationUtil_m
  use AbeClientInformationInterface_m
  use TransformInfoInterface_m
  use Document_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoObjectConfigAndManipulatorFactoryBase_m
  use TransformInfoObjectConfigData_m
  use TransformInfoObjectConfigInterface_m
  use TransformInfoObjectConfig_m
  use GenericStoreTransformInfoObjectConfig_m
  implicit none

  type, extends(TransformInfoObjectConfigAndManipulatorFactoryBase) :: TransformInfoObjectConfigAndManipulatorFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_3 => TransformInfoObjectConfigAndManipulatorFactory_jm_getInstance_3
    procedure :: jm_getInstance_2 => TransformInfoObjectConfigAndManipulatorFactory_jm_getInstance_2
    procedure :: jm_getInstance_3b => TransformInfoObjectConfigAndManipulatorFactory_jm_getI_1af34f18
  end type

  class(TransformInfoObjectConfigAndManipulatorFactory), pointer, save :: TransformInfoObjectConfigAndManipulatorFactory_jcell_instance => null()
  logical, save :: TransformInfoObjectConfigAndManipulatorFactory_jset_instance = .false.

contains

  function TransformInfoObjectConfigAndManipulatorFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoObjectConfigAndManipulatorFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoObjectConfigAndManipulatorFactory)
      jresult => object
    end select
  end function

  function TransformInfoObjectConfigAndManipulatorFactory_jstatic_instance() result(jresult)
    class(TransformInfoObjectConfigAndManipulatorFactory), pointer :: jresult
    if (.not. TransformInfoObjectConfigAndManipulatorFactory_jset_instance) then
      TransformInfoObjectConfigAndManipulatorFactory_jset_instance = .true.
      TransformInfoObjectConfigAndManipulatorFactory_jcell_instance => TransformInfoObjectConfigAndManipulatorFactory_jnew_0()
    end if
    jresult => TransformInfoObjectConfigAndManipulatorFactory_jcell_instance
  end function

  subroutine TransformInfoObjectConfigAndManipulatorFactory_jsetsta_b8e431a7(jvalue)
    class(TransformInfoObjectConfigAndManipulatorFactory), target, optional :: jvalue
    TransformInfoObjectConfigAndManipulatorFactory_jset_instance = .true.
    if (present(jvalue)) then
      TransformInfoObjectConfigAndManipulatorFactory_jcell_instance => jvalue
    else
      TransformInfoObjectConfigAndManipulatorFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function TransformInfoObjectConfigAndManipulatorFactory_jnew_0() result(this)
    class(TransformInfoObjectConfigAndManipulatorFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoObjectConfigAndManipulatorFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function TransformInfoObjectConfigAndManipulatorFactory_jm_getInstance_0() result(jresult)
    class(TransformInfoObjectConfigAndManipulatorFactory), pointer :: jresult
        jresult => TransformInfoObjectConfigAndManipulatorFactory_jstatic_instance()
        return
  end function

  recursive function TransformInfoObjectConfigAndManipulatorFactory_jm_getInstance_3(this, j_abeClientInformation, j_transformInfoInterface, j_objectConfigFileAbPath) result(jresult)
    class(TransformInfoObjectConfigAndManipulatorFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(AbPath), target, optional :: j_objectConfigFileAbPath
    class(TransformInfoObjectConfigInterface), pointer :: jresult
    character(len=:), allocatable :: j_data
    class(CryptFileReader), pointer :: jtemp1
    class(TransformInfoObjectConfigData), pointer :: jtemp2
    class(TransformInfoObjectConfigData), pointer :: jtemp3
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
            jtemp2 => TransformInfoObjectConfigData_jm_getInstance_0()
            jtemp3 => TransformInfoObjectConfigData_jm_getInstance_0()
            jtemp1 => CryptFileReader_jnew_2(jtemp2%f_UNCRYPTED_EXTENSION, jtemp3%f_ENCRYPTED_EXTENSION)
            j_data = jtemp1%jm_get_1(j_objectConfigFileAbPath)
            jresult => this%jm_getInstance_3(j_abeClientInformation, j_transformInfoInterface, DomDocumentHelper_jm_create_1(j_data))
            return
  end function

  recursive function TransformInfoObjectConfigAndManipulatorFactory_jm_getInstance_2(this, j_abeClientInformation, j_transformInfoInterface) result(jresult)
    class(TransformInfoObjectConfigAndManipulatorFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(TransformInfoObjectConfigInterface), pointer :: jresult
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp5
    logical :: jsc_N71873
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
            jsc_N71873 = present(j_transformInfoInterface)
            if (jsc_N71873) then
                jsc_N71873 = (.not. j_stringValidationUtil%jm_isEmpty_1(j_transformInfoInterface%jm_getStoreName_0()))
            end if
            if (jsc_N71873) then
                jresult => TransformInfoObjectConfigInterface_jcast(GenericStoreTransformInfoObjectConfig_jnew_2(j_abeClientInformation, j_transformInfoInterface))
                return
            else
                jresult => TransformInfoObjectConfigInterface_jcast(TransformInfoObjectConfig_jnew_1(j_transformInfoInterface))
                return
            end if
  end function

  recursive function TransformInfoObjectConfigAndManipulatorFactory_jm_getI_1af34f18(this, j_abeClientInformation, j_transformInfoInterface, j_document) result(jresult)
    class(TransformInfoObjectConfigAndManipulatorFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(Document), target, optional :: j_document
    class(TransformInfoObjectConfigInterface), pointer :: jresult
    class(StringValidationUtil), pointer :: j_stringValidationUtil
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp6
    logical :: jsc_N72464
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringValidationUtil => StringValidationUtil_jm_getInstance_0()
            jsc_N72464 = present(j_transformInfoInterface)
            if (jsc_N72464) then
                jsc_N72464 = (.not. j_stringValidationUtil%jm_isEmpty_1(j_transformInfoInterface%jm_getStoreName_0()))
            end if
            if (jsc_N72464) then
                jresult => TransformInfoObjectConfigInterface_jcast(GenericStoreTransformInfoObjectConfig_jnew_3(j_abeClientInformation, j_transformInfoInterface, j_document))
                return
            else
                jresult => TransformInfoObjectConfigInterface_jcast(TransformInfoObjectConfig_jnew_2(j_transformInfoInterface, j_document))
                return
            end if
  end function
end module TransformInfoObjectConfigAndManipulatorFactory_m

function TransformInfoObjectConfigAndManipulatorFactory_jnew_0_jext() result(this)
  use TransformInfoObjectConfigAndManipulatorFactory_m, only: JObject, TransformInfoObjectConfigAndManipulatorFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TransformInfoObjectConfigAndManipulatorFactory_jnew_0()
end function

