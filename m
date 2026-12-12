Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048790;
	b=kmbhx3zGCmUcG9efUKW7oUMG6X2UPgyIHCu7LN21Zz7KuJlrv6aLB/DbWOeZMPN3zKDs
	 9iXvtNnpm2HyM66V9a0hxOdabq1vTjD3IoCZFRmeVMAwsxYr2r/eA+Xb78e/JqjJ3V6J9
	 0L4pQpwV0kQyeBycffLCMfuMG6PiFHwoUe3uJsrZsz+tLZRK2PTysd0zsB/CWCHcxQGcZ
	 w0RfDRAhdcoRWqWd9TE906YWOnE3JtB4RcfXzebP0NSIySriTFd2YeWFUvgreIFH9DN2E
	 m4d+DBbn1X/yT51cNY5HCoFSXNGmgIUdGDpbqZTzyQRCr4KD4+oR3JYkoeEzbshWQ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048790;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pNwcdxM3eD/p3kLQXvXiX5mYflgyhtuWMiMf3A3hBIs=;
	b=AGNuuTMwDomT1/kPvDWxTWpeIT2Qe6hyfL4rkvbOPXnkvRftObAAIZj1pSXmWimDTKcD
	 SDwv2W7t8wyHs5CUybRr85De9RmE5kprLV1lSUmNmhv7k2xX7D2fjnwrzj9AErEmjBQMQ
	 VJNWfTmjuQ00zjM0Xbf0P8U+SWfQo3tNpt04wMexYnf5os59QzcDfD/pubk0rFBC192b2
	 WC5mvoQoeBQjV1U/K1cal0A9oFn9cZhs3zmeOqmnuxchIsyaiSAN9FTfhEUBPC9whU5DQ
	 c5RNnIJJyEPyeWLKilYsM/YG/1pkLDL2vvBdnBC6+Z9MvL1IaH756VqXha8ugXGnK9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jyfn4IkW;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1652606A31A;
	Sat, 12 Dec 2026 04:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1652606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jyfn4IkW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797048790; x=1828584790;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=pNwcdxM3eD/p3kLQXvXiX5mYflgyhtuWMiMf3A3hBIs=;
  b=jyfn4IkWAlmkW2s6wTEN/Jq1xr5RNc6826fUmN1eibp2O6oWnx3Rm2/4
   1W4hH8F1RJVpvndzN/RRZYpzSbKYSF12zqsLLZgW20cWikYGlEtYIg7Nd
   US8b4xxPQ6DVs83AlihXuIgitSUdrbvKC3cLfh3PT3QaRnYsxI69yqZpa
   R9avKXUm/HXstkc1WXgPr9n1YyXqz6fRuyoWBnjvGSy3RBNhomfuHSz6l
   I9L82y+NlM0HRa/KwO51ENNcwPt6ti42p62D5iUjqsoWn1ZycWUrj49cJ
   avqlLFNyPtLbWVMDDNrmQO54Dd06Xnzwrip+knlp7wOSPwt+t8qY4UQAM
   A==;
X-CSE-ConnectionGUID: bYsKLzRgQ56TwrU+PX/TCA==
X-CSE-MsgGUID: DSli1cnXRq6u10dab6bq5A==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6053112"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="6053112"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 20:13:09 -0800
X-CSE-ConnectionGUID: 7ymjHaN8TRC1+SuilL4UhQ==
X-CSE-MsgGUID: wR2vhWt+RfWjYhnT+vSoFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16164196"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by fmviesa007.fm.intel.com with ESMTP; 11 Dec 2026 20:13:04 -0800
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
Subject: [PATCH v4 1/6] iommu/vt-d: Add interface for tdx-host trusted DMA
Date: Sat, 12 Dec 2026 11:59:35 +0800
Message-ID: <20261212035940.504658-2-baolu.lu@linux.intel.com>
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

An Intel IOMMU supporting trusted DMA (ECAP.TDXCS) provides a second set
of DMA translation resources managed by the TDX module for devices
assigned to TDs. The tdx-host driver puts the IOMMU into TDX mode via
TDH.IOMMU.SETUP and exits it via TDH.IOMMU.CLEAR.

