Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048786;
	b=TjuBPcM88fdOYCePVSQOOeNSfAvjuCRtMzjfSh48Gd+hvOad43IdpKaIsLEaMqUmGV94
	 zA7qG6/EFc52fuF5Yt6l4Ic0Fey6XfcQ5/YN8G1qnYyU2QUK3PuXClZmgPqLOgeVem/6+
	 aItq1W9HQozoO1AcwixAyUCeenLPMHGkCuWkw4d1oJeF/Krya5MFDnFVdQo2B1XfdJOAf
	 OEv7WK5cubVx2SS/h2yONOV5Z6HLc5ZpC2dk2LBt18kqEJ79BJxkOTHkwE5c+J22l6Ias
	 FiITGWkRwvy8CrS1Nck7DKNAnKIVi6EPGK3iamaxw8tbsKOxJP0AeLxJ5XFaTC5wmdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048786;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ok5nYQz1OrDp/0pCCLPOcLvjAXh82cIEOxDDhinFsJg=;
	b=JSYa+M9qr54mm95Am59BnYiMDZ3oCrydt+2EbI36fT66da09ugcK/WUYA6DZmk1bUfD4
	 NwOI6hFy8KJxLhPj3SfVhuYNrbY8A2c3230tHwNhyp+dD8/5CEF/r4WLocEtszHmnCNwH
	 EsF+LHyFGAQ3VuzRUS56U/cxBQo23Mp0B/uiIGwoKWXUGUJul7cDuU1OKLEXpRdyOEF0U
	 jdr2+qaT8tM7SegHt6pvtgQIjfmUziry2A8Q6eLt5p5ds7tv5DtN1zFJBkJaTUuyvp0Gt
	 5HKiN4BgFmCHEBOWFM1DtUzgjJ+vvJEY8QISIXELkmmbfQYqlUniqZmo2Wx46/ncxkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jPcIxRze;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86851606A31D;
	Sat, 12 Dec 2026 04:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86851606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jPcIxRze
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797048785; x=1828584785;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=ok5nYQz1OrDp/0pCCLPOcLvjAXh82cIEOxDDhinFsJg=;
  b=jPcIxRzeWf47EJjYG5xMXATFhA/UAvUS2P+aPgmdr2BDRpglLi7MQUCb
   p5fzsDUoG3Ju0PehWoil94U/bPV6vvAiypzE+xFz7R8/GD4SX5EjvgSo9
   Bru7TlfpDONEK8cqHrZoUR8ZnOwIB0GhW91JQuM3lZHp4/XVJXr5BXEOe
   E6CziG2pLun2RoRs9Zx1s7VV+DLzUS+q3pvVzObil9uuaCvFaZpBQk8ER
   3Nu/YX5JXWfxU5GJ1Mow0PEuWlXW0AenYcClys1uznSFskDo1EVqgSpNS
   AUz0vhG3Q80tfiISladBwzpUb3SQ2mALlTYz8b7/cGudK4gsJxmXdN9M8
   w==;
X-CSE-ConnectionGUID: lte44N9zQXC5fc0xEFvJKQ==
X-CSE-MsgGUID: JBpqgIGzTF+Zc6zx9VU96w==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6053100"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="6053100"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 20:13:04 -0800
X-CSE-ConnectionGUID: nU4wv+CgT+aqQi9odm8jSQ==
X-CSE-MsgGUID: D4ajdGzLQqKSXzltvabB7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16164184"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by fmviesa007.fm.intel.com with ESMTP; 11 Dec 2026 20:12:58 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: iommu@lists.linux.dev,
	x86@kernel.org,
	linux-coco@lists.linux.dev,
	kvm@vger.kernel.org
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	yilun.xu@linux.intel.com,
	xiaoyao.li@intel.com,
	Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	Lu Baolu <baolu.lu@linux.intel.com>
Subject: [PATCH v4 0/6] coco/tdx-host: Introduce trusted DMA initialization support
Date: Sat, 12 Dec 2026 11:59:34 +0800
Message-ID: <20261212035940.504658-1-baolu.lu@linux.intel.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

