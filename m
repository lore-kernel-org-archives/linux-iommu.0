Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945043;
	b=ifyhIvccvkXhoxtmp4bGRS+OM9dkn/56HT90v/6/F6OMjOzB0cn9t+/TLFA4R+Uo7HWO
	 BrqtYwAFioj5GGNIfgsBHFWkpLrygwfsfvBC9fxi0me24g9ohDhH0lmchcF1nfqTEZ4vM
	 L/I4H/j4bCmDu2MqONqEecAuaSdr+8Vs6Lyy62hj6VMe7RvaJo4+PXrQAnAc0cw0L6Dbe
	 +piAdWHT7WmqbIoeDmSX5thkqIIzZ7WM9+c2TlDfQ+BFM4xpsJssY8XEiQ9fr+pUdw9BC
	 gwutgAbutljqIWcyNX88bABFHD3BgqownD7kJ74FayUHunw7Pil5rb6K5o9vlJFxIxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945043;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pRiiLkIwkJS9dZeZ0JnAWX3rbYame06Gei3mcksZTGs=;
	b=brxdk/B0MnVZxBEcBRt9KZ2s/0qarg653+BwXhb4n0PRtZQsHH6+XDnutkJEzXLHtz7H
	 zfvnWs0xpsYq7xh0sC/e+i+rGAvYS2jncRDz8L3mQe87nR6AxmHjbvcL4GQYO6vOwK85i
	 fS8646njCG4VedbO8RY4WnBXsOSGOcSc1S3TUSXgmC6BQoveaDA7qU9GWQa0+I7g8CHf0
	 vXe93tFWwSetwg9rjrTO3vPUbiKhboedlFLlYDsd09DFeRydy3ZDDf78oD0CJoRrgEzoO
	 by7uunYG55DWjoP6dDdVIaH2V8RDDC7YFewfCo3bdm9DtIs8mGOzHcxB4nf7ENxDT6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kdtgWQqz;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77967606A338
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 13:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77967606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kdtgWQqz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797945042; x=1829481042;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=KgViomw9RnDHyZnnPwZ/eFfOLaAyguv2ElpuS8WVLwY=;
  b=kdtgWQqzVtQccOD/j2PBMONL6dZz60nSrxlxMsmtCl42LDDE7vopoa6M
   mPW/BLBkQ/QE+rMDdBHKXtQgISnYQN5wpQ6JF+WRQNC6Q5CDbtPSrH7JZ
   r5TN4Z3AYFOVhV985k+Ie9XKz9KZ7AjbSFi960Djh3B5T7h8g99/EE6v7
   QejVy7iHS1NUFT0yrpM98fiaSTAMhID/i8emqnSHSwTIKD7uQSXW2CjmP
   /WZbkZNUfcruZL8vvLoFSAQkH/nnBWIewlMxiXyvJIv1k9P2tCNRRFKbf
   LsO/SxQ36RrHHOwM+qxcAsfJIvzHaQ5n3Efviy8FiOqXlQ5uzD2MUiwtu
   Q==;
X-CSE-ConnectionGUID: kj2M9rk5TR+Is1N6gEew4A==
X-CSE-MsgGUID: 1X0nzckrSf6/sQBX9gqUkw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="1806995"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="1806995"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 05:10:41 -0800
X-CSE-ConnectionGUID: VceDoVCtRLa0x7XE8KqyWQ==
X-CSE-MsgGUID: VobMhdYDR2CLC6ecMkuVwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="16179428"
Received: from gklab-096-123.igk.intel.com ([10.91.96.123])
  by fmviesa001.fm.intel.com with ESMTP; 22 Dec 2026 05:10:38 -0800
From: Michal Camacho Romero <michal.camacho.romero@linux.intel.com>
To: Ning Sun <ning.sun@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>
Cc: Baolu Lu <baolu.lu@linux.intel.com>,
	Michal Camacho Romero <michal.camacho.romero@intel.com>,
	x86@kernel.org,
	iommu@lists.linux.dev,
	tboot-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Mateusz Mowka <mateusz.mowka@intel.com>,
	Adam Pawlicki <adamx.pawlicki@intel.com>,
	Pawel Randzio <pawel.randzio@intel.com>,
	Stanislaw Remizowicz <stanislaw.remizowicz@intel.com>
