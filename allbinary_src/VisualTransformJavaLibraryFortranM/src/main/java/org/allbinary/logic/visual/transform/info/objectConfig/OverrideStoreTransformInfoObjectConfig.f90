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
module OverrideStoreTransformInfoObjectConfig_m
  use JR_m
  use AbeClientInformationInterface_m
  use TransformInfoInterface_m
  use Document_m
  use GenericStoreTransformInfoObjectConfig_m
  implicit none

  type, extends(GenericStoreTransformInfoObjectConfig) :: OverrideStoreTransformInfoObjectConfig
  contains
    procedure :: jm_generate_1 => OverrideStoreTransformInfoObjectConfig_jm_generate_1
  end type


contains

  function OverrideStoreTransformInfoObjectConfig_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OverrideStoreTransformInfoObjectConfig), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OverrideStoreTransformInfoObjectConfig)
      jresult => object
    end select
  end function

  recursive function OverrideStoreTransformInfoObjectConfig_jnew_2(j_abeClientInformation, j_transformInfoInterface) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(OverrideStoreTransformInfoObjectConfig), pointer :: this
    allocate(this)
    this%jclass = 'OverrideStoreTransformInfoObjectConfig'
        continue ! super()
  end function

  recursive function OverrideStoreTransformInfoObjectConfig_jnew_3(j_abeClientInformation, j_transformInfoInterface, j_document) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(Document), target, optional :: j_document
    class(OverrideStoreTransformInfoObjectConfig), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'OverrideStoreTransformInfoObjectConfig'
        continue ! super()
        call this%jm_setDocument_1(this%jm_generate_1(this%jm_toXmlDoc_0()))
  end function

  recursive function OverrideStoreTransformInfoObjectConfig_jnew_4(j_abeClientInformation, j_transformInfoInterface, j_name, j_type) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_type
    class(OverrideStoreTransformInfoObjectConfig), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'OverrideStoreTransformInfoObjectConfig'
        continue ! super()
        call this%jm_setDocument_1(this%jm_generate_1(this%jm_toXmlDoc_0()))
  end function

  recursive function OverrideStoreTransformInfoObjectConfig_jm_generate_1(this, j_objectConfigDocument) result(jresult)
    class(OverrideStoreTransformInfoObjectConfig), target :: this
    class(Document), target, optional :: j_objectConfigDocument
    class(Document), pointer :: jresult
    class(Document), pointer :: j_newObjectConfigDocument
        j_newObjectConfigDocument => this%GenericStoreTransformInfoObjectConfig%jm_generate_1(j_objectConfigDocument)
        jresult => j_newObjectConfigDocument
        return
  end function
end module OverrideStoreTransformInfoObjectConfig_m