This series lays the groundwork for TDX PCIe link encryption and
trusted DMA. It adds the VT-d interfaces and TDX module interactions
needed to bring an I/O stack into TDX mode, where the TDX module
controls its protected configuration.

The tdx-host driver coordinates the TDX module operations, while the
VT-d driver manages the host IOMMU state. The setup path is designed
to initialize an IOMMU on the first TSM device connect and keep it in
TDX mode until TSM teardown.

TDISP operations are not implemented yet, so TSM registration remains
disabled and trusted DMA setup cannot be initiated through this series
alone. The series is posted for feedback from TDX, TSM, and IOMMU
stakeholders and is not yet intended for merging.

This is part of the effort to implement TDX PCIe Link Encryption:

[ ] Enable TDX module extensions, posted in [3]
[X] Add TDX I/O stack initialization support (this series)
[ ] Add SEAMCALL helpers for TDX PCIe Link Encryption
[ ] Enable PCIe link encryption for trusted I/O, posted in [4]

The series is based on v7.4-rc5 with the TDX module extensions v6
series applied.

The full stack is available at:

  https://github.com/LuBaolu/intel-iommu/commits/iommu/tdxc/enablement-v4

Background:
===========

TDX PCIe link encryption involves an I/O stack containing an IOMMU,
associated root ports, and IDE key configuration resources. The host
normally controls these components, but TDX cannot rely on the host
to protect the configuration used for trusted I/O.

Before TDX-managed link encryption can be established, the I/O stack
must enter a state where the TDX module controls its protected
configuration. This state is called TDX mode. The host retains control
of the existing untrusted DMA path.

TDX mode also prepares the IOMMU for trusted DMA. As described in the
TDX Connect architecture specification [2], VT-d provides:

  1) A trusted DMA translation root table
     - A second root-table address register restricted to SEAM SAI.
     - The TDX module programs it with the root of the trusted DMA
       translation tables.

  2) A trusted invalidation queue
     - A second invalidation-queue address register and dedicated
       head/tail registers, restricted to SEAM SAI.

  3) IOTLB / DID isolation
     - The TDX module owns the half of the domain ID space with the
       MSB set. The host is confined to the lower half.

The intended TSM connect path initializes the I/O stack on the first
device connect behind an IOMMU. It then stays in TDX mode until TSM
teardown, avoiding repeated setup and clear operations on reconnect.

While an IOMMU is acquired for TDX, the VT-d driver confines host domain
IDs to the lower half and blocks writes to its global command (GCMD)
and enhanced command (ECMD) interfaces. TDX guest and device flows will
be addressed in later series.

Breakdown:
==========

- Patch 1: Adds the dmar_tdx_get_params(), dmar_tdx_acquire(), and
  dmar_tdx_release() interfaces. They provide IOMMU parameters and
  reserve the upper half of the domain ID space for TDX. TDXCS-capable
  units are excluded from DMAR hotplug.

- Patch 2: Blocks GCMD and ECMD writes while an IOMMU is acquired for
  TDX. It rejects IOMMUs requiring write-buffer flushing, removes and
  restores the IOMMU PMU across acquire/release, and refuses suspend
  while an IOMMU is acquired.

- Patch 3: Adds TDH.IOMMU.SETUP and TDH.IOMMU.CLEAR SEAMCALL wrappers
  and the IOMMU_MT parameter-page structure.

- Patch 4: Reads the IOMMU_MT_PAGES_COUNT global metadata field when
  TDX Connect is advertised.

- Patch 5: Adds a Link TSM skeleton to tdx-host and checks for TDX
  Connect and Dynamic PAMT support. TSM registration remains disabled
  until the TDISP operations are implemented.

- Patch 6: Adds on-demand trusted DMA setup for each IOMMU on TSM
  connect. It allocates the trusted invalidation-queue buffers and
  metadata pages, acquires the IOMMU, and issues TDH.IOMMU.SETUP.
  IOMMUs remain in TDX mode until TSM teardown. If TDH.IOMMU.CLEAR
  fails, their pages remain allocated and the IOMMU stays acquired.

