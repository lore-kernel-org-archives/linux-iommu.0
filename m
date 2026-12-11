Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989923;
	b=x/7USX7Ib762hcEHrBJxge2MR5C1UuOOMXByD8ARSS3tswcyLerxSuBMFfXVYerF7BNS
	 DOyC/jJ2sLADFhlsS3y05wXJV4K/WmstQon8jaFBX7uxUONWEa5MwjX3Mr8XdumuWBCuW
	 WMaGkNIx2RNIyTEAXfDvQVhIOaZKHi4VxwWNM0MBJwf9a7dDOh5fT1pHY8Io56mmCCQYB
	 UmtqW3GfU59bGXX7RfpzwaiyanTfHsMCycwir04YpeZ7Nj4ldRqp82TnvVUXYYk499jJk
	 uRlz9eIg3d4oQbSzTSsLOimvzGBSdwJUpi4vWY7ywZdfUKmy1AsJK6XQMOrJ9rpLDTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989923;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vV76AJbNWTvoAZszYhdcewiEK9M/AMofd+Y3/HAsmew=;
	b=JtM99N9vQG/lWXxczSFsiU/EwzTNkeW4+OevlWHaueEQ+eUGEjZP9T2BZdtQ9Y3E3a32
	 3Ymnv3LcDiaPGxW3Pis6UzVgNd66B3ctgdUtOfNTF0bRNJwO961oE0M1O2AeJRqO180FG
	 arUPPyaAN85GxIGF73FMquwu+M/7MGF2PaXAjAQUqEZUbmNA68Xd9M/6i6vqXgwaB6OmZ
	 +taVXy2hZ3ereMHgHNcViNq8FMjIBj7Z55CwfpWK1RVlCWWtQjATlgEIpJWxou86hLxQb
	 4a2Krdhu7aBfZqDOR7M1pVXbcYkqsF23w7USRsL9txO/2icy6/zhHLjQulJV6is8uFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fKk2yHAw;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EABAC606A32E
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 11:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EABAC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fKk2yHAw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796989923; x=1828525923;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=vV76AJbNWTvoAZszYhdcewiEK9M/AMofd+Y3/HAsmew=;
  b=fKk2yHAwo5/gwPQgZXNZSfmTVj2KM9lwAxL6UsCNSKoFMHVDN2G1Efjq
   1MpzuuV04kpfX+nCou64wcrXjkHMb+Wew4nmHHFKTwgwp30S0ZmiLf0yv
   KogklaMmsN2Br95YiRynzcYgMWa+8mF7a7YPo+SapMM7ZkLP3lKgUGyaY
   6Im/W0BPr57N5OH9zukOhPZgqQEzzyJVJ+u6MtMFhhUA4NcvzlBqybn9C
   RXLTx0gx5XALOfLxL42yVyswwVbiZ4pU1vNFMVNekxo70mopaRe/Wb4J4
   L+O6o5Ql8/jrM5cnTPn5Rn19VYoTNE7HCYcI0XJaCLuTK63Hb0/fnPd/Z
   Q==;
X-CSE-ConnectionGUID: E1/6OKb0SaGPFI9W6oafMg==
X-CSE-MsgGUID: hT6937fkQKWWSGNXzXogjA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6034816"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6034816"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:52:02 -0800
X-CSE-ConnectionGUID: 6fsCe2a7Sv+cxI/2WGkeXw==
X-CSE-MsgGUID: BKIMfvVDRQ6VwDqAbNpLQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15854081"
Received: from gklab-096-123.igk.intel.com ([10.91.96.123])
  by orviesa002.jf.intel.com with ESMTP; 11 Dec 2026 03:51:59 -0800
From: Michal Camacho Romero <michal.camacho.romero@linux.intel.com>
To: Baolu Lu <baolu.lu@linux.intel.com>,
	Ning Sun <ning.sun@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>
Cc: Michal Camacho Romero <michal.camacho.romero@intel.com>,
	x86@kernel.org,
	iommu@lists.linux.dev,
	tboot-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Mateusz Mowka <mateusz.mowka@intel.com>,
	Adam Pawlicki <adamx.pawlicki@intel.com>,
	Pawel Randzio <pawel.randzio@intel.com>,
	Michal Camacho Romero <michal.camacho.romero@linux.intel.com>
