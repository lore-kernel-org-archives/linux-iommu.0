Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797746963;
	b=KFTUaK74yigjxlu6q2mCqylaIHmLznYv8AgSYxPlWFZYCGHojv39RkH/D/j24WJu/BYk
	 dFOHmuMcpWgJ4djzY1HnmAThLKiVXBWTOj4yGo8xEKZf1y6vYx2VkKhUIST8eseetWP6m
	 AG6HYTRZuWgMCgBChCA9ui8yv1fAYtfJFOl88lqzNUQRPS5THPz/Ya3gPd5I/Ggg/jCl4
	 rc3NtdQ2bG7kbPFy0eQHAYwQWLpZSoUfMlVTZ9nTbF0aPpTxndo2TQJtlaTBF7uJs3W4h
	 eT9FkHOWPawxGl0MsXa97qZ21oVwHcX+8MDdl+ERI6mjhFEwp5xIsa6JbfEvvvHQLGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797746963;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=RD2igLNO5ROcVwvUioxiNtWNcJQsn9kY6cl7pKQZ6U4=;
	b=IrDJ+kPj3xJW2xlrYbWxUOE073oeF3PTJnBponMXh3glPbOuc+Kq0VUr5AEvgjIWELO3
	 9j36xcXg8YJMSh98JuOB8Eymn5rNqtSUUozSSE40MbycWb0TpfK1i8geTIshwt5GIm1Zj
	 4Zjk4Vo3IcZxqtC8Bofcoaf6W+52m7Y2Hc6rM2Yq5mU8MNjH+YP/AZa+FjAJH0zh5PX/2
	 VsuDrxfxjjSroqVqNII7YhtCFnkzOq5YM6kBUZx/TrV2nxadC0DHR/0hOoHBnrCgg7Fcn
	 gRPcsIDJR/3YeEsRXZtrjcd235iMl4bTOrpVwCVGs46ulBChuUFeo2fhojPAzH+MBrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58A36606A339
	for <iommu@lists.linux.dev>; Sun, 20 Dec 2026 06:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A36606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p200300f6af176eecdb3df89f8bfd5b61.dip0.t-ipconnect.de [IPv6:2003:f6:af17:6eec:db3d:f89f:8bfd:5b61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id ABAB91C1A4D;
	Sun, 20 Dec 2026 07:09:14 +0100 (CET)
Date: Sun, 20 Dec 2026 07:09:13 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Will Deacon <will@kernel.org>, linux-kernel@vger.kernel.org, 
	iommu@lists.linux.dev
Subject: [git pull] IOMMU Updates for Linux v7.5
Message-ID: <aydw5zONqgN8AvbA@8bytes.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/iommu/linux.git tags/iommu-updates-v7.5

for you to fetch changes up to 3fa8ec2639bf27bab26120a2030f4bcd6073fd28:

  Merge branches 'allwinner/sun50i', 'apple/dart', 'arm/smmu/updates', 'arm/smmu/bindings', 'fsl/pamu', 'hyper-v', 'mediatek', 'qualcomm/msm', 'renesas/ipmmu', 'rockchip', 'samsung/exynos', 'riscv', 'virtio', 'intel/vt-d', 'amd/amd-vi' and 'core' into next (2026-12-18 11:52:21 +0100)

----------------------------------------------------------------
IOMMU updates for v7.5

  - Core:
    - Hold IOMMU group references across bus probing, fix sysfs
      registration error cleanup, and pass no old domain when attaching
      a deferred device for the first time.
    - Restore queued IOTLB invalidation in dma_iova_destroy() to recover
      NVMe throughput in non-strict mode. Skip redundant address lookups
      on unmap for coherent devices without SWIOTLB.
    - Charge memory allocated while handling SVA I/O page faults to the
      faulting address space's memory cgroup.
    - Avoid full IOTLB flushes when generic page-table unmaps remove
      nothing. Add KUnit coverage and suppress false page-table leak
      reports on SMP.
    - Fix attachment handle lifetime during group and PASID detach or
      replacement, and reject same-domain replacements.

  - AMD IOMMU:
    - Fix SVA PASID and GCR3 table lifetime, restore SVA PASIDs after a
      PCI reset, and drain hardware page requests before tearing down
      PASIDs or devices.
    - Fix page-request completion and overflow handling, and serialize
      fault reporting with device detach.
    - Serialize device-table updates per PCI segment, simplify DMA alias
      handling, and remove redundant invalidations.
    - Fix interrupt setup and failure cleanup, disable firmware-enabled
      GAPPI, and accept firmware-described IOAPIC mappings in guests
      without a matching PCI class.
    - Preserve the completion sequence across SEV-SNP kdump, reclaim
      only firmware-owned IOMMU buffers, and complete CCP shutdown
      cleanup if reclaim fails.
    - Honor the firmware-reported physical address limit and skip the
      forced identity-mapping quirk for discrete GPUs with a ROM BAR
      and for GPU virtual functions.

  - ARM SMMUv2:
    - Device-tree bindings update to support Qualcomm MSM8952, SM7250 and
      Halliday SoCs.
    - Work around broken TLB invalidation for page sizes > 4K on Qualcomm
      SMMU-500 implementation.
    - Fix TLB invalidation loop for Qualcomm IOMMU driver.
    - Fix TLB invalidation logic in flush_tlb_all() for Qualcomm SMMU used
      by GPU on DB410C.
    - Force identity domain for specific Qualcomm IOMMU clients.
    - Fix Adreno SMMU register access on Qualcomm SM7250.
    - Add support for interconnect bandwith voting on Qualcomm SoCs using
      MMU-500 and Adreno.
    - Minor fixes.

  - ARM SMMUv3:
    - Device-tree bindings update to support MMU-600 implementation used for
      PCIe on RK3588.
    - Add support for kdump() to inherit live SMMU state from the previous
      kernel.
    - Rework TLB invalidation in preparation for Generic IOMMUPT support.
    - Be stricter about memory attributes used by non-coherent SMMU
      accesses.
    - Add support for an optional clock.
    - Minor fixes.

  - Allwinner sun50i:
    - Propagate TLB invalidation timeouts so the core can roll back
      failed map operations.

  - Apple DART:
    - Propagate errors from IOMMU group creation.

  - Freescale PAMU:
    - Release domain resources and slab caches on initialization or
      registration failure.

  - Hyper-V:
    - Add a dedicated maintainer entry under the IOMMU tree.

  - Intel VT-d:
    - Preserve shared cache tags when removing devices behind Intel VMD
      and program scalable-mode context entries for DMA aliases.
    - Share firmware-reserved memory regions among root-bus PCI
      functions in the same IOMMU group. Disable superpages on Haswell
      when integrated graphics is enabled.
    - Fix SVA and PASID teardown, page-request queue setup, fault-drain
      ordering, and cleanup of ATS device tracking and IRQ allocations.

  - MediaTek IOMMU:
    - Release a device-tree node reference on probe failure.

  - Qualcomm IOMMU:
    - Use identity domains by default for GPU and display clients in the
      secure and legacy MSM drivers.
    - Fix full and per-context TLB invalidation in the secure driver and
      unwind clocks if secure configuration restore fails.
    - Add a device-tree compatible for the MSM8952 IOMMU.

  - Renesas IPMMU-VMSA:
    - Keep shared micro-TLBs enabled while in use and propagate errors
      when adding firmware IDs.

  - RISC-V IOMMU:
    - Use designated initializers in the ACPI match table.

  - Rockchip:
    - Prevent fault handlers from walking page tables after the MMU is
      disabled and simplify device-tree translation.

  - Samsung Exynos:
    - Limit domains to 32-bit IOVAs, unmap level-2 tables before freeing
      them, and unwind runtime PM on registration failure.

  - Virtio IOMMU:
    - Unbind endpoint drivers before IOMMU removal, unregister the IOMMU
      before removing its sysfs entry, and disable manual driver unbind
      through sysfs.

----------------------------------------------------------------
Ahmed Abdelfattah (1):
      iommu/vt-d: Set up scalable mode context entries for DMA aliases

Amita Mishra (1):
      iommu/arm-smmu-v3: Support IOPF for masters with multiple StreamIDs

Ankit Soni (2):
      iommu/amd: Move page-table setup into init_pgtable_params()
      iommu/amd: Adhere to IVINFO[PAsize] for output address limits

Anton Protopopov (1):
      iommu/apple-dart: Properly check the error

Arun Iyengar (2):
      dt-bindings: iommu: arm,smmu-v3: Allow a clock and a reset
      iommu/arm-smmu-v3: Enable an optional clock

Ashish Kalra (3):
      iommu/amd: Reclaim only the IOMMU logs owned by the SNP firmware
      iommu/amd: Remove the RMP lookup and PSMASH from IOMMU page reclaim
      crypto/ccp: Complete SNP shutdown cleanup if IOMMU reclaim fails

Bibek Kumar Patro (2):
      dt-bindings: iommu: arm,smmu: Document interconnects property
      iommu/arm-smmu: Add interconnect bandwidth voting support

Cam Miller (3):
      iommu/virtio: Fix out-of-order teardown in viommu_remove()
      iommu/virtio: Prevent driver unbind via sysfs
      iommu/virtio: Add device links for endpoints

Chris Mason (1):
      iommu/amd: Don't force identity mode for GPU VFs

Daniel Mentz (1):
      iommu/arm-smmu-v3: Align memory attributes for SMMU-originated accesses

Demeter Barna (1):
      iommu/arm-smmu-qcom: Add SM8350 MDSS compatible

Dheeraj Kumar Srivastava (1):
      iommu/amd: Enhance "Command buffer timeout" error message

Dmitry Baryshkov (3):
      iommu/qcom: Invalidate the TLB in flush_iotlb_all
      iommu/qcom: Use identity default domains for the MSM GPU and display
      iommu/arm-smmu-qcom: Use identity default domains for MDP5

Elkin Cruz (3):
      iommu/sysfs: Clear iommu->dev on error in iommu_device_sysfs_add()
      iommu/vt-d: Initialize prq_complete before requesting PRQ IRQ
      iommu/arm-smmu: Fix use-after-free in nvidia_smmu_impl_init()

Fangyu Yu (1):
      iommupt/kunit: Skip the page-table leak check on SMP

Gopikrishna Garmidi (2):
      iommu/qcom: Invalidate the same range on every context bank
      iommu/arm-smmu: Zero the extended implementation structure

Guanghui Feng (2):
      iommu/amd: Do not clear unobserved log overflow status bits
      iommu/amd: Reuse device data for IRTE cache invalidation

Ishu Brar (2):
      dt-bindings: arm-smmu: Document SM7250 SMMU
      iommu/arm-smmu-qcom: Skip PRR setup on SM7250 GPU SMMU

Jason Gunthorpe (2):
      iommu/arm-smmu-v3: Change how the tlbi describes the invalidation
      iommu/arm-smmu-v3: Support the DS expansion of range invalidation SCALE

Joe Damato (1):
      iommu/dma: Skip iova_to_phys() on unmap when unneeded

Joerg Roedel (1):
      Merge branches 'allwinner/sun50i', 'apple/dart', 'arm/smmu/updates', 'arm/smmu/bindings', 'fsl/pamu', 'hyper-v', 'mediatek', 'qualcomm/msm', 'renesas/ipmmu', 'rockchip', 'samsung/exynos', 'riscv', 'virtio', 'intel/vt-d', 'amd/amd-vi' and 'core' into next

Koichiro Den (2):
      iommu/ipmmu-vmsa: Propagate errors from iommu_fwspec_add_ids()
      iommu/ipmmu-vmsa: Keep shared micro-TLBs enabled while in use

Laurence Oberman (1):
      iommu/vt-d: Don't unassign cache tags for real DMA subdevices

Li RongQing (1):
      iommu/amd: RCU-protect iommu_ga_log_notifier

Lu Baolu (5):
      iommu/vt-d: Set FPD when tearing down a PASID entry with fault_ignore
      iommu/vt-d: Serialize SVA unbind teardown with intel_mm_release()
      iommu/vt-d: Avoid relying on pci_ats_supported() for rbtree removal
      iommu/vt-d: Block translation before removing IOPF in blocking attach
      iommu/vt-d: Share RMRRs among functions of a root-bus PCI device

Lucas Tanure (1):
      iommu/rockchip: do not walk the page tables of a disabled MMU

Marek Szyprowski (2):
      iommu/dma: restore flush queue use in dma_iova_destroy()
      iommu/exynos: Limit domain aperture to the 32-bit IOVA space

Mario Limonciello (1):
      iommu/amd: Don't force identity mode for dGPUs with a ROM BAR

Muzaffer Kadir (1):
      dt-bindings: iommu: qcom,iommu: Add MSM8952 IOMMU to SMMUv2 compatibles

Naveen N Rao (AMD) (1):
      iommu/amd: Explicitly disable GAPPI

Nicolin Chen (17):
      iommu: Unpublish the attach handle before the group detach callback
      iommu: Unpublish the attach handle before the PASID detach callback
      iommu: Unpublish the old attach handle before the group replace callback
      iommu: Unpublish the old attach handle before the PASID replace callback
      iommu: Reject a same-domain replace in the attach handle APIs
      iommu: Pass in NULL old_domain when attaching a deferred device
      iommu/arm-smmu-v3: Init the vmid_map ida before the stream table setup
      iommu/arm-smmu-v3: Make the ASID space per SMMU instance
      iommu/arm-smmu-v3: Pack the MSI vectors of the used sources
      iommu/arm-smmu-v3: Add ARM_SMMU_FEAT_EVTQ for the event queue
      iommu/arm-smmu-v3: Disable the EVTQ and the PRIQ in a kdump kernel
      iommu/arm-smmu-v3: Add ARM_SMMU_OPT_KDUMP_ADOPT for kdump kernel
      iommu/arm-smmu-v3-kexec: Reserve crashed kernel's ASIDs and VMIDs
      iommu/arm-smmu-v3-kexec: Implement is_attach_deferred()
      iommu/arm-smmu-v3: Retain CR0_SMMUEN during kdump device reset
      iommu/arm-smmu-v3: Skip RMR bypass for kdump adoption
      iommu/arm-smmu-v3: Detect ARM_SMMU_OPT_KDUMP_ADOPT in probe()

Nizat Mikayilli (1):
      iommu/arm-smmu-qcom: Add SM8550 MDSS compatible

Pawel Zalewski (1):
      iommu/riscv: Use named initializers for acpi_device_id

Peizhe Liu (1):
      iommu/sva: Charge IOPF allocations to the faulting mm's memcg

Peter Chen (1):
      iommu: Hold group references across bus_iommu_probe()

Prakash Gupta (1):
      iommu/arm-smmu: Work around Qualcomm SMMU-500 TLBIVAL granule issue

Rob Clark (2):
      iommu/msm: Use identity domain for GPU and display
      iommu/qcom: Use identity domain for GPU and display

Robin Murphy (1):
      iommu/rockchip: Clarify of_xlate

Runyu Xiao (1):
      iommu/vt-d: Release IRQ vector after request failure

Santosh Shukla (1):
      iommu/amd: Restore an SVA PASID after PCI reset

Stanislav Aleksandrov (1):
      dt-bindings: arm-smmu: Add Halliday SMMU

Suyuan Wang (1):
      iommu/qcom: Disable clocks if restoring the secure config fails

Tobias Laas (1):
      iommu/vt-d: Disable superpages on Haswell when integrated graphics is enabled

Vasant Hegde (29):
      iommu/amd: Continue the completion sequence in SNP kdump
      iommu/amd: Destroy protection domain IDs after the domains are freed
      iommu/amd: Unregister the IOMMUs before disabling them on init failure
      iommu/amd: Log error message when IOMMU interrupt setup failed
      iommu/amd: Remove the shared INTCAPXT domain only after its IRQs are freed
      iommu/amd: Serialize device-table writes with one per-segment lock
      iommu/amd: Identify a DTE entry by its DeviceID
      iommu/amd: Drop the iommu_dev_data allocation for alias devices
      iommu/amd: Clear the event log entry after reporting an I/O page fault
      iommu/amd: Hold the device mutex across a page-fault report
      iommu/amd: Log raw event log
      iommu/amd: Drop redundant flushes when the page table top changes
      iommu/amd: Fix page-counter drift in multi-level GCR3 table teardown
      iommu/amd: Do not allocate GCR3 tables when clearing a PASID
      iommu/amd: Allocate the completion sequence after queueing commands
      iommu/amd: Free the level-1 tables of a two-level GCR3 table
      iommu/amd: Update device attach state only after a successful attach
      iommu/amd: Write the DTE under the domain lock on attach and detach
      iommu/amd: Disable PRI before ATS and PASID
      iommu/amd: Derive the PPR completion GN bit from the request
      iommu/amd: Complete a PPR from a device the IOMMU did not probe
      iommu/amd: Keep the GCR3 table while PASIDs are attached
      iommu/amd: Return -ENOMEM when SVA PASID allocation fails
      iommu/amd: Complete an aborted PPR group only on its last page
      iommu/amd: Discard partial page requests when the PPR log overflows
      iommu/amd: Allocate the GCR3 table from the device
      iommu/amd: Drain the PPR log before detaching an SVA PASID
      iommu/amd: Drain the PPR log before removing a device from the IOPF queue
      iommu/amd: Don't detach SVA PASIDs from the mm release notifier

Venkat Yadlapati (1):
      iommu/arm-smmu-qcom: Add Kaanapali MDSS to the client match table

Wanhui Fu (3):
      iommu/pamu: Free slab caches in pamu_domain_init()
      iommu/fsl: Unwind pamu_domain_init if registration fails
      iommu/pamu: Consolidate pamu_domain_init() error handling

Wei Wang (1):
      iommu/amd: Skip the southbridge IOAPIC PCI class check in guests

Xuheng Li (1):
      iommu/arm-smmu-v3: Invalidate a new level-1 stream table descriptor

Young-Jun Hong (1):
      iommu/exynos: Unmap freed LV2 tables in lv1set_section()

Yu Zhang (1):
      MAINTAINERS: Add dedicated entry for Hyper-V IOMMU

Yuho Choi (1):
      iommu/sun50i: Report TLB invalidation timeouts from iotlb_sync_map

Zhiqi Zhang (1):
      iommu/exynos: Disable runtime PM on registration failure

Ziheng Wei (1):
      iommu/mediatek: release frst_avail_smicomm_node on error path

yeeli (2):
      iommupt: fix full IOTLB flush from a zero length unmap
      iommupt: add a KUnit test for unmapping an empty range

 .../devicetree/bindings/iommu/arm,smmu-v3.yaml     |   8 +
 .../devicetree/bindings/iommu/arm,smmu.yaml        |  31 +
 .../devicetree/bindings/iommu/qcom,iommu.yaml      |   1 +
 MAINTAINERS                                        |  12 +-
 drivers/crypto/ccp/sev-dev.c                       |   7 +-
 drivers/iommu/amd/amd_iommu.h                      |   9 +-
 drivers/iommu/amd/amd_iommu_types.h                |  21 +-
 drivers/iommu/amd/init.c                           | 293 +++++---
 drivers/iommu/amd/iommu.c                          | 589 +++++++++-------
 drivers/iommu/amd/pasid.c                          |  32 +-
 drivers/iommu/amd/ppr.c                            |  92 ++-
 drivers/iommu/apple-dart.c                         |   6 +-
 drivers/iommu/arm/Kconfig                          |   3 +
 drivers/iommu/arm/arm-smmu-v3/Makefile             |   1 +
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3-kexec.c  | 739 +++++++++++++++++++++
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3-sva.c    |  35 +-
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3-test.c   |   4 +-
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c        | 578 +++++++++++-----
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.h        |  91 ++-
 drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c       |   5 +-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c         |  92 ++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h         |   4 +
 drivers/iommu/arm/arm-smmu/arm-smmu.c              |  64 +-
 drivers/iommu/arm/arm-smmu/arm-smmu.h              |   3 +
 drivers/iommu/arm/arm-smmu/qcom_iommu.c            |  44 +-
 drivers/iommu/dma-iommu.c                          | 103 ++-
 drivers/iommu/exynos-iommu.c                       |  10 +-
 drivers/iommu/fsl_pamu.c                           |   5 +-
 drivers/iommu/fsl_pamu.h                           |   1 +
 drivers/iommu/fsl_pamu_domain.c                    |  19 +-
 drivers/iommu/generic_pt/iommu_pt.h                |   7 +-
 drivers/iommu/generic_pt/kunit_iommu_pt.h          |  37 +-
 drivers/iommu/intel/dmar.c                         |   6 +-
 drivers/iommu/intel/iommu.c                        |  88 ++-
 drivers/iommu/intel/pasid.c                        |  36 +-
 drivers/iommu/intel/pasid.h                        |  11 +
 drivers/iommu/intel/prq.c                          |   4 +-
 drivers/iommu/iommu-sva.c                          |   6 +
 drivers/iommu/iommu-sysfs.c                        |   4 +
 drivers/iommu/iommu.c                              | 143 +++-
 drivers/iommu/ipmmu-vmsa.c                         |  42 +-
 drivers/iommu/msm_iommu.c                          |  16 +
 drivers/iommu/mtk_iommu.c                          |   2 +
 drivers/iommu/riscv/iommu-platform.c               |   4 +-
 drivers/iommu/rockchip-iommu.c                     |  36 +-
 drivers/iommu/sun50i-iommu.c                       |  42 +-
 drivers/iommu/virtio-iommu.c                       |  13 +-
 47 files changed, 2668 insertions(+), 731 deletions(-)
 create mode 100644 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3-kexec.c

Please pull.

Thanks,

	Joerg