Changes since v3:
=================
- Rebased on v7.4-rc5 and the TDX extensions v6 series.
- Dropped Dynamic PAMT support for now, including the PAMT helper
  export and IOMMU_MT page handling. TDX Connect remains disabled
  when Dynamic PAMT is in use.
- Dropped the tdx-host.c rename. The trusted DMA code now lives in
  tdx-host.c.

Patch 1:
- Renamed the dmar_tdxc_* interfaces to dmar_tdx_*.
- Cache the DMAR unit as an opaque pointer in dmar_tdx_params, and
  pass those parameters to acquire and release without a pci_dev.
- Reject TDXCS hot-add during validation and warn if such a unit
  reaches hot-remove.
- Use READ_ONCE()/WRITE_ONCE() for lockless max_domain_id accesses.

Patch 2:
- Unregister the IOMMU PMU on acquisition and restore it on release,
  rather than rejecting ECMDs from active perf callbacks.
- Replace the PM notifier with an iommu_suspend() check that returns
  -EBUSY when an IOMMU is acquired. Merge the suspend patch here.

Patch 3:
- Rename the tdh_iommu_setup() parameter-page argument to iommu_mt
  and update the output IOMMU ID only on success.
- Shorten the retry comments and move the cache-coherency explanation
  to the commit message.
- Rework the IOMMU setup/clear commit message to explain TDX mode,
  why the I/O stack must enter it for link encryption, and why setup
  also initializes trusted DMA resources.

Patch 4:
- Clarify that the feature bit enumerates TDX Connect and that the
  metadata describes the pages needed for each IOMMU.
- Considered reorganizing the x86 patches to introduce metadata reads
  and SEAMCALL wrappers alongside their callers, and split IOMMU
  initialization into preparation, memory allocation, and TDX-mode
  entry/exit. Retained the existing split for v4; the proposal will be
  discussed separately.

Patch 5:
- Use explicit error handling in the TSM probe paths.
- Make TSM registration failures non-fatal so TDX module update
  support remains available.

Patch 6:
- Keep each IOMMU in TDX mode from its first device connect until TSM
  teardown, instead of clearing it when the last device disconnects.
  This removes the per-IOMMU user count and avoids reconnect failures
  caused by reuse of upper-half domain IDs.
- Drop the module pin and local stuck state after TDH.IOMMU.CLEAR
  failure. VT-d keeps the IOMMU acquired and rejects later reuse.
- Allocate the IQ buffers and metadata pages as one contiguous block.
  Allocate the parameter page separately and free it after setup.
- Drop CONFIG_TDX_CONNECT and make TDX_HOST_SERVICES depend on
  INTEL_IOMMU.

v3 and before:
- https://lore.kernel.org/r/20261112043054.2664857-1-baolu.lu@linux.intel.com

Known limitations
=================

- TDISP connect operations are not fully implemented yet. TSM registration is
  currently disabled.

- TDX TDISP is not supported when Dynamic PAMT is enabled.

- DMAR hotplug of TDXCS-capable IOMMUs is not supported.

- tdx-host now depends on CONFIG_PCI and CONFIG_INTEL_IOMMU. Disabling either
  also disables its existing version reporting and runtime update services.

- The VT-d syscore suspend guard does not cover hibernation-only
  configurations (e.g., CONFIG_SUSPEND=n, CONFIG_HIBERNATION=y). Addressing
  this in a separate thread is planned.

- A failed TDH.SYS.DISABLE may leave an IOMMU in TDX mode, causing a kernel
  panic during shutdown. Refining the IOMMU shutdown path in a separate
  thread is planned.

- Dropping VT-d PMU counters with inconsistent capabilities leaks their
  capability arrays. A separate fix patch is planned.

- VT-d PMU overflow status may remain pending after unregistration. A
  separate patch clears this before the PMU is re-registered.

- According to section 2.5 of the Intel TDX Connect Architecture Specification,
  certain PCIe Root Port and Root Complex registers are also locked by
  TDH.IOMMU.SETUP. Addressing this in a separate thread is planned.

