Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578470;
	b=k9o79zGjv95oKSBSVDGe1BCKlCOPlDb6TVbFjSdMW/1YFAsLviyJaD8IRLCqGe75CrxJ
	 J8NJP2vhgEqrGGAByrgo0Oi5TPp001Q5L3DwazA4N3LKW2Grkx+5Sz8gcu8zUGCUc8j8d
	 U/M2w2J1YI8qUc7BqRieFa+BdEiS/j8TysX7s/IaOCj0fxdLHojGmno2289rVOVIm6SO7
	 NhfrE27aWISEwGyBlSNiadjA5rRmpYQvv18sRUmofzdoQ0TwrkO8a2yG4XayRroms8U6G
	 Ej0coHyVfl3zI/rH7GcbgCHtpMnE0oDas03v23jTW5Olra/GuIvI4ZlnMgADLcSStAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578470;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=QFxFQyBD6YXnD6MmxyOyVIvCraiDZNuwI1uSmbg2xIc=;
	b=ESSS0gxUuZ4jFCre/uGJ4znR4NJukCq4Bn91YS2gbqpAuWdsCVtNgOUnVy/6MQgYo6qr
	 XbIYkaPcGx3ZM06SEnEjHS9RMx9tE25QrDdhVTUJlJgjJewX3kY2Fz5ABesh7LCzXfWtX
	 28mEct5Jk7zrE757KuARD9t1T3lKG3Txpb+Y70w5FN667XTaWU8oySlqThs1YCsK/mihS
	 Zkf8MvLw3m5p6WEzJUD32+7r7g1fdANIZ7VPxs5icv0i2gvMllq2LclJqlfylSr4RFWOM
	 o3c9JAogWmu3Ovbhf997saFFd0ccJrc/EzJY8uCc4+O2E7uN2k/Vn25HKifjMyzO4MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=X01aOjOB;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5906606A32E
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 07:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5906606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=X01aOjOB
Received: from eahariha-devbox.internal.cloudapp.net (unknown [20.114.54.184])
	by linux.microsoft.com (Postfix) with ESMTPSA id AAD3E20B716D;
	Thu, 17 Dec 2026 23:21:08 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com AAD3E20B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797578468;
	bh=QFxFQyBD6YXnD6MmxyOyVIvCraiDZNuwI1uSmbg2xIc=;
	h=From:Subject:Date:To:Cc:From;
	b=X01aOjOB+XhvaWWAIkKjMNMUpQ5wMK7L/s/hQEgc321IWRae7NPkxTgYPmMqxJ50R
	 mRm/lTNTvfe4/onWPnVQTSyruQc4Nk6Vdnwce8fWP5RIF+pvgGpeacGcZ8K9tKYD0v
	 zvuKPQYvSRWIXE0HX/VszxH5SLtbPJ/mfMQXkGmU=
From: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
Subject: [PATCH RFC 0/3] Hyper-V: Add SVA support for Linux guests
Date: Fri, 18 Dec 2026 07:20:37 +0000
Message-Id: <20261218-hyperv-pviommu-gsva-v1-0-4e3501505ea1@linux.microsoft.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NzQ6CMBCEX6XZs2tso6hcSXwAr4ZDqQusCT9uS
 6MhvLtVOc7km29m8CRMHnI1g1Bkz0Ofgt4ocK3tG0K+pwxmZzJt9Anb90gScYw8dN2EjY8Wa32
 mrKrpYC1BWo5CNb9+1htcLwWU/9JP1YNc+PpWTOg5pc+wspX1hC6JOeQqHrd7FKehXJYPFF8Cq
 6gAAAA=
X-Change-ID: 20261218-hyperv-pviommu-gsva-f19e6bfe5aae
To: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 zhangyu1@linux.microsoft.com
Cc: jacob.pan@linux.microsoft.com, tgopinath@linux.microsoft.com, 
 mhklinux@outlook.com, wei.huang2@amd.com, nathan.lynch@amd.com, 
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, 
 iommu@lists.linux.dev, 
 Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
X-Mailer: b4 0.16.0

Linux guests on Hyper-V can use assigned PCI devices for DMA, but the
guest IOMMU driver cannot bind those devices to a userspace address
space. As a result, a device cannot use the same virtual addresses as
the process that submits its work.

This patch series adds Shared Virtual Addressing (SVA) support for
PASID-capable PCI devices assigned to a Hyper-V guest. Using the guest
process's CPU page tables for stage-1 I/O translation, the device can
DMA directly to and from userspace buffers using the process's virtual
addresses.

Patch series structure:
* Patch 1 defines the Hyper-V PASID hypercall interface.

* Patch 2 share the x86 Hyper-V guest virtual address list helper with
the IOMMU driver.

* Patch 3 is the meat of this series and uses the hypercalls to manage
PASID bindings and forwards range-selective and PASID-selective
IOTLB invalidations from the guest's MMU notifiers to Hyper-V, which
owns the hardware IOMMU.

Testing:
* This series has been validated with the following devices:
  - Intel DSA devices assigned to the child partition
  - SDXI VF devices assigned to the child partition on AMD platforms. This
    was based on v2 of the SDXI kernel driver[1] combined with an
    LLM-assisted implementation of userspace character device access.

[1]
https://lore.kernel.org/all/20260511-sdxi-base-v2-0-889cfed17e3f@amd.com/

Future work:
- Page Request Interface (PRI) is not supported, so workloads must not
  rely on device page requests to fault in missing mappings. This will
  be addressed in subsequent updates.

- Only userspace SVA is supported. Both kernel-mode SVA as used by Intel
  DSA and gIOVA with Pasid is not currently supported. Work on this is
  in progress.

---
Easwar Hariharan (3):
      hyperv: Add Pasid hypercall definitions
      x86/hyperv: Make fill_gva_list() available outside of mmu
      iommu/hyperv: Implement SVA support for Hyper-V guests

 arch/x86/hyperv/mmu.c                 |  39 +--
 arch/x86/include/asm/mshyperv.h       |  40 +++
 drivers/iommu/hyperv/Kconfig          |   4 +
 drivers/iommu/hyperv/Makefile         |   2 +-
 drivers/iommu/hyperv/hv-iommu-gsva.c  | 455 ++++++++++++++++++++++++++++++++++
 drivers/iommu/hyperv/hv-iommu-guest.c |  56 +++--
 drivers/iommu/hyperv/iommu.h          |  33 +++
 drivers/iommu/hyperv/sva.h            |  29 +++
 include/hyperv/hvgdk_mini.h           |  10 +
 include/hyperv/hvhdk_mini.h           |  89 +++++++
 10 files changed, 695 insertions(+), 62 deletions(-)
---
base-commit: bc71431221f5ba8bb33918399552636e059c2c45
change-id: 20261218-hyperv-pviommu-gsva-f19e6bfe5aae

Best regards,
--  
Easwar Hariharan <easwar.hariharan@linux.microsoft.com>