Subject: [PATCH v10 1/2] x86/tboot: Add support for parsing DTPR table and disabling TPRs
Date: Fri, 11 Dec 2026 12:48:26 +0100
Message-ID: <f7b7d50f7e1603178f77f8f00ed98c7a5f1ee2dc.1796385173.git.michal.camacho.romero@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <PH8PR11MB687830DCDAD96872D1F9111A874C2@PH8PR11MB6878.namprd11.prod.outlook.com>
References: <PH8PR11MB687830DCDAD96872D1F9111A874C2@PH8PR11MB6878.namprd11.prod.outlook.com>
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

Add functions to locate and parse the DMA TXT Protection Ranges (DTPR)
table from the TXT heap's SinitMleData extended data elements (requires
SINIT MLE version >= 9).

* tboot_get_dtpr_table()                - function walks through the
                                          TXT heap to find the DTPR
                                          extended data element (type
                                          HEAP_EXTDATA_TYPE_DTPR) and
                                          returns pointer to the DTPR
                                          table.

* tboot_check_txt_heap_section_bounds() - function checks if a given
                                          TXT heap section is within
                                          the bounds of the heap.

* tboot_check_tprs()                    - function locates and caches
                                          the DTPR table and counts the
                                          number of the enabled TPRs.

* tboot_clear_tprs()                    - function iterates over TPR
                                          instances and disables each
                                          active TPR region by setting
                                          TPR_BASE_DISABLE_BIT (bit 4) in
                                          the TPRn_BASE register via MMIO.

* tboot_is_tpr_protection_enabled()     - function reports whether any
                                          TPR region is currently
                                          enabled.

* tboot_tpr_active()                    - function reports whether any
                                          TPR left enabled by SINIT is
                                          still active. The DTPR table
                                          is located on the first call.

* tboot_disable_tprs()                  - locates the DTPR
                                          table and disables any TPRs
                                          left enabled by SINIT.

Using these functions will allow the kernel to deactivate SINIT
ACM-established TPRs prior to the Linux OS launch.

The TPRn_BASE/TPRn_LIMIT registers are 64-bit wide and are accessed via
readq()/writeq(). Those accessors are not provided by the 32-bit x86
asm/io.h, so build this code with <linux/io-64-nonatomic-lo-hi.h>, which
resolves readq()/writeq() to the native 64-bit MMIO accessors on 64-bit
builds and to a low/high pair of 32-bit accesses on 32-bit builds. The
TPR registers are programmed by the SINIT ACM and are static at the time
they are read/modified here, so the non-atomic low/high access is safe.

Link: https://uefi.org/sites/default/files/resources/633933_Intel_TXT_DMA_Protection_Ranges_rev_0p73.pdf
Link: https://cdrdv2-public.intel.com/315168/315168_TXT_MLE_DG_rev_017_7.pdf

Signed-off-by: Michal Camacho Romero <michal.camacho.romero@linux.intel.com>
---
Changes since v9:
- Validate the TXT heap size read from TXTCR_HEAP_SIZE before passing it
  to ioremap(): reject zero and values that are not representable as
  unsigned long (i386). Check that the mapped virtual range does not
  wrap the address space using a subtraction-based comparison.
- The SinitMleData size includes the leading 8-byte size field, so
  the end of the section is computed from the section start and
  SinitMleData header is checked against the payload size, excluding the
  SinitMleDataSize field before reading it.
- Check each extended data element size against the remaining
  SinitMleData length before advancing, so the pointer addition can no
  longer wrap on i386. Use the same subtraction-based check for the
  element header and the DTPR element and end the walk when the
  element pointer reaches the end of the section.
- Return a negative errno, instead of 0 when TPR disabling fails.
- Fix checkpatch --strict issues: wrap lines over 100 columns, align
  the ioremap() continuation line and drop "extern" from the new
  prototypes in tboot.h.
- Fix sparse warnings: use __force casts where the mapped TXT heap
  is accessed as regular memory, declare the config mappings in
  tboot_get_dmar_table() and tboot_get_dtpr_table() as
  void __iomem * and declare ext_data_elts[] as a u8 array to avoid
  an array of flexible structures.
- Fix the i386 allyesconfig build: include
  <linux/io-64-nonatomic-lo-hi.h> for readq()/writeq().
