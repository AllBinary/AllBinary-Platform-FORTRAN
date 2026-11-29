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
! package org.allbinary.business.user.commerce.shipping
module ShippingMethodsFactory_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use DynamicObjectData_m
  use StoreFrontInterface_m
  use BasicWeightShippingModuleView_m
  use NoShippingModuleView_m
  use ShippingInterface_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use DomDocumentHelper_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use CryptFileReader_m
  use AbPath_m
  use AbPathData_m
  use StringMaker_m
  use AbeFactory_m
  use AbeClientInformationInterface_m
  use TransformInfoObjectConfigData_m
  use Document_m
  use Node_m
  use NodeList_m
  use ShippingMethodsData_m
  use ShippingMethodData_m
  implicit none

  type, extends(JObject) :: ShippingMethodsFactory
    class(ShippingInterface), pointer :: f_defaultShippingMethodInterface => null()
    class(Document), pointer :: f_document => null()
    class(BasicArrayList), pointer :: f_shippingVector => null()
  contains
    procedure :: jm_getInstance_0 => ShippingMethodsFactory_jm_getInstance_0
    procedure :: jm_getDefaultInstance_0 => ShippingMethodsFactory_jm_getDefaultInstance_0
  end type

  character(len=:), allocatable, save :: ShippingMethodsFactory_jcell_SHIPPINGMETHODSFILEPATHSTRING
  logical, save :: ShippingMethodsFactory_jset_SHIPPINGMETHODSFILEPATHSTRING = .false.
  character(len=:), allocatable, save :: ShippingMethodsFactory_jcell_SHIPPINGMETHODSFILENAME
  logical, save :: ShippingMethodsFactory_jset_SHIPPINGMETHODSFILENAME = .false.