Subject: [PATCH v11 1/2] x86/tboot: Add support for parsing DTPR table and disabling TPRs
Date: Tue, 22 Dec 2026 14:06:40 +0100
Message-ID: <20261222130640.1240334-1-michal.camacho.romero@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <PH8PR11MB68789AB7B3EE9FF31D5D2A52875E2@PH8PR11MB6878.namprd11.prod.outlook.com>
References: <PH8PR11MB68789AB7B3EE9FF31D5D2A52875E2@PH8PR11MB6878.namprd11.prod.outlook.com>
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
Changes since v10:
- Track the TPR state, using tpr_activity_state enum(TPR_STATE_NONE,
  TPR_STATE_UNKNOWN, TPR_STATE_ACTIVE, TPR_STATE_INACTIVE).
- Count TPRs whose registers cannot be mapped separately as unknown,
  instead of treating them as enabled.
- Set the state to unknown when the TXT heap or the DTPR table cannot be
  mapped or validated and to none when SinitMleData is older than
  version 9 or carries no DTPR element.
- Report an unknown state as possibly active in tboot_tpr_active(), so a
  failed DTPR discovery is no longer treated as no active TPRs.
- Pass tboot_noforce to tboot_disable_tprs(): TPRs of unknown status are
  reported with a warning under tboot_noforce and with an error
  otherwise.
- tboot_clear_tprs() returns the resulting TPR state and
  tboot_disable_tprs() converts it to 0 or a negative errno.

 arch/x86/kernel/tboot.c | 567 +++++++++++++++++++++++++++++++++++++++-
 include/linux/tboot.h   |  22 +-
 2 files changed, 582 insertions(+), 7 deletions(-)