Testing:
========

Tested trusted DMA initialization through PCI/TSM with two additional
test-only changes:

- Applied Rick Edgecombe's Dynamic PAMT command-line parameter patch [6]
  and disabled Dynamic PAMT.
- Changed the final return in tdx_supports_tdisp() to true, allowing
  TSM registration while retaining the TDX Connect and Dynamic PAMT
  checks.

The setup path was exercised with:

  # echo tsm0 > /sys/bus/pci/devices/$DEVICE/tsm/connect

Successful setup can be confirmed by a kernel message such as:

  tdx-host: Trusted DMA initialized, regbase 0x9a3c0000

The full stack for testing is available at:

  https://github.com/LuBaolu/intel-iommu/commits/iommu/tdxc/enablement-v4-testing

ABI History:
============

TDH.IOMMU.CLEAR previously required the host to provide, as input, the
parameter page used for TDH.IOMMU.SETUP. The ABI has changed to take
only the TDX IOMMU ID. This change is not yet reflected in the public
ABI specification [1], so the two may differ.

The TDX Connect ABI specification should include a dedicated section
listing all IOMMU registers whose use must be coordinated between legacy,
host-managed operation and trusted, TDX-module-managed operation. This
would let host IOMMU drivers avoid accesses that interfere with the TDX
module while an IOMMU is in Secure TDX Mode. GCMD and ECMD are confirmed
to be in scope; additional registers may be identified as the
specification is clarified.

Reference:
==========

Implementation details follow the interfaces and behavior defined in the
Intel TDX Connect ABI Specification [1] and the Intel TDX Connect
Architecture Specification [2].

A full preview of these dependencies and follow-up changes is available
at [5].

Link: https://cdrdv2.intel.com/v1/dl/getContent/858625 # [1]
Link: https://www.intel.com/content/www/us/en/content-details/862706/intel-tdx-connect-architecture-specification.html # [2]
Link: https://lore.kernel.org/all/20261202-tdx-module-ext-v6-0-f6d8510fe498@linux.intel.com/ # [3]
Link: https://lore.kernel.org/all/20261116111037.3478844-1-chao.gao@intel.com # [4]
Link: https://github.com/intel-staging/tdx/tree/tdisp_phase1 # [5]
Link: https://lore.kernel.org/all/20261126005417.976523-1-rick.p.edgecombe@intel.com/ # [6]

AI was used under supervision to review code, refine comments and commit
messages and explore ways to improve readability. Any feedback is highly
appreciated.

Thanks,
Baolu

Lu Baolu (6):
  iommu/vt-d: Add interface for tdx-host trusted DMA
  iommu/vt-d: Block GCMD and ECMD writes while acquired for TDX mode
  x86/virt/tdx: Add SEAMCALL wrappers for TDX I/O stack setup
  x86/virt/tdx: Read global metadata for TDX Connect
  coco/tdx-host: Add skeleton to support PCI link encryption
  coco/tdx-host: Enable trusted DMA on IOMMUs on TSM connect

 drivers/virt/coco/tdx-host/Kconfig          |   3 +
 arch/x86/include/asm/tdx.h                  |  15 +
 arch/x86/include/asm/tdx_global_metadata.h  |   5 +
 arch/x86/virt/vmx/tdx/tdx.h                 |   2 +
 drivers/iommu/intel/iommu.h                 |   6 +
 include/linux/dmar.h                        |  19 ++
 arch/x86/virt/vmx/tdx/tdx.c                 |  45 ++-
 arch/x86/virt/vmx/tdx/tdx_global_metadata.c |  20 ++
 drivers/iommu/intel/dmar.c                  | 168 +++++++++-
 drivers/iommu/intel/iommu.c                 |  41 ++-
 drivers/iommu/intel/irq_remapping.c         |  10 +
 drivers/virt/coco/tdx-host/tdx-host.c       | 354 +++++++++++++++++++-
 12 files changed, 677 insertions(+), 11 deletions(-)

-- 
2.53.0