- Keep the TXT internals out of the IOMMU driver: reduce the
  exported interface to tboot_tpr_active() and tboot_disable_tprs() functions.
  The tboot_tpr_active() reports, whether any TPR is still enabled, so the
  IOMMU driver can take over the DMA protection, before the TPRs are disabled.
  The tboot_disable_tprs() locates the DTPR table and disables any active
  TPRs internally, returning a negative errno on failure. The DTPR table is
  located and the TPRs are counted only once.
- Read back TPRn_BASE, after setting the disable bit and count a TPR
  as disabled only if the bit is set, as a locked TPR may ignore the
  write. Treat a TPR whose registers cannot be mapped as enabled.
- Make tboot_check_tprs() and tboot_is_tpr_protection_enabled() static
  and rename the v9 tboot_disable_tprs(), which disabled the TPRs via
  MMIO, to the static tboot_clear_tprs(). The tboot_disable_tprs() name
  is reused for the exported wrapper, which replaces
  tboot_teardown_tprs(). Drop the tboot_is_tpr_protection_enabled()
  prototype and its !CONFIG_INTEL_TXT stub from tboot.h.
- Drop tboot_teardown_tprs() and tboot_unmap_txt_heap() along with their
  !CONFIG_INTEL_TXT stubs. The TXT heap mapping is no longer released:
  the DMAR table returned by tboot_get_dmar_table() lives in the TXT
  heap and remains referenced by the IOMMU driver (e.g. RMRR headers)
  after the TPRs are disabled, so unmapping it would leave dangling
  pointers.

 arch/x86/kernel/tboot.c | 501 +++++++++++++++++++++++++++++++++++++++-
 include/linux/tboot.h   |  22 +-
 2 files changed, 516 insertions(+), 7 deletions(-)

diff --git a/arch/x86/kernel/tboot.c b/arch/x86/kernel/tboot.c
index 46b8f1f16676e..049578e72a681 100644
--- a/arch/x86/kernel/tboot.c
+++ b/arch/x86/kernel/tboot.c
@@ -18,6 +18,8 @@
 #include <linux/mm.h>
 #include <linux/tboot.h>
 #include <linux/debugfs.h>
+#include <linux/io-64-nonatomic-lo-hi.h>
+#include <acpi/actbl1.h>
 
 #include <asm/realmode.h>
 #include <asm/processor.h>
@@ -42,6 +44,15 @@ static struct tboot *tboot __read_mostly;
 
 static u8 tboot_uuid[16] __initdata = TBOOT_UUID;
 