contains

  function ShippingMethodsFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ShippingMethodsFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ShippingMethodsFactory)
      jresult => object
    end select
  end function

  function ShippingMethodsFactory_jstatic_SHIPPINGMETHODSFILEPATHSTRING() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingMethodsFactory_jset_SHIPPINGMETHODSFILEPATHSTRING) then
      ShippingMethodsFactory_jset_SHIPPINGMETHODSFILEPATHSTRING = .true.
    end if
    jresult = ShippingMethodsFactory_jcell_SHIPPINGMETHODSFILEPATHSTRING
  end function

  subroutine ShippingMethodsFactory_jsetstatic_SHIPPINGMETHODSFILEPATHSTRING(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingMethodsFactory_jset_SHIPPINGMETHODSFILEPATHSTRING = .true.
    ShippingMethodsFactory_jcell_SHIPPINGMETHODSFILEPATHSTRING = jvalue
  end subroutine

  function ShippingMethodsFactory_jstatic_SHIPPINGMETHODSFILENAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ShippingMethodsFactory_jset_SHIPPINGMETHODSFILENAME) then
      ShippingMethodsFactory_jset_SHIPPINGMETHODSFILENAME = .true.
      ShippingMethodsFactory_jcell_SHIPPINGMETHODSFILENAME = 'shippingMethods.xml'
    end if
    jresult = ShippingMethodsFactory_jcell_SHIPPINGMETHODSFILENAME
  end function

  subroutine ShippingMethodsFactory_jsetstatic_SHIPPINGMETHODSFILENAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ShippingMethodsFactory_jset_SHIPPINGMETHODSFILENAME = .true.
    ShippingMethodsFactory_jcell_SHIPPINGMETHODSFILENAME = jvalue
  end subroutine

  recursive function ShippingMethodsFactory_jnew_2(j_abeClientInformation, j_storeFrontInterface) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(StoreFrontInterface), target, optional :: j_storeFrontInterface
    class(ShippingMethodsFactory), pointer :: this
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_sep
    class(AbPath), pointer :: j_abPath
    character(len=:), allocatable :: j_data
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_node
    class(NodeList), pointer :: j_shippingMethodNodeChildren
    class(Node), pointer :: j_shippingMethodNameNode
    class(Node), pointer :: j_classNameNode
    character(len=:), allocatable :: j_shippingMethodClassName
    class(ShippingInterface), pointer :: j_shippingMethodInterface
    class(Node), pointer :: j_defaultShippingMethodNameNode
    character(len=:), allocatable :: j_defaultShippingMethodNameNodeValue
    integer(4) :: j_index
    class(AbPathData), pointer :: jtemp2
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp3
    class(CryptFileReader), pointer :: jtemp4
    class(TransformInfoObjectConfigData), pointer :: jtemp5
    class(TransformInfoObjectConfigData), pointer :: jtemp6
    class(AbeFactory), pointer :: jtemp7
    logical :: jsc_N73189
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ShippingMethodsFactory'
    
    
    
        j_stringBuffer => StringMaker_jnew_0()
        jtemp2 => AbPathData_jm_getInstance_0()
        j_sep = jtemp2%f_SEPARATOR
        jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getMainPath_0())
        jtemp3 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%f_XSLPATH)
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontInterface%jm_getName_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_sep)
        jdiscardRef => j_stringBuffer%jm_append_1(ShippingMethodsFactory_jstatic_SHIPPINGMETHODSFILEPATHSTRING())
        j_abPath => AbPath_jcast(AbPath_jnew_2(j_stringBuffer%jm_toString_0(), ShippingMethodsFactory_jstatic_SHIPPINGMETHODSFILENAME()))
        jtemp5 => TransformInfoObjectConfigData_jm_getInstance_0()
        jtemp6 => TransformInfoObjectConfigData_jm_getInstance_0()
        jtemp4 => CryptFileReader_jnew_2(jtemp5%f_UNCRYPTED_EXTENSION, jtemp6%f_ENCRYPTED_EXTENSION)
        j_data = jtemp4%jm_get_1(j_abPath)
        this%f_document => DomDocumentHelper_jm_create_1(j_data)
        this%f_shippingVector => BasicArrayListD_jnew_0()
        j_nodeList => this%f_document%jm_getElementsByTagName_1(ShippingMethodsData_jstatic_NAME())
        j_index = 0
        do while ((j_index < j_nodeList%jm_getLength_0()))
            j_node => j_nodeList%jm_item_1(j_index)
            j_shippingMethodNodeChildren => j_node%jm_getChildNodes_0()
            j_shippingMethodNameNode => DomSearchHelper_jm_getNode_2(ShippingMethodData_jstatic_NAME(), j_shippingMethodNodeChildren)
            j_classNameNode => DomSearchHelper_jm_getNode_2(DynamicObjectData_jstatic_NAME(), j_shippingMethodNameNode%jm_getChildNodes_0())
            j_shippingMethodClassName = DomNodeHelper_jm_getTextNodeValue_1(j_classNameNode)
            jtemp7 => AbeFactory_jm_getInstance_0()
            j_shippingMethodInterface => ShippingInterface_jcast(jtemp7%jm_getInstance_2(j_abeClientInformation, j_shippingMethodClassName))
            jdiscardBoolean = this%f_shippingVector%jm_add_1(j_shippingMethodInterface)
            j_defaultShippingMethodNameNode => DomSearchHelper_jm_getNode_2(ShippingMethodData_jstatic_DEFAULT(), j_shippingMethodNameNode%jm_getChildNodes_0())
            j_defaultShippingMethodNameNodeValue = DomNodeHelper_jm_getTextNodeValue_1(j_defaultShippingMethodNameNode)
            jsc_N73189 = .true.
            if (jsc_N73189) then
                jsc_N73189 = (JR_compareTo(j_defaultShippingMethodNameNodeValue, ShippingMethodData_jstatic_DEFAULT()) == 0)
            end if
            if (jsc_N73189) then
                this%f_defaultShippingMethodInterface => j_shippingMethodInterface
            end if
            j_index = j_index + 1
        end do
        if ((this%f_shippingVector%jm_size_0() < 1)) then
            this%f_defaultShippingMethodInterface => BasicWeightShippingModuleView_jnew_0()
            jdiscardBoolean = this%f_shippingVector%jm_add_1(this%f_defaultShippingMethodInterface)
            jdiscardBoolean = this%f_shippingVector%jm_add_1(NoShippingModuleView_jnew_0())
        end if
  end function

  recursive function ShippingMethodsFactory_jm_getInstance_0(this) result(jresult)
    class(ShippingMethodsFactory), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_shippingVector
        return
  end function

  recursive function ShippingMethodsFactory_jm_getDefaultInstance_0(this) result(jresult)
    class(ShippingMethodsFactory), target :: this
    class(ShippingInterface), pointer :: jresult
        jresult => this%f_defaultShippingMethodInterface
        return
  end function
end module ShippingMethodsFactory_m