Because the VT-d driver holds the IOMMU hardware information and owns the
host hardware state that the second set of DMA translation resources
depends on, add an interface for tdx-host to query these parameters,
acquire that state before TDH.IOMMU.SETUP, and release it after
TDH.IOMMU.CLEAR succeeds:

- dmar_tdx_get_params() resolves the DMAR unit for a PCI device and
  returns its register base address (used by the TDX module to identify
  the IOMMU) and NUMA node (for TDX metadata allocation).

- dmar_tdx_acquire() runs before TDH.IOMMU.SETUP. It checks required
  preconditions, reserves the upper half of the domain ID space for
  the TDX module, and marks the IOMMU acquired.

- dmar_tdx_release() undoes dmar_tdx_acquire() if TDH.IOMMU.SETUP fails
  or after TDH.IOMMU.CLEAR succeeds.

Reject DMAR hotplug on units advertising ECAP.TDXCS, as no platform
supports both features and this keeps cached DMAR pointers valid for
the system lifetime. Export the new symbols only to the tdx-host module.

Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/intel/iommu.h |   3 +
 include/linux/dmar.h        |  19 +++++
 drivers/iommu/intel/dmar.c  | 139 ++++++++++++++++++++++++++++++++++++
 drivers/iommu/intel/iommu.c |   7 +-
 4 files changed, 165 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/intel/iommu.h b/drivers/iommu/intel/iommu.h
index 5b3d234ae265..d9aed1b1d67f 100644
--- a/drivers/iommu/intel/iommu.h
+++ b/drivers/iommu/intel/iommu.h
@@ -187,6 +187,7 @@
  */
 
 #define ecap_pms(e)		(((e) >> 51) & 0x1)
+#define ecap_tdxcs(e)		(((e) >> 50) & 0x1)
 #define ecap_rps(e)		(((e) >> 49) & 0x1)
 #define ecap_smpwc(e)		(((e) >> 48) & 0x1)
 #define ecap_flts(e)		(((e) >> 47) & 0x1)
@@ -689,6 +690,8 @@ struct intel_iommu {
 	u64		ecmdcap[DMA_MAX_NUM_ECMDCAP];
 	u32		gcmd; /* Holds TE, EAFL. Don't need SRTP, SFL, WBF */
 	raw_spinlock_t	register_lock; /* protect register handling */
+	/* Acquired for TDX mode. Protected by register_lock. */
+	bool		tdx_acquired;
 	int		seq_id;	/* sequence id of the iommu */
 	int		agaw; /* agaw of this iommu */
 	int		msagaw; /* max sagaw of this iommu */
diff --git a/include/linux/dmar.h b/include/linux/dmar.h
index 63e35df2cef4..0c5388da2622 100644
--- a/include/linux/dmar.h
+++ b/include/linux/dmar.h
@@ -47,9 +47,28 @@ struct dmar_drhd_unit {
 	u8	ignored:1; 		/* ignore drhd		*/
 	u8	include_all:1;
 	u8	gfx_dedicated:1;	/* graphic dedicated	*/
+	struct mutex tdx_lock;		/* serializes acquire/release */
 	struct intel_iommu *iommu;
 };
 
+/*
+ * struct dmar_tdx_params - IOMMU information for driving TDH.IOMMU.*
+ * @reg_base_addr: Register base address of the IOMMU. The TDX module
+ *		   identifies an IOMMU by it.
+ * @node: NUMA node of the IOMMU, for allocating the TDX module's
+ *	  metadata pages local to it.
+ * @private: Private to the VT-d driver.
+ */
+struct dmar_tdx_params {
+	u64 reg_base_addr;
+	int node;
+	void *private;
+};
+
+int dmar_tdx_get_params(struct pci_dev *pdev, struct dmar_tdx_params *params);
+int dmar_tdx_acquire(const struct dmar_tdx_params *params);
+void dmar_tdx_release(const struct dmar_tdx_params *params);
+
 struct dmar_pci_path {
 	u8 bus;
 	u8 device;
diff --git a/drivers/iommu/intel/dmar.c b/drivers/iommu/intel/dmar.c
index 6377ba97a9ea..2b6d5fe9dee1 100644
--- a/drivers/iommu/intel/dmar.c
+++ b/drivers/iommu/intel/dmar.c
@@ -431,6 +431,7 @@ static int dmar_parse_one_drhd(struct acpi_dmar_header *header, void *arg)
 	/* The size of the register set is 2 ^ N 4 KB pages. */
 	dmaru->reg_size = 1UL << (drhd->size + 12);
 	dmaru->include_all = drhd->flags & 0x1; /* BIT0: INCLUDE_ALL */
+	mutex_init(&dmaru->tdx_lock);
 	dmaru->devices = dmar_alloc_dev_scope((void *)(drhd + 1),
 					      ((void *)drhd) + drhd->header.length,
 					      &dmaru->devices_cnt);
@@ -912,6 +913,12 @@ dmar_validate_one_drhd(struct acpi_dmar_header *entry, void *arg)
 		return -EINVAL;
 	}
 
+	if (arg && ecap_tdxcs(ecap)) {
+		pr_info("DRHD %llx: hotplug IOMMU with TDXC capability is not supported\n",
+			drhd->address);
+		return -EOPNOTSUPP;
+	}
+
 	return 0;
 }
 