+/* Global pointer to TXT HEAP base */
+static void __iomem *txt_heap;
+
+/* Global pointer to the DTPR table */
+static struct acpi_table_dtpr *dtpr;
+
+/* Number of active TPRs */
+static s64 num_of_enabled_tprs;
+
 bool tboot_enabled(void)
 {
 	return tboot != NULL;
@@ -223,6 +234,140 @@ static int tboot_setup_sleep(void)
 
 #endif
 
+static bool tboot_check_txt_heap_section_bounds(const u64 heap_end,
+						void *heap_section,
+						u64 *heap_section_size,
+						const char *section_name)
+{
+	if (!heap_section) {
+		pr_err("%s section is NULL\n", section_name);
+		return false;
+	}
+
+	if (!heap_section_size) {
+		pr_err("%s section size pointer is NULL\n", section_name);
+		return false;
+	}
+
+	*heap_section_size = 0;
+
+	if ((unsigned long)heap_section > heap_end || heap_end - (unsigned long)heap_section < 8) {
+		pr_err("%s size field exceeds heap boundary\n", section_name);
+		return false;
+	}
+
+	/* Read the size of the current TXT Heap section */
+	*heap_section_size = *(u64 __force *)heap_section;
+
+	if (*heap_section_size < 8) {
+		pr_err("%s size is too small\n", section_name);
+		return false;
+	}
+
+	if (*heap_section_size > heap_end - (unsigned long)heap_section) {
+		pr_err("%s exceeds heap boundary\n", section_name);
+		return false;
+	}
+
+	return true;
+}
+
+static bool tboot_check_dtpr_size(const struct heap_ext_data_elt *elt)
+{
+	struct acpi_tpr_aux_sr *tpr_aux_srl = NULL;
+	struct acpi_tpr_instance *tpr_inst = NULL;
+	struct acpi_table_dtpr *tmp_dtpr = NULL;
+	u64 dtpr_payload_size, dtpr_offset;
+	u32 i, ref_tpr_cnt;
+
+	if (!elt) {
+		pr_err("DTPR element heap extension data is NULL\n");
+		return false;
+	}
+
+	tmp_dtpr          = (struct acpi_table_dtpr *)elt->data;
+	dtpr_payload_size = elt->size - sizeof(*elt);
+
+	if (dtpr_payload_size < sizeof(struct acpi_table_dtpr)) {
+		pr_err("DTPR element payload too small for a DTPR header\n");
+		return false;
+	}
+
+	if (tmp_dtpr->header.length != dtpr_payload_size) {
+		pr_err("Mismatch between DTPR table length and payload size\n");
+		return false;
+	}
+
+	dtpr_offset = sizeof(struct acpi_table_dtpr);
+
+	if (dtpr_offset > dtpr_payload_size) {
+		pr_err("TPR header exceeds table's declared size\n");
+		return false;
+	}
+
+	if (tmp_dtpr->ins_cnt < 1) {
+		pr_err("DTPR table declares no TPR instances\n");
+		return false;
+	}
+
+	for (i = 0; i < tmp_dtpr->ins_cnt; i++) {
+		/* prove this instance's header is in bounds before reading it */
+		if (dtpr_offset + sizeof(struct acpi_tpr_instance) > dtpr_payload_size) {
+			pr_err("TPR instance No.%u header exceeds DTPR table size\n", i);
+			return false;
+		}
+
+		/* point at the current TPR instance */
+		tpr_inst = (struct acpi_tpr_instance *)((u8 *)tmp_dtpr + dtpr_offset);
+
+		if (tpr_inst->tpr_cnt < 2) {
+			pr_err("TPR instance %u has fewer than 2 TPRs\n", i);
+			return false;
+		}
+
+		/* all instances must carry the same TPR count as the first */
+		if (!i) {
+			ref_tpr_cnt = tpr_inst->tpr_cnt;
+		} else if (tpr_inst->tpr_cnt != ref_tpr_cnt) {
+			pr_err("TPR instance %u count mismatch: expected %u, found %u\n",
+			       i, ref_tpr_cnt, tpr_inst->tpr_cnt);
+			return false;
+		}
+
+		/* advance past this instance's TPR array */
+		dtpr_offset += sizeof(struct acpi_tpr_instance) +
+			       (u64)tpr_inst->tpr_cnt * sizeof(struct acpi_tpr_array);
+
+		/* verify TPR array size for this instance */
+		if (dtpr_offset > dtpr_payload_size) {
+			pr_err("TPR instance No.%u TPR entries exceed DTPR table size\n", i);
+			return false;
+		}
+	}
+
+	tpr_aux_srl = (struct acpi_tpr_aux_sr *)((u8 *)tmp_dtpr + dtpr_offset);
+	dtpr_offset += sizeof(u32);
+
+	if (dtpr_offset > dtpr_payload_size) {
+		pr_err("TPR SRL count field exceeds DTPR table size\n");
+		return false;
+	}
+
+	dtpr_offset += (u64)tpr_aux_srl->srl_cnt *
+		       sizeof(struct acpi_tpr_serialize_request);
+	if (dtpr_offset > dtpr_payload_size) {
+		pr_err("TPR SRL entries exceed DTPR table size\n");
+		return false;
+	}
+
+	if (dtpr_offset < dtpr_payload_size) {
+		pr_err("DTPR table is smaller than expected\n");
+		return false;
+	}
+
+	return true;
+}
+
 void tboot_shutdown(u32 shutdown_type)
 {
 	void (*shutdown)(void);
@@ -454,7 +599,7 @@ struct sha1_hash {
 };
 
 struct sinit_mle_data {
-	u32               version;             /* currently 6 */
+	u32               version;             /* currently 9 */
 	struct sha1_hash  bios_acm_id;
 	u32               edx_senter_flags;
 	u64               mseg_valid;
@@ -469,11 +614,14 @@ struct sinit_mle_data {
 	u32               mdrs_off;
 	u32               num_vtd_dmars;
 	u32               vtd_dmars_off;
+	u32               proc_scrtm_status;   /* version 8 or later only */
+	u8                ext_data_elts[];
 } __packed;
 
 struct acpi_table_header *tboot_get_dmar_table(struct acpi_table_header *dmar_tbl)
 {
-	void *heap_base, *heap_ptr, *config;
+	void __iomem *config;
+	void *heap_ptr;
 
 	if (!tboot_enabled())
 		return dmar_tbl;
@@ -490,15 +638,15 @@ struct acpi_table_header *tboot_get_dmar_table(struct acpi_table_header *dmar_tb
 		return NULL;
 
 	/* now map TXT heap */
-	heap_base = ioremap(*(u64 *)(config + TXTCR_HEAP_BASE),
-			    *(u64 *)(config + TXTCR_HEAP_SIZE));
+	txt_heap = ioremap(*(u64 __force *)(config + TXTCR_HEAP_BASE),
+			   *(u64 __force *)(config + TXTCR_HEAP_SIZE));
 	iounmap(config);
-	if (!heap_base)
+	if (!txt_heap)
 		return NULL;
 
 	/* walk heap to SinitMleData */
 	/* skip BiosData */
-	heap_ptr = heap_base + *(u64 *)heap_base;
+	heap_ptr = (void __force *)txt_heap + *(u64 __force *)txt_heap;
 	/* skip OsMleData */
 	heap_ptr += *(u64 *)heap_ptr;
 	/* skip OsSinitData */
@@ -514,3 +662,344 @@ struct acpi_table_header *tboot_get_dmar_table(struct acpi_table_header *dmar_tb
 
 	return dmar_tbl;
 }
+
+static struct acpi_table_dtpr *tboot_get_dtpr_table(void)
+{
+	u64 heap_end, heap_size, sinit_mle_size, heap_section_size;
+	void *heap_ptr, *sinit_mle_end;
+	void __iomem *config;
+	struct sinit_mle_data *sinit_mle;
+	struct heap_ext_data_elt *elt;
+
+	if (!tboot_enabled())
+		return NULL;
+	/*
+	 * ACPI tables may not be DMA protected by tboot, so use DMAR copy
+	 * SINIT saved in SinitMleData in TXT heap (which is DMA protected)
+	 */
+
+	/* map config space in order to get heap addr */
+	config = ioremap(TXT_PUB_CONFIG_REGS_BASE, NR_TXT_CONFIG_PAGES *
+			 PAGE_SIZE);
+	if (!config)
+		return NULL;
+
+	/* now map TXT heap */
+	heap_size  = *(u64 __force *)(config + TXTCR_HEAP_SIZE);
+
+	/* heap size must be representable as unsigned long (i386) */
+	if (!heap_size || heap_size > ULONG_MAX) {
+		pr_err("TXT heap size invalid: 0x%llx\n", heap_size);
+		iounmap(config);
+		return NULL;
+	}
+
+	if (!txt_heap)
+		txt_heap = ioremap(*(u64 __force *)(config + TXTCR_HEAP_BASE), heap_size);
+
+	iounmap(config);
+
+	if (!txt_heap) {
+		pr_err("Failed to map TXT heap\n");
+		return NULL;
+	}
+
+	/* the mapped virtual range must fit in the address space */
+	if ((unsigned long)txt_heap > ULONG_MAX - (unsigned long)heap_size) {
+		pr_err("TXT heap mapping overflows address space\n");
+		return NULL;
+	}
+
+	heap_end   = (unsigned long)txt_heap + (unsigned long)heap_size;
+
+	/* walk heap to SinitMleData */
+	/* skip BiosData */
+	/* get BiosData section size */
+	if (!tboot_check_txt_heap_section_bounds(heap_end, (void __force *)txt_heap,
+						 &heap_section_size, "BiosData"))
+		return NULL;
+
+	/* skip OsMleData */
+	heap_ptr = (void __force *)txt_heap + heap_section_size;
+	/* get OsMleData section size */
+	if (!tboot_check_txt_heap_section_bounds(heap_end, heap_ptr,
+						 &heap_section_size, "OsMleData"))
+		return NULL;
+
+	/* skip OsSinitData */
+	heap_ptr += heap_section_size;
+	/* get OsSinitData section size */
+	if (!tboot_check_txt_heap_section_bounds(heap_end, heap_ptr,
+						 &heap_section_size, "OsSinitData"))
+		return NULL;
+
+	/* jump to the SinitMleData */
+	heap_ptr += heap_section_size;
+	sinit_mle_size = 0;
+	/* now points to SinitMleDataSize; set to SinitMleData */
+	if (!tboot_check_txt_heap_section_bounds(heap_end, heap_ptr,
+						 &sinit_mle_size, "SinitMleData"))
+		return NULL;
+
+	if (sinit_mle_size - sizeof(u64) < sizeof(struct sinit_mle_data)) {
+		pr_err("SinitMleData size is smaller than expected.\n");
+		return NULL;
+	}
+
+	sinit_mle_end = heap_ptr + sinit_mle_size;
+
+	/* jump to the SinitMleData header */
+	heap_ptr += sizeof(u64);
+	sinit_mle = (struct sinit_mle_data *)heap_ptr;
+
+	if (sinit_mle->version < 9) {
+		pr_err("Unsupported SinitMleData version: %u\n", sinit_mle->version);
+		return NULL;
+	}
+
+	/*
+	 * The SinitMleData extended-data area is a self-describing list of
+	 * variable-length elements with no stored element count; it is
+	 * terminated only by a HEAP_EXTDATA_TYPE_END element. Traversal must
+	 * therefore be driven by each element's own size field. Forward
+	 * progress and termination are guaranteed on every iteration:
+	 *   - the 8-byte header is bounds-checked before type/size are read,
+	 *   - elt->size >= sizeof(*elt) enforces a strictly-positive advance
+	 */
+	elt = (struct heap_ext_data_elt *)sinit_mle->ext_data_elts;
+	do {
+		if (sizeof(*elt) > (u8 *)sinit_mle_end - (u8 *)elt) {
+			pr_err("SinitMleData element header out of SinitMleData bounds.\n");
+			return NULL;
+		}
+
+		if (elt->size < sizeof(*elt)) {
+			pr_err("Invalid SinitMleData element size: %u\n", elt->size);
+			return NULL;
+		}
+
+		if (elt->type == HEAP_EXTDATA_TYPE_END ||
+		    elt->type == HEAP_EXTDATA_TYPE_DTPR) {
+			break;
+		}
+
+		if (elt->size > (u8 *)sinit_mle_end - (u8 *)elt) {
+			pr_err("SinitMleData element out of SinitMleData bounds.\n");
+			return NULL;
+		}
+
+		elt = (void *)elt + elt->size;
+	} while ((void *)elt < sinit_mle_end);
+
+	if ((void *)elt >= sinit_mle_end) {
+		pr_err("Reached the end of SinitMleData without finding DTPR nor END element.\n");
+		return NULL;
+	}
+
+	if (elt->type == HEAP_EXTDATA_TYPE_END) {
+		pr_err("DTPR element not found in SinitMleData\n");
+		return NULL;
+	}
+
+	if (elt->size > (u8 *)sinit_mle_end - (u8 *)elt) {
+		pr_err("DTPR Table exceeds SinitMleData bounds.\n");
+		return NULL;
+	}
+
+	if (!tboot_check_dtpr_size(elt)) {
+		pr_err("Invalid DTPR Table size.\n");
+		return NULL;
+	}
+
+	return (struct acpi_table_dtpr *)elt->data;
+}
+
+static void tboot_check_tprs(void)
+{
+	struct acpi_tpr_instance *tpr_inst;
+	struct acpi_tpr_array    *tpr_arr;
+	u32 *instance_cnt;
+	void __iomem *base;
+	u32 i, j;
+	u64 tpr_base_val;
+
+	dtpr = tboot_get_dtpr_table();
+
+	if (!txt_heap) {
+		pr_warn("Heap base is NULL.\n");
+		return;
+	}
+
+	if (!dtpr) {
+		pr_warn("DTPR Table is NULL.\n");
+		return;
+	}
+
+	if (!tboot_enabled()) {
+		pr_warn("TBOOT is not enabled. TPRs weren't set by TBOOT nor SINIT ACM.\n");
+		return;
+	}
+
+	instance_cnt = (u32 *)(&dtpr->ins_cnt);
+	tpr_inst = (struct acpi_tpr_instance *)(instance_cnt + 1);
+
+	for (i = 0; i < *instance_cnt; ++i) {
+		for (j = 0; j < tpr_inst->tpr_cnt; ++j) {
+			tpr_arr =  (struct acpi_tpr_array *)((u8 *)tpr_inst +
+				    sizeof(struct acpi_tpr_instance) +
+				    j * sizeof(struct acpi_tpr_array));
+
+			/*
+			 * Each TPR base address has already been verified by the SINIT ACM,
+			 * so it can be treated as trustworthy and used safely for I/O
+			 * mapping.
+			 */
+			base = ioremap(tpr_arr->base, 16);
+			if (!base) {
+				pr_warn("TPR Instance %u, TPR No.%u verification failure.\n",
+					i, j);
+				/* Its state is unknown, so treat it as enabled. */
+				num_of_enabled_tprs++;
+				continue;
+			}
+
+			tpr_base_val = readq(base);
+			pr_info("TPR instance %u, TPR %u:base 0x%llx, limit 0x%llx\n", i, j,
+				tpr_base_val, readq((u8 __iomem *)base + 8));
+
+			/* Verify if the TPR base is enabled */
+			if ((tpr_base_val & (u64)TPR_BASE_DISABLE_BIT) == 0)
+				num_of_enabled_tprs++;
+
+			iounmap(base);
+		}
+
+		tpr_inst = (struct acpi_tpr_instance *)((u8 *)tpr_inst +
+			    sizeof(*tpr_inst) + j * sizeof(struct acpi_tpr_array));
+	}
+
+	pr_info("Number of enabled TPRs: %lld\n", num_of_enabled_tprs);
+	if (num_of_enabled_tprs > 0)
+		pr_info("TPR protection is active. PMR will be disabled\n");
+}
+
+static s64 tboot_clear_tprs(void)
+{
+	struct acpi_tpr_instance *tpr_inst;
+	struct acpi_tpr_array    *tpr_arr;
+	u32 *instance_cnt;
+	void __iomem *base;
+	u32 i, j;
+	u64 tpr_base_val;
+	s64 ret = 0;
+
+	if (!txt_heap) {
+		pr_warn("TXT Heap base is NULL.\n");
+		return -ENODEV;
+	}
+
+	if (!dtpr) {
+		pr_warn("DTPR Table is NULL.\n");
+		return -ENODEV;
+	}
+
+	if (!tboot_enabled()) {
+		pr_warn("TBOOT is not enabled. TPR weren't set by SINIT ACM and BIOS.\n");
+		return -ENODEV;
+	}
+
+	instance_cnt = (u32 *)(&dtpr->ins_cnt);
+	tpr_inst = (struct acpi_tpr_instance *)(instance_cnt + 1);
+
+	for (i = 0; i < *instance_cnt; ++i) {
+		for (j = 0; j < tpr_inst->tpr_cnt; ++j) {
+			tpr_arr = (struct acpi_tpr_array *)((u8 *)tpr_inst +
+				   sizeof(struct acpi_tpr_instance) +
+				   j * sizeof(struct acpi_tpr_array));
+
+			/*
+			 * Each TPR base address has already been verified by the SINIT ACM,
+			 * so it can be treated as trustworthy and used safely for I/O
+			 * mapping.
+			 */
+			base = ioremap(tpr_arr->base, 16);
+			if (!base) {
+				pr_warn("TPR Instance %u, TPR No.%u disabling failure.\n",
+					i, j);
+				continue;
+			}
+
+			tpr_base_val = readq(base);
+			pr_info("TPR instance %u, TPR %u:base 0x%llx, limit 0x%llx\n", i, j,
+				tpr_base_val, readq((u8 __iomem *)base + 8));
+
+			/* If the given TPR is active, disable it */
+			if ((tpr_base_val & (u64)TPR_BASE_DISABLE_BIT) == 0) {
+				writeq(tpr_base_val | TPR_BASE_DISABLE_BIT, base);
+				/* A locked TPR may ignore the write. */
+				if (readq(base) & (u64)TPR_BASE_DISABLE_BIT)
+					num_of_enabled_tprs--;
+			}
+			iounmap(base);
+		}
+
+		tpr_inst = (struct acpi_tpr_instance *)((u8 *)tpr_inst +
+			    sizeof(*tpr_inst) + j * sizeof(struct acpi_tpr_array));
+	}
+
+	if (num_of_enabled_tprs > 0) {
+		pr_err("TPR disabling failed for some instances.\n");
+		pr_err("Number of still enabled TPRs: %lld\n", num_of_enabled_tprs);
+		ret = -EIO;
+	} else if (num_of_enabled_tprs < 0) {
+		pr_err("Number of enabled TPRs is negative, which indicates an error.\n");
+		pr_err("TPR disabling resulted in a negative count: %lld\n",
+		       num_of_enabled_tprs);
+		ret = -EIO;
+	} else {
+		pr_info("All of TPRs have been successfully disabled.\n");
+		ret = 0;
+	}
+
+	return ret;
+}
+
+static bool tboot_is_tpr_protection_enabled(void)
+{
+	return num_of_enabled_tprs > 0;
+}
+
+/* Report whether any TPR set up by the SINIT ACM is still enabled. */
+bool tboot_tpr_active(void)
+{
+	static bool tprs_checked;
+
+	if (!tboot_enabled())
+		return false;
+
+	/* Later changes are tracked by tboot_clear_tprs(). */
+	if (!tprs_checked) {
+		tboot_check_tprs();
+		tprs_checked = true;
+	}
+
+	return tboot_is_tpr_protection_enabled();
+}
+
+/*
+ * Locate the DTPR table and disable any TPRs SINIT left enabled.
+ *
+ * The TXT heap mapping is intentionally kept: the DMAR table handed out by
+ * tboot_get_dmar_table() lives in it and the IOMMU driver keeps referencing
+ * it (e.g. RMRR headers), so it must not be unmapped here.
+ *
+ * Returns 0 if no TPRs are active or all were disabled, negative errno
+ * otherwise.
+ */
+s64 tboot_disable_tprs(void)
+{
+	if (!tboot_tpr_active())
+		return 0;
+
+	return tboot_clear_tprs();
+}
diff --git a/include/linux/tboot.h b/include/linux/tboot.h
index d2279160ef39d..cf68dd7084d23 100644
--- a/include/linux/tboot.h
+++ b/include/linux/tboot.h
@@ -24,10 +24,17 @@ enum {
 #include <linux/acpi.h>
 /* used to communicate between tboot and the launched kernel */
 
+/* TXT Extended Data Element Types */
+#define HEAP_EXTDATA_TYPE_END   0
+#define HEAP_EXTDATA_TYPE_DTPR 14
+
 #define TB_KEY_SIZE             64   /* 512 bits */
 
 #define MAX_TB_MAC_REGIONS      32
 
+/* TPR Base Disable BIT */
+#define TPR_BASE_DISABLE_BIT  BIT(4)
+
 struct tboot_mac_region {
 	u64  start;         /* must be 64 byte -aligned */
 	u32  size;          /* must be 64 byte -granular */
@@ -58,6 +65,15 @@ struct tboot_acpi_sleep_info {
 	u64 kernel_s3_resume_vector;
 } __packed;
 
+/*
+ * structure for tboot extended data elements
+ */
+struct heap_ext_data_elt {
+	u32 type;
+	u32 size;
+	u8  data[];
+} __packed;
+
 /*
  * shared memory page used for communication between tboot and kernel
  */
@@ -122,6 +138,8 @@ struct tboot {
 			 0xaa, 0x19, 0xea, 0x4d, 0x5, 0x7a, 0x8}
 
 bool tboot_enabled(void);
+bool tboot_tpr_active(void);
+s64 tboot_disable_tprs(void);
 extern void tboot_probe(void);
 extern void tboot_shutdown(u32 shutdown_type);
 extern struct acpi_table_header *tboot_get_dmar_table(
@@ -129,7 +147,9 @@ extern struct acpi_table_header *tboot_get_dmar_table(
 
 #else
 
-#define tboot_enabled()			0
+#define tboot_enabled()		0
+#define tboot_tpr_active()	false
+#define tboot_disable_tprs()	0
 #define tboot_probe()			do { } while (0)
 #define tboot_shutdown(shutdown_type)	do { } while (0)
 #define tboot_sleep(sleep_state, pm1a_control, pm1b_control)	\
-- 
2.43.0

