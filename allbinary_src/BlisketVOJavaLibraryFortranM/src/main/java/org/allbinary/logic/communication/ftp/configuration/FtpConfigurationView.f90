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
! package org.allbinary.logic.communication.ftp.configuration
module FtpConfigurationView_m
  use JR_m
  use HashMap_m
  use DomNodeHelper_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use Document_m
  use Node_m
  use NodeList_m
  use FtpConfigurationInterface_m
  use FtpConfiguration_m
  use FtpConfigurationData_m
  use FtpConfigurationMapping_m
  implicit none

  type, extends(DomNodeInterface) :: FtpConfigurationView
    class(FtpConfigurationInterface), pointer :: f_ftpConfigurationInterface => null()
  contains
    procedure :: jm_toXmlNode_1 => FtpConfigurationView_jm_toXmlNode_1
    procedure :: jm_getFtpConfigurationInterface_0 => FtpConfigurationView_jm_getFtpConfigurationInterface_0
    procedure :: jm_setFtpConfigurationInterface_1 => FtpConfigurationView_jm_setFtpConfigurationInterface_1
  end type


contains

  function FtpConfigurationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FtpConfigurationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FtpConfigurationView)
      jresult => object
    end select
  end function

  recursive function FtpConfigurationView_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(FtpConfigurationView), pointer :: this
    class(NodeList), pointer :: j_chileNodeList
    character(len=:), allocatable :: j_server
    character(len=:), allocatable :: j_userName
    character(len=:), allocatable :: j_password
    character(len=:), allocatable :: j_path
    class(FtpConfigurationInterface), pointer :: jtemp1
    class(FtpConfigurationInterface), pointer :: jtemp2
    class(FtpConfigurationInterface), pointer :: jtemp3
    class(FtpConfigurationInterface), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'FtpConfigurationView'
    
        call this%jm_setFtpConfigurationInterface_1(FtpConfigurationInterface_jcast(FtpConfiguration_jnew_0()))
        j_chileNodeList => j_node%jm_getChildNodes_0()
        j_server = DomNodeHelper_jm_getTextNodeValue_2(FtpConfigurationData_jstatic_SERVER(), j_chileNodeList)
        jtemp1 => this%jm_getFtpConfigurationInterface_0()
        call jtemp1%jm_setServer_1(j_server)
        j_userName = DomNodeHelper_jm_getTextNodeValue_2(FtpConfigurationData_jstatic_USERNAME(), j_chileNodeList)
        jtemp2 => this%jm_getFtpConfigurationInterface_0()
        call jtemp2%jm_setUserName_1(j_userName)
        j_password = DomNodeHelper_jm_getTextNodeValue_2(FtpConfigurationData_jstatic_PASSWORD(), j_chileNodeList)
        jtemp3 => this%jm_getFtpConfigurationInterface_0()
        call jtemp3%jm_setPassword_1(j_password)
        j_path = DomNodeHelper_jm_getTextNodeValue_2(FtpConfigurationData_jstatic_PATH(), j_chileNodeList)
        jtemp4 => this%jm_getFtpConfigurationInterface_0()
        call jtemp4%jm_setPath_1(j_path)
  end function

  recursive function FtpConfigurationView_jnew_1b(j_ftpConfigurationInterface) result(this)
    class(FtpConfigurationInterface), target, optional :: j_ftpConfigurationInterface
    class(FtpConfigurationView), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'FtpConfigurationView'
    
        call this%jm_setFtpConfigurationInterface_1(j_ftpConfigurationInterface)
  end function

  recursive function FtpConfigurationView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(FtpConfigurationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(FtpConfigurationMapping), pointer :: j_ftpConfigurationMapping
    class(HashMap), pointer :: j_hashMap
    class(Node), pointer :: j_node
        j_ftpConfigurationMapping => FtpConfigurationMapping_jnew_1(this%jm_getFtpConfigurationInterface_0())
        j_hashMap => j_ftpConfigurationMapping%jm_toHashMap_0()
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, FtpConfigurationData_jstatic_NAME(), j_hashMap)
        jresult => j_node
        return
  end function

  recursive function FtpConfigurationView_jm_getFtpConfigurationInterface_0(this) result(jresult)
    class(FtpConfigurationView), target :: this
    class(FtpConfigurationInterface), pointer :: jresult
        jresult => this%f_ftpConfigurationInterface
        return
  end function

  recursive subroutine FtpConfigurationView_jm_setFtpConfigurationInterface_1(this, j_ftpConfigurationInterface)
    class(FtpConfigurationView), target :: this
    class(FtpConfigurationInterface), target, optional :: j_ftpConfigurationInterface
        this%f_ftpConfigurationInterface => j_ftpConfigurationInterface
  end subroutine
end module FtpConfigurationView_m