@@ -2337,6 +2344,10 @@ static int dmar_hp_remove_drhd(struct acpi_dmar_header *header, void *arg)
 	if (!dmaru)
 		return 0;
 
+	/* Only hot-added units can be removed, and TDXCS hot-add is rejected. */
+	if (WARN_ON(ecap_tdxcs(dmaru->iommu->ecap)))
+		return -EOPNOTSUPP;
+
 	/*
 	 * All PCI devices managed by this unit should have been destroyed.
 	 */
@@ -2518,3 +2529,131 @@ bool dmar_platform_optin(void)
 	return ret;
 }
 EXPORT_SYMBOL_GPL(dmar_platform_optin);
+
+/*
+ * When the IOMMU runs in TDX mode, the TDX module owns the MSB-tagged
+ * half of the domain ID space. Confine the host to the lower half,
+ * failing if any upper-half DID is already in use.
+ */
+static int dmar_tdx_reserve_did(struct intel_iommu *iommu)
+{
+	unsigned long ndoms = cap_ndoms(iommu->cap);
+
+	guard(mutex)(&iommu->did_lock);
+	if (ida_find_first_range(&iommu->domain_ida, ndoms >> 1, ndoms - 1) >= 0)
+		return -EBUSY;
+
+	WRITE_ONCE(iommu->max_domain_id, ndoms >> 1);
+	return 0;
+}
+
+static void dmar_tdx_unreserve_did(struct intel_iommu *iommu)
+{
+	guard(mutex)(&iommu->did_lock);
+	WRITE_ONCE(iommu->max_domain_id, cap_ndoms(iommu->cap));
+}
+
+static void dmar_tdx_set_acquired(struct intel_iommu *iommu, bool acquired)
+{
+	guard(raw_spinlock_irqsave)(&iommu->register_lock);
+	iommu->tdx_acquired = acquired;
+}
+
+static struct dmar_drhd_unit *dmar_tdx_find_drhd(struct pci_dev *pdev)
+{
+	struct dmar_drhd_unit *drhd;
+
+	if (!intel_iommu_enabled)
+		return ERR_PTR(-EOPNOTSUPP);
+
+	guard(rwsem_read)(&dmar_global_lock);
+
+	drhd = dmar_find_matched_drhd_unit(pdev);
+	if (!drhd || drhd->ignored || !drhd->iommu)
+		return ERR_PTR(-ENODEV);
+
+	if (!ecap_tdxcs(drhd->iommu->ecap))
+		return ERR_PTR(-EOPNOTSUPP);
+
+	return drhd;
+}
+
+/*
+ * dmar_tdx_get_params() - Get the IOMMU information for a device
+ * @pdev: PCI device that will use trusted DMA
+ * @params: Filled in on success
+ *
+ * Look up the IOMMU that translates @pdev and return what tdx-host needs
+ * to issue TDH.IOMMU.SETUP and TDH.IOMMU.CLEAR on it. This only reads
+ * information and doesn't change any state. Devices behind the same
+ * IOMMU get the same @params->reg_base_addr.
+ *
+ * Return 0 on success and error code on failure.
+ */
+int dmar_tdx_get_params(struct pci_dev *pdev, struct dmar_tdx_params *params)
+{
+	struct dmar_drhd_unit *drhd = dmar_tdx_find_drhd(pdev);
+
+	if (IS_ERR(drhd))
+		return PTR_ERR(drhd);
+
+	params->reg_base_addr = drhd->reg_base_addr;
+	params->node = drhd->iommu->node;
+	params->private = drhd;
+
+	return 0;
+}
+EXPORT_SYMBOL_FOR_MODULES(dmar_tdx_get_params, "tdx-host");
+
+/*
+ * dmar_tdx_acquire() - Acquire an IOMMU for TDX mode
+ * @params: Parameters returned by dmar_tdx_get_params() for the IOMMU
+ *
+ * Call this right before issuing TDH.IOMMU.SETUP to put the IOMMU into
+ * the TDX mode.
+ *
+ * Return: 0 on success and error code on failure.
+ */
+int dmar_tdx_acquire(const struct dmar_tdx_params *params)
+{
+	struct dmar_drhd_unit *drhd = params->private;
+	struct intel_iommu *iommu = drhd->iommu;
+	int ret;
+
+	guard(mutex)(&drhd->tdx_lock);
+	if (iommu->tdx_acquired)
+		return -EBUSY;
+
+	if (!(iommu->gcmd & DMA_GCMD_TE) || !iommu->qi || !sm_supported(iommu))
+		return -EINVAL;
+
+	ret = dmar_tdx_reserve_did(iommu);
+	if (ret)
+		return ret;
+
+	dmar_tdx_set_acquired(iommu, true);
+
+	return 0;
+}
+EXPORT_SYMBOL_FOR_MODULES(dmar_tdx_acquire, "tdx-host");
+
+/*
+ * dmar_tdx_release() - Release an IOMMU acquired for TDX mode
+ * @params: Parameters passed to dmar_tdx_acquire()
+ *
+ * Call this right after issuing TDH.IOMMU.CLEAR to move the IOMMU out
+ * of TDX mode.
+ */
+void dmar_tdx_release(const struct dmar_tdx_params *params)
+{
+	struct dmar_drhd_unit *drhd = params->private;
+	struct intel_iommu *iommu = drhd->iommu;
+
+	guard(mutex)(&drhd->tdx_lock);
+	if (WARN_ON(!iommu->tdx_acquired))
+		return;
+
+	dmar_tdx_set_acquired(iommu, false);
+	dmar_tdx_unreserve_did(iommu);
+}
+EXPORT_SYMBOL_FOR_MODULES(dmar_tdx_release, "tdx-host");
diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 5a2e705a2f2e..e921d5670af3 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -1116,7 +1116,7 @@ static void copied_context_tear_down(struct intel_iommu *iommu,
 	context_clear_present(context);
 	__iommu_flush_cache(iommu, context, sizeof(*context));
 
-	if (did_old < iommu->max_domain_id) {
+	if (did_old < READ_ONCE(iommu->max_domain_id)) {
 		iommu->flush.flush_context(iommu, did_old,
 					   PCI_DEVID(bus, devfn),
 					   DMA_CCMD_MASK_NOBIT,
@@ -2563,7 +2563,7 @@ static ssize_t domains_supported_show(struct device *dev,
 				      struct device_attribute *attr, char *buf)
 {
 	struct intel_iommu *iommu = dev_to_intel_iommu(dev);
-	return sysfs_emit(buf, "%ld\n", iommu->max_domain_id);
+	return sysfs_emit(buf, "%ld\n", READ_ONCE(iommu->max_domain_id));
 }
 static DEVICE_ATTR_RO(domains_supported);
 
@@ -2571,10 +2571,11 @@ static ssize_t domains_used_show(struct device *dev,
 				 struct device_attribute *attr, char *buf)
 {
 	struct intel_iommu *iommu = dev_to_intel_iommu(dev);
+	unsigned long max_did = READ_ONCE(iommu->max_domain_id);
 	unsigned int count = 0;
 	int id;
 
-	for (id = 0; id < iommu->max_domain_id; id++)
+	for (id = 0; id < max_did; id++)
 		if (ida_exists(&iommu->domain_ida, id))
 			count++;
 
-- 
2.53.0

