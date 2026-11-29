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
! package org.allbinary.input.automation.module.generic.configuration.profile
module GenericProfile_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use DomNodeHelper_m
  use ModDomHelper_m
  use GenericProfileActions_m
  use LogUtil_m
  use Document_m
  use Node_m
  use NodeList_m
  use GenericProfileDataWorkerData_m
  use GenericProfileDataWorkerType_m
  use GenericProfileData_m
  implicit none

  type, extends(JObject) :: GenericProfile
    class(LogUtil), pointer :: f_logUtil => null()
    character(len=:), allocatable :: f_name
    class(BasicArrayList), pointer :: f_vector => null()
    class(GenericProfileActions), pointer :: f_genericProfileActions => null()
  contains
    procedure :: jm_getGenericProfileDataWorkerTypeVector_0 => GenericProfile_jm_getGenericProfileDataWorkerTypeVector_0
    procedure :: jm_add_1 => GenericProfile_jm_add_1
    procedure :: jm_remove_1 => GenericProfile_jm_remove_1
    procedure :: jm_toXmlNode_1 => GenericProfile_jm_toXmlNode_1
    procedure :: jm_getName_0 => GenericProfile_jm_getName_0
    procedure :: jm_setName_1 => GenericProfile_jm_setName_1
    procedure :: jm_getGenericProfileActions_0 => GenericProfile_jm_getGenericProfileActions_0
    procedure :: jm_setGenericProfileActions_1 => GenericProfile_jm_setGenericProfileActions_1
  end type


contains

  function GenericProfile_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfile), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfile)
      jresult => object
    end select
  end function

  recursive function GenericProfile_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(GenericProfile), pointer :: this
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_profileNode
    class(GenericProfileDataWorkerType), pointer :: j_genericProfileDataWorkerType
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericProfile'
    this%f_name = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        call this%jm_setName_1(DomNodeHelper_jm_getTextNodeValue_1(j_node))
        this%f_vector => BasicArrayListD_jnew_0()
        j_nodeList => j_node%jm_getChildNodes_0()
        call this%f_logUtil%jm_putF_3(((('Name: ' // this%jm_getName_0()) // ' Child Nodes: ') // j_nodeList%jm_getLength_0()), this, 'Contructor')
        j_index = 0
        do while ((j_index < j_nodeList%jm_getLength_0()))
            j_profileNode => j_nodeList%jm_item_1(j_index)
            jtemp1 => j_profileNode%jm_getNodeName_0()
            if ((jtemp1%jm_compareTo_1(GenericProfileDataWorkerData_jstatic_NAME()) == 0)) then
                j_genericProfileDataWorkerType => GenericProfileDataWorkerType_jm_getInstance_1(j_profileNode)
                call this%f_logUtil%jm_putF_3(('Adding GenericProfileDataWorkerType: ' // j_genericProfileDataWorkerType%jm_toString_0()), this, 'Contructor')
                jdiscardBoolean = this%f_vector%jm_add_1(j_genericProfileDataWorkerType)
            end if
            j_index = j_index + 1
        end do
  end function

  recursive function GenericProfile_jnew_1b(j_name) result(this)
    character(len=*), intent(in) :: j_name
    class(GenericProfile), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericProfile'
    this%f_name = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        call this%jm_setName_1(j_name)
        this%f_vector => BasicArrayListD_jnew_0()
  end function

  recursive function GenericProfile_jm_getGenericProfileDataWorkerTypeVector_0(this) result(jresult)
    class(GenericProfile), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_vector
        return
  end function

  recursive subroutine GenericProfile_jm_add_1(this, j_genericProfileDataWorkerType)
    class(GenericProfile), target :: this
    class(GenericProfileDataWorkerType), target, optional :: j_genericProfileDataWorkerType
        if ((.not. this%f_vector%jm_contains_1(j_genericProfileDataWorkerType))) then
            jdiscardBoolean = this%f_vector%jm_add_1(j_genericProfileDataWorkerType)
        end if
  end subroutine

  recursive subroutine GenericProfile_jm_remove_1(this, j_genericProfileDataWorkerType)
    class(GenericProfile), target :: this
    class(GenericProfileDataWorkerType), target, optional :: j_genericProfileDataWorkerType
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_vector%jm_remove_1(j_genericProfileDataWorkerType)
  end subroutine

  recursive function GenericProfile_jm_toXmlNode_1(this, j_document) result(jresult)
    class(GenericProfile), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    integer(4) :: j_size
    class(GenericProfileDataWorkerType), pointer :: j_genericProfileDataWorkerType
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => ModDomHelper_jm_createTextNode_3(j_document, GenericProfileData_jstatic_NAME(), this%f_name)
        j_size = this%f_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_genericProfileDataWorkerType => GenericProfileDataWorkerType_jcast(this%f_vector%jm_get_1(j_index))
            call j_node%jm_appendChild_1(j_genericProfileDataWorkerType%jm_toXmlNode_1(j_document))
            j_index = j_index + 1
        end do
        jresult => j_node
        return
  end function

  recursive function GenericProfile_jm_getName_0(this) result(jresult)
    class(GenericProfile), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive subroutine GenericProfile_jm_setName_1(this, j_name)
    class(GenericProfile), target :: this
    character(len=*), intent(in) :: j_name
        this%f_name = j_name
  end subroutine

  recursive function GenericProfile_jm_getGenericProfileActions_0(this) result(jresult)
    class(GenericProfile), target :: this
    class(GenericProfileActions), pointer :: jresult
        jresult => this%f_genericProfileActions
        return
  end function

  recursive subroutine GenericProfile_jm_setGenericProfileActions_1(this, j_genericProfileActions)
    class(GenericProfile), target :: this
    class(GenericProfileActions), target, optional :: j_genericProfileActions
        this%f_genericProfileActions => j_genericProfileActions
  end subroutine
end module GenericProfile_m

