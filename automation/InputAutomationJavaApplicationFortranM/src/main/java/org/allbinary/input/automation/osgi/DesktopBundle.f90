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
! package org.allbinary.input.automation.osgi
module DesktopBundle_m
  use JR_m
  use Bundle_m
  use BundleContext_m
  use InputAutomationBundleActivator_m
  use BasicTextJDialog_m
  use JDialog_m
  implicit none

  type, extends(JObject) :: DesktopBundle
    class(Bundle), pointer :: f_bundle => null()
  contains
    procedure :: jm_start_0 => DesktopBundle_jm_start_0
  end type

  character(len=:), allocatable, save :: DesktopBundle_jcell_DESKTOP_SYMBOLIC_NAME
  logical, save :: DesktopBundle_jset_DESKTOP_SYMBOLIC_NAME = .false.

contains

  function DesktopBundle_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DesktopBundle), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DesktopBundle)
      jresult => object
    end select
  end function

  function DesktopBundle_jstatic_DESKTOP_SYMBOLIC_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. DesktopBundle_jset_DESKTOP_SYMBOLIC_NAME) then
      DesktopBundle_jset_DESKTOP_SYMBOLIC_NAME = .true.
      DesktopBundle_jcell_DESKTOP_SYMBOLIC_NAME = 'org.knopflerfish.bundle.desktop'
    end if
    jresult = DesktopBundle_jcell_DESKTOP_SYMBOLIC_NAME
  end function

  subroutine DesktopBundle_jsetstatic_DESKTOP_SYMBOLIC_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    DesktopBundle_jset_DESKTOP_SYMBOLIC_NAME = .true.
    DesktopBundle_jcell_DESKTOP_SYMBOLIC_NAME = jvalue
  end subroutine

  recursive function DesktopBundle_jnew_0() result(this)
    class(DesktopBundle), pointer :: this
    class(BundleContext), pointer :: j_bundleContext
    class(JDialog), pointer :: j_textJDialog
    type(JRef), allocatable :: j_bundleArray(:)
    class(Bundle), pointer :: j_bundle
    character(len=:), allocatable :: j_symbolicName
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'DesktopBundle'
    
        j_bundleContext => InputAutomationBundleActivator_jm_getBundleContext_0()
        if (associated(j_bundleContext)) then
            j_bundleArray = j_bundleContext%jm_getBundles_0()
            j_index = 0
            do while ((j_index < size(j_bundleArray, 1)))
                j_bundle => Bundle_jcast(j_bundleArray((j_index) + 1)%v)
                j_symbolicName = j_bundle%jm_getSymbolicName_0()
                if ((JR_compareTo(j_symbolicName, DesktopBundle_jstatic_DESKTOP_SYMBOLIC_NAME()) == 0)) then
                    this%f_bundle => j_bundle
                end if
                j_index = j_index + 1
            end do
        else
            j_textJDialog => BasicTextJDialog_jnew_1('BundlContext is Null')
            call j_textJDialog%jm_setVisible_1(.true.)
        end if
  end function

  recursive subroutine DesktopBundle_jm_start_0(this)
    class(DesktopBundle), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_bundle%jm_start_0()
  end subroutine
end module DesktopBundle_m

