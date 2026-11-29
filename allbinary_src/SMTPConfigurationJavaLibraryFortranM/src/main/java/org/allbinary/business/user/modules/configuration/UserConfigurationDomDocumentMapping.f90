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
! package org.allbinary.business.user.modules.configuration
module UserConfigurationDomDocumentMapping_m
  use JR_m
  use DomDocumentHelper_m
  use XmlDocumentHelper_m
  use DomDocumentMappingInterface_m
  use Document_m
  use Node_m
  use UserConfigurationInterface_m
  use UserConfigurationView_m
  implicit none

  type, extends(DomDocumentMappingInterface) :: UserConfigurationDomDocumentMapping
    class(UserConfigurationInterface), pointer :: f_userConfigurationInterface => null()
  contains
    procedure :: jm_toXmlDoc_0 => UserConfigurationDomDocumentMapping_jm_toXmlDoc_0
    procedure :: jm_toDomDocumentString_0 => UserConfigurationDomDocumentMapping_jm_toDomDocumentString_0
  end type


contains

  function UserConfigurationDomDocumentMapping_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserConfigurationDomDocumentMapping), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserConfigurationDomDocumentMapping)
      jresult => object
    end select
  end function

  recursive function UserConfigurationDomDocumentMapping_jnew_1(j_userConfigurationInterface) result(this)
    class(UserConfigurationInterface), target, optional :: j_userConfigurationInterface
    class(UserConfigurationDomDocumentMapping), pointer :: this
    allocate(this)
    this%jclass = 'UserConfigurationDomDocumentMapping'
    
        this%f_userConfigurationInterface => j_userConfigurationInterface
  end function

  recursive function UserConfigurationDomDocumentMapping_jm_toXmlDoc_0(this) result(jresult)
    class(UserConfigurationDomDocumentMapping), target :: this
    class(Document), pointer :: jresult
    class(Document), pointer :: j_document
    class(Node), pointer :: j_node
    class(UserConfigurationView), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_document => DomDocumentHelper_jm_create_0()
        jtemp1 => UserConfigurationView_jnew_1(this%f_userConfigurationInterface)
        j_node => jtemp1%jm_toXmlNode_1(j_document)
        call j_document%jm_appendChild_1(j_node)
        jresult => j_document
        return
  end function

  recursive function UserConfigurationDomDocumentMapping_jm_toDomDocumentString_0(this) result(jresult)
    class(UserConfigurationDomDocumentMapping), target :: this
    character(len=:), allocatable :: jresult
        jresult = XmlDocumentHelper_jm_toString_1(this%jm_toXmlDoc_0())
        return
  end function
end module UserConfigurationDomDocumentMapping_m

