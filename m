Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048801;
	b=SgPwuvZgzzvguhJJ2Y81XKYfHBjo5vKL6mVoPVQNSvPI03rdbcdTQrQP1b27nnwQ4RYa
	 W+ZXMDlTyKZhnsao6srlaD8W9eB76+t0ML+8ig3yi4kTO7c4OSEPuVfmyh41oRLdd5KwS
	 co7fbpCcHfh3RAkG52ZtGGuW9qr3EIKB1MFN2guy/CVuPEmm3a34cqULnVggulOX8yy/Q
	 sXXPzF7MkUNgcCksIG6D6ylXLYmvAxN6Ouzd1Uqe43u/d+JkFtLIRIc/sYTMHc/Ouq87I
	 bVx4y5IhItMDGgxEhxFAjMOBAV/boZ70tbfWYRW6beaSZz8S7g2h3GCGr51s9F46b/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048801;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hgrNTOxp9xw9QZpM3VLINSFN/VXvcldtJMv7bmeYbjU=;
	b=UlnHEG8ArF1E+fOl5+fjmacM0592q7MAwsfIsxAEOVs752bUOXQkCB7YBgzWl+SnRzrD
	 nzkLnfRjFgWeQE1/4vXg+eDvXbvXqpI1TR4bWVsezHg0XYGPDrrDmyJty3Wo1r0Rb5/FI
	 wG5dbxNjnmgkN84K3yhve4n7O1AYUAwGWgR/OT1VgX72B/kAEkXvF4rS2ka5Vd2bu73Ja
	 VGNpztylbDSq3ETlNdwnof9JQWIw/kxopqxwLwTl6kOry5J3PSMubXA2OqOSlSzBaRoF7
	 t8dM5GkYk0MneVBurwv/o6oFP1V8toq2kJdKPqyN+CASTFB+UpcppTnKeFdQ3KGt9Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CV6VOgSe;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16668606A339;
	Sat, 12 Dec 2026 04:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16668606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CV6VOgSe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797048801; x=1828584801;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=hgrNTOxp9xw9QZpM3VLINSFN/VXvcldtJMv7bmeYbjU=;
  b=CV6VOgSeBZurhLRZJuCNhAx+woB1YE1xCLxivyxIf6UGucljpUWMmajs
   GiPVQ13QkZsT4zXjEVVmtALQfmn4p542eAH+1UCQ4u7yNgG8cQi9Qw1TR
   8sk0wdDF2JsnEWMJ8ECBf0GXUZCsBxd1sJ+MzAuSGaxPMxaUGjDVB8xqe
   +OWuN4d7vyobgFc2Trwiog2O4SyIlgglV2qEI6HNxbXFy0wzjRvusPiP5
   1a7OrwtApQX/4Xnf2l+OpLRz1VtUGWWVcqcoElsaeUHPxmAcQgdHstRx0
   cRYCRUrY+lI58eI9uOBUqVD15I2xOdLq/jof3+sXp4h4399Ohdu0i+tbT
   g==;
X-CSE-ConnectionGUID: L4CqoIwAQ2CZn7x99RN07w==
X-CSE-MsgGUID: tqAr0k8GRXaQRuNSrg8Nkg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6053167"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="6053167"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 20:13:21 -0800
X-CSE-ConnectionGUID: orejtdYiTQKk3MvS5So8zg==
X-CSE-MsgGUID: OwEOY2SVT3SP9Ua2K4ATQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16164265"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by fmviesa007.fm.intel.com with ESMTP; 11 Dec 2026 20:13:16 -0800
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
Subject: [PATCH v4 3/6] x86/virt/tdx: Add SEAMCALL wrappers for TDX I/O stack setup
Date: Sat, 12 Dec 2026 11:59:37 +0800
Message-ID: <20261212035940.504658-4-baolu.lu@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212035940.504658-1-baolu.lu@linux.intel.com>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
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

TDX PCIe link encryption involves an I/O stack containing an IOMMU,
associated root ports, and IDE key configuration resources. The host
normally controls these components, but TDX cannot rely on the host
to protect the configuration used for trusted I/O.

Before TDX-managed link encryption can be established, the I/O stack
must enter a state where the TDX module controls its protected
configuration and the host can no longer modify that configuration
directly. The architecture calls this state TDX mode. The host retains
control of the existing untrusted DMA path.

TDH.IOMMU.SETUP prepares the I/O stack for both link encryption and
trusted DMA. As part of this, it initializes the IOMMU's trusted DMA
resources, including a trusted invalidation queue.
The host supplies the queue buffers and per-IOMMU metadata pages through
an IOMMU_MT parameter page.

TDH.IOMMU.CLEAR tears down the TDX-mode state. After it succeeds, the
host can reclaim the memory supplied for the IOMMU.

Add wrappers for both SEAMCALLs and export them to tdx-host, which
allocates the memory and issues the calls.

No cache flush is needed before handing the memory to the TDX module,
as the hardware keeps caches coherent across KeyIDs.