diff --git a/arch/x86/kernel/tboot.c b/arch/x86/kernel/tboot.c
index 46b8f1f16676e..1198298da9d93 100644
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
@@ -42,6 +44,25 @@ static struct tboot *tboot __read_mostly;
 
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
+/* TPR states */
+enum {
+	TPR_STATE_NONE,
+	TPR_STATE_UNKNOWN,
+	TPR_STATE_ACTIVE,
+	TPR_STATE_INACTIVE,
+};
+
+static u32 tpr_activity_state = TPR_STATE_NONE;
+
 bool tboot_enabled(void)
 {
 	return tboot != NULL;
@@ -223,6 +244,140 @@ static int tboot_setup_sleep(void)
 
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
@@ -454,7 +609,7 @@ struct sha1_hash {
 };
 
 struct sinit_mle_data {
-	u32               version;             /* currently 6 */
+	u32               version;             /* currently 9 */
 	struct sha1_hash  bios_acm_id;
 	u32               edx_senter_flags;
 	u64               mseg_valid;
@@ -469,11 +624,14 @@ struct sinit_mle_data {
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
@@ -490,15 +648,15 @@ struct acpi_table_header *tboot_get_dmar_table(struct acpi_table_header *dmar_tb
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
@@ -514,3 +672,400 @@ struct acpi_table_header *tboot_get_dmar_table(struct acpi_table_header *dmar_tb
 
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
+	if (!tboot_enabled()) {
+		tpr_activity_state = TPR_STATE_NONE;
+		return NULL;
+	}
+
+	/*
+	 * ACPI tables may not be DMA protected by tboot, so use DMAR copy
+	 * SINIT saved in SinitMleData in TXT heap (which is DMA protected)
+	 */
+
+	/* map config space in order to get heap addr */
+	config = ioremap(TXT_PUB_CONFIG_REGS_BASE, NR_TXT_CONFIG_PAGES *
+			 PAGE_SIZE);
+	if (!config) {
+		tpr_activity_state = TPR_STATE_UNKNOWN;
+		return NULL;
+	}
+
+	/* now map TXT heap */
+	heap_size  = *(u64 __force *)(config + TXTCR_HEAP_SIZE);
+
+	/* heap size must be representable as unsigned long (i386) */
+	if (!heap_size || heap_size > ULONG_MAX) {
+		pr_err("TXT heap size invalid: 0x%llx\n", heap_size);
+		iounmap(config);
+		tpr_activity_state = TPR_STATE_UNKNOWN;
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
+		tpr_activity_state = TPR_STATE_UNKNOWN;
+		return NULL;
+	}
+
+	/* the mapped virtual range must fit in the address space */
+	if ((unsigned long)txt_heap > ULONG_MAX - (unsigned long)heap_size) {
+		pr_err("TXT heap mapping overflows address space\n");
+		tpr_activity_state = TPR_STATE_UNKNOWN;
+		return NULL;
+	}
+
+	heap_end   = (unsigned long)txt_heap + (unsigned long)heap_size;
+
+	/* walk heap to SinitMleData */
+	/* skip BiosData */
+	/* get BiosData section size */
+	if (!tboot_check_txt_heap_section_bounds(heap_end, (void __force *)txt_heap,
+						 &heap_section_size, "BiosData")) {
+		tpr_activity_state = TPR_STATE_UNKNOWN;
+		return NULL;
+	}
+
+	/* skip OsMleData */
+	heap_ptr = (void __force *)txt_heap + heap_section_size;
+	/* get OsMleData section size */
+	if (!tboot_check_txt_heap_section_bounds(heap_end, heap_ptr,
+						 &heap_section_size, "OsMleData")) {
+		tpr_activity_state = TPR_STATE_UNKNOWN;
+		return NULL;
+	}
+
+	/* skip OsSinitData */
+	heap_ptr += heap_section_size;
+	/* get OsSinitData section size */
+	if (!tboot_check_txt_heap_section_bounds(heap_end, heap_ptr,
+						 &heap_section_size, "OsSinitData")) {
+		tpr_activity_state = TPR_STATE_UNKNOWN;
+		return NULL;
+	}
+
+	/* jump to the SinitMleData */
+	heap_ptr += heap_section_size;
+	sinit_mle_size = 0;
+	/* now points to SinitMleDataSize; set to SinitMleData */
+	if (!tboot_check_txt_heap_section_bounds(heap_end, heap_ptr,
+						 &sinit_mle_size, "SinitMleData")) {
+		tpr_activity_state = TPR_STATE_UNKNOWN;
+		return NULL;
+	}
+
+	if (sinit_mle_size - sizeof(u64) < sizeof(struct sinit_mle_data)) {
+		pr_err("SinitMleData size is smaller than expected.\n");
+		tpr_activity_state = TPR_STATE_UNKNOWN;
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
+		tpr_activity_state = TPR_STATE_NONE;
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
+			tpr_activity_state = TPR_STATE_UNKNOWN;
+			return NULL;
+		}
+
+		if (elt->size < sizeof(*elt)) {
+			pr_err("Invalid SinitMleData element size: %u\n", elt->size);
+			tpr_activity_state = TPR_STATE_UNKNOWN;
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
+			tpr_activity_state = TPR_STATE_UNKNOWN;
+			return NULL;
+		}
+
+		elt = (void *)elt + elt->size;
+	} while ((void *)elt < sinit_mle_end);
+
+	if ((void *)elt >= sinit_mle_end) {
+		pr_err("Reached the end of SinitMleData without finding DTPR nor END element.\n");
+		tpr_activity_state = TPR_STATE_UNKNOWN;
+		return NULL;
+	}
+
+	if (elt->type == HEAP_EXTDATA_TYPE_END) {
+		pr_err("DTPR element not found in SinitMleData\n");
+		tpr_activity_state = TPR_STATE_NONE;
+		return NULL;
+	}
+
+	if (elt->size > (u8 *)sinit_mle_end - (u8 *)elt) {
+		pr_err("DTPR Table exceeds SinitMleData bounds.\n");
+		tpr_activity_state = TPR_STATE_UNKNOWN;
+		return NULL;
+	}
+
+	if (!tboot_check_dtpr_size(elt)) {
+		pr_err("Invalid DTPR Table size.\n");
+		tpr_activity_state = TPR_STATE_UNKNOWN;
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
+	u32 i, j, unknown = 0;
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
+				pr_warn("TPR Instance %u, TPR No.%u verification failure. Unknown status.\n",
+					i, j);
+				unknown++;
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
+	if (unknown) {
+		pr_warn("%u TPRs could not be mapped by Kernel and may still be active\n",
+			unknown);
+		tpr_activity_state = TPR_STATE_UNKNOWN;
+	}
+
+	if (num_of_enabled_tprs > 0) {
+		pr_info("TPR protection is active. PMR will be disabled\n");
+		if (unknown == 0)
+			tpr_activity_state = TPR_STATE_ACTIVE;
+	}
+}
+
+static s64 tboot_clear_tprs(bool tboot_noforce)
+{
+	struct acpi_tpr_instance *tpr_inst;
+	struct acpi_tpr_array    *tpr_arr;
+	u32 *instance_cnt;
+	void __iomem *base;
+	u32 i, j, unknown = 0;
+	u64 tpr_base_val;
+
+	if (!txt_heap) {
+		pr_warn("TXT Heap base is NULL.\n");
+		return tpr_activity_state;
+	}
+
+	if (!dtpr) {
+		pr_warn("DTPR Table is NULL.\n");
+		return tpr_activity_state;
+	}
+
+	if (!tboot_enabled()) {
+		pr_warn("TBOOT is not enabled. TPR weren't set by SINIT ACM and BIOS.\n");
+		tpr_activity_state = TPR_STATE_NONE;
+		return tpr_activity_state;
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
+				pr_warn("TPR Instance %u, TPR No.%u disabling failure. Unknown TPR status.\n",
+					i, j);
+				unknown++;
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
+	if (unknown > 0) {
+		if (tboot_noforce) {
+			pr_warn("Some TPRs have unknown status. They may be still active.\n");
+		} else {
+			pr_err("%u TPRs have unknown status, while force TBOOT policy is enabled.\n"
+			       "TPR disabling has failed for them.\n", unknown);
+		}
+
+		tpr_activity_state = TPR_STATE_UNKNOWN;
+	}
+
+	if (num_of_enabled_tprs > 0) {
+		pr_err("TPR disabling failed for some instances.\n");
+		pr_err("Number of still enabled TPRs: %lld\n", num_of_enabled_tprs);
+		tpr_activity_state = TPR_STATE_ACTIVE;
+	} else if (num_of_enabled_tprs < 0) {
+		pr_err("Number of enabled TPRs is negative, which indicates an error.\n");
+		pr_err("TPR disabling resulted in a negative count: %lld\n",
+		       num_of_enabled_tprs);
+		tpr_activity_state = TPR_STATE_UNKNOWN;
+	} else {
+		if (!unknown) {
+			pr_info("All of TPRs have been successfully disabled.\n");
+			tpr_activity_state = TPR_STATE_INACTIVE;
+		} else {
+			tpr_activity_state = TPR_STATE_UNKNOWN;
+		}
+	}
+
+	return tpr_activity_state;
+}
+
+static bool tboot_is_tpr_protection_enabled(void)
+{
+	return num_of_enabled_tprs > 0 || tpr_activity_state == TPR_STATE_UNKNOWN;
+}
+
+/* Report whether any TPR set up by the SINIT ACM is or may be still enabled. */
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
+ * otherwise. With tboot_noforce, TPRs of unknown state only cause a warning.
+ */
+s64 tboot_disable_tprs(bool tboot_noforce)
+{
+	if (!tboot_tpr_active())
+		return 0;
+
+	switch (tboot_clear_tprs(tboot_noforce)) {
+	case TPR_STATE_ACTIVE:
+		return -EIO;
+	case TPR_STATE_UNKNOWN:
+		return tboot_noforce ? 0 : -EIO;
+	default:
+		return 0;
+	}
+}
diff --git a/include/linux/tboot.h b/include/linux/tboot.h
index d2279160ef39d..fb06c6711a5fa 100644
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
+s64 tboot_disable_tprs(bool tboot_noforce);
 extern void tboot_probe(void);
 extern void tboot_shutdown(u32 shutdown_type);
 extern struct acpi_table_header *tboot_get_dmar_table(
@@ -129,7 +147,9 @@ extern struct acpi_table_header *tboot_get_dmar_table(
 
 #else
 
-#define tboot_enabled()			0
+#define tboot_enabled()		0
+#define tboot_tpr_active()	false
+#define tboot_disable_tprs(tboot_noforce)	0
 #define tboot_probe()			do { } while (0)
 #define tboot_shutdown(shutdown_type)	do { } while (0)
 #define tboot_sleep(sleep_state, pm1a_control, pm1b_control)	\
-- 
2.43.0

