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
! package org.allbinary.business.user
module UserDomNode_m
  use JR_m
  use HashMap_m
  use EntryData_m
  use TableMappingInterface_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use StringUtil_m
  use Document_m
  use Node_m
  use UserData_m
  implicit none

  type, extends(DomNodeInterface) :: UserDomNode
    class(TableMappingInterface), pointer :: f_dataMappingInterface => null()
  contains
    procedure :: jm_toXmlNode_1 => UserDomNode_jm_toXmlNode_1
    procedure :: jm_toXmlDoc_0 => UserDomNode_jm_toXmlDoc_0
    procedure :: jm_view_0 => UserDomNode_jm_view_0
  end type


contains

  function UserDomNode_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserDomNode), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserDomNode)
      jresult => object
    end select
  end function

  recursive function UserDomNode_jnew_1(j_dataMappingInterface) result(this)
    class(TableMappingInterface), target, optional :: j_dataMappingInterface
    class(UserDomNode), pointer :: this
    allocate(this)
    this%jclass = 'UserDomNode'
    
        this%f_dataMappingInterface => j_dataMappingInterface
  end function

  recursive function UserDomNode_jm_toXmlNode_1(this, j_document) result(jresult)
    class(UserDomNode), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    character(len=:), allocatable :: j_EMPTY_STRING
    class(HashMap), pointer :: j_hashMap
    class(StringUtil), pointer :: jtemp1
    class(EntryData), pointer :: jtemp2
    class(EntryData), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => StringUtil_jm_getInstance_0()
        j_EMPTY_STRING = jtemp1%f_EMPTY_STRING
        j_hashMap => this%f_dataMappingInterface%jm_toHashMap_0()
        jtemp2 => EntryData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp2%f_LASTMODIFIED, j_EMPTY_STRING)
        jtemp3 => EntryData_jm_getInstance_0()
        jdiscardRef => j_hashMap%jm_put_2(jtemp3%f_ENCRYPTION, j_EMPTY_STRING)
        jdiscardRef => j_hashMap%jm_put_2(UserData_jstatic_PASSWORD(), j_EMPTY_STRING)
        jresult => ModDomHelper_jm_createNameValueNodes_3(j_document, UserData_jstatic_NAME(), j_hashMap)
        return
  end function

  recursive function UserDomNode_jm_toXmlDoc_0(this) result(jresult)
    class(UserDomNode), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function UserDomNode_jm_view_0(this) result(jresult)
    class(UserDomNode), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function
end module UserDomNode_m