TDH.IOMMU.SETUP and TDH.IOMMU.CLEAR are defined in the Intel TDX
Connect ABI Specification [1].

[1] https://cdrdv2.intel.com/v1/dl/getContent/858625

Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 arch/x86/include/asm/tdx.h  | 14 ++++++++++++
 arch/x86/virt/vmx/tdx/tdx.h |  2 ++
 arch/x86/virt/vmx/tdx/tdx.c | 43 +++++++++++++++++++++++++++++++++++++
 3 files changed, 59 insertions(+)

diff --git a/arch/x86/include/asm/tdx.h b/arch/x86/include/asm/tdx.h
index 89e7628796b0..5667c5c98c1d 100644
--- a/arch/x86/include/asm/tdx.h
+++ b/arch/x86/include/asm/tdx.h
@@ -162,6 +162,17 @@ struct tdx_td {
 	int tdcx_nr_pages;
 };
 
+#define TDX_IOMMU_MT_IQ_NR	2
+#define TDX_IOMMU_MT_MAX_PAGES	(PAGE_SIZE / sizeof(u64) - TDX_IOMMU_MT_IQ_NR)
+
+/* IOMMU_MT parameter page for TDH.IOMMU.SETUP (ABI spec Table 3.35). */
+struct tdx_iommu_mt_param {
+	u64 iq[TDX_IOMMU_MT_IQ_NR];	/* HPA | number of 4K pages */
+	u64 mt[TDX_IOMMU_MT_MAX_PAGES];	/* HPA of each metadata page */
+};
+
+static_assert(sizeof(struct tdx_iommu_mt_param) == PAGE_SIZE);
+
 struct tdx_vp {
 	/* TDVP root page */
 	struct page *tdvpr_page;
@@ -202,6 +213,9 @@ u64 tdh_mem_page_remove(struct tdx_td *td, u64 gpa, enum pg_level level, u64 *ex
 u64 tdh_phymem_cache_wb(bool resume);
 u64 tdh_phymem_page_wbinvd_tdr(struct tdx_td *td);
 u64 tdh_phymem_page_wbinvd_hkid(u64 hkid, kvm_pfn_t pfn);
+u64 tdh_iommu_setup(u64 reg_base, struct tdx_iommu_mt_param *iommu_mt,
+		    u64 *tdx_iommu_id);
+u64 tdh_iommu_clear(u64 tdx_iommu_id);
 #else
 static inline void tdx_init(void) { }
 static inline u32 tdx_get_nr_guest_keyids(void) { return 0; }
diff --git a/arch/x86/virt/vmx/tdx/tdx.h b/arch/x86/virt/vmx/tdx/tdx.h
index cac0a5abbff1..693adda89311 100644
--- a/arch/x86/virt/vmx/tdx/tdx.h
+++ b/arch/x86/virt/vmx/tdx/tdx.h
@@ -53,6 +53,8 @@
 #define TDH_EXT_INIT			60
 #define TDH_EXT_MEM_ADD			61
 #define TDH_SYS_DISABLE			69
+#define TDH_IOMMU_SETUP			128
+#define TDH_IOMMU_CLEAR			129
 
 /* TDX page types */
 #define	PT_NDA		0x0
diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index dbe17a136dce..f88f92e0d627 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -2558,3 +2558,46 @@ void tdx_sys_disable(void)
 	if (ret && (ret & TDX_SW_ERROR) != TDX_SW_ERROR)
 		pr_err("TDH.SYS.DISABLE failed: 0x%016llx\n", ret);
 }
+
+u64 tdh_iommu_setup(u64 reg_base, struct tdx_iommu_mt_param *iommu_mt,
+		    u64 *tdx_iommu_id)
+{
+	struct tdx_module_args args = {
+		.rcx = reg_base,
+		.rdx = __pa(iommu_mt),
+	};
+	u64 ret;
+
+	/*
+	 * Retry only on TDX_INTERRUPTED_RESUMABLE, which guarantees forward
+	 * progress and leaves all registers but RAX unchanged. Other errors,
+	 * including TDX_OPERAND_BUSY, are returned to the caller.
+	 */
+	do {
+		ret = seamcall_ret(TDH_IOMMU_SETUP, &args);
+	} while (ret == TDX_INTERRUPTED_RESUMABLE);
+
+	if (ret)
+		return ret;
+
+	*tdx_iommu_id = args.rcx;
+
+	return 0;
+}
+EXPORT_SYMBOL_FOR_MODULES(tdh_iommu_setup, "tdx-host");
+
+u64 tdh_iommu_clear(u64 tdx_iommu_id)
+{
+	struct tdx_module_args args = {
+		.rcx = tdx_iommu_id,
+	};
+	u64 ret;
+
+	/* Same retry policy as tdh_iommu_setup(). */
+	do {
+		ret = seamcall(TDH_IOMMU_CLEAR, &args);
+	} while (ret == TDX_INTERRUPTED_RESUMABLE);
+
+	return ret;
+}
+EXPORT_SYMBOL_FOR_MODULES(tdh_iommu_clear, "tdx-host");
-- 
2.53.0

