Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048812;
	b=BiowffrmrpW7DVbpTaCzKxdIoUyahw+d52L7FxoF2qYlym+2/H92Snnp1G0buMRywesx
	 RKUh62zb8tJu0GU3ABRgBSzHflKH/VNcRTzdDxOkwdm1e7SH+c3CDJUrRPV28dl5Asyaz
	 DVB+TR3fWhDNDIuJj2cn1JbiRigm0auYU2BkLRSZybxIyoReJPkPZCcBfeoPV0bXjaSbP
	 YUb28X/sxhk3vv3UynrllrQrXoTnU3pFtHZkA+VPLg2nbI+YbkIvuibWEVbXPWiv/w+/X
	 CcIF1gkoEAsbr2M2dtqpofdZwyxj2HOVv5+O2Yd0+9JtR9/EcljJhznFlmqHPNbikAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048812;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KBHQvYPAgJtBniEh4jGYlbJk2LcF/NDg3R5h+//8UVI=;
	b=jYHHeo5Csj5qflE1VGgTyl5igCYtxJyBekxm3fkRQSWF/vRwPuDXJ6EXluIg/L6miCA1
	 2Tm8HRxxu9VeuerFpeyo7R6ZRw1P3y6IsccjlMgSyVSrAyAWLdpQaWaA+WGmf86/M5vIp
	 S2HKl8XMZY8g/QCLbhTyJQU+/ppBpGhkx9agTbtqwEGi/eTc/WCTXoSL9oNljXVR4v7Aj
	 AwDSudLJLz2Do23fd6OqDqTzHwsDi/Sh9XeYGQNRERRm/ZI/XAUVJjOSegFdpw7CaYifL
	 JGnpUSlcVPPRvVJ+hh0/5Q6kugGSH4QRZKhIRrHhQHuWnPqg2CxsKVDajEWSPFUV4WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="NiKQF/qF";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1133606A31D;
	Sat, 12 Dec 2026 04:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1133606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NiKQF/qF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797048811; x=1828584811;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=KBHQvYPAgJtBniEh4jGYlbJk2LcF/NDg3R5h+//8UVI=;
  b=NiKQF/qFS6Jej8QGk+vgEndhMPNkQButuxbv/+2GU+hEZhWvNT2lqO3l
   OR3wxnpfUgThETCDLnigH/W3ibMBZV7FpJ8vDjCrAk3esfeKKzxyowtvS
   o2SIDQRSXvvW+oqpCmtXlgzGH8Z5K0f2S3GZtkHNzIT0h2aTecyIeiuZB
   lShIRwPC89PeNg12+6s3o7TN8VpFu6ILSDtIBLbgy0q4oAyOWFgfT+c5L
   xvDFnH9q1G3udFA8nkngo3k6lLlDVsq+4UlTmjZP6p/ZTbzrluBiW0GNZ
   PrzrG0xfdDcEsef4pgHR9FWckN6LA0t5Jel5ln97Cm58iX3AKfaMBQno7
   w==;
X-CSE-ConnectionGUID: e2ldRC0BQaGqIBBpB4B9fA==
X-CSE-MsgGUID: XljcfaBNThy+zW9UzGjLcg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6053193"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="6053193"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 20:13:31 -0800
X-CSE-ConnectionGUID: fFfYBO2EQu26TPvCyJe7fw==
X-CSE-MsgGUID: NHwMeik3RoG3AyuKw6lfTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16164312"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by fmviesa007.fm.intel.com with ESMTP; 11 Dec 2026 20:13:26 -0800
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
Subject: [PATCH v4 5/6] coco/tdx-host: Add skeleton to support PCI link encryption
Date: Sat, 12 Dec 2026 11:59:39 +0800
Message-ID: <20261212035940.504658-6-baolu.lu@linux.intel.com>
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

Add a Link TSM skeleton in the tdx-host module for PCI TSM support.

Check TDX_FEATURES0_TDXCONNECT and dynamic PAMT support, and keep TDISP
disabled until the remaining operations are implemented. Keep TSM
registration failures non-fatal so TDX module update support in tdx-host
remains available.

Export tdx_supports_dynamic_pamt() to tdx-host via
EXPORT_SYMBOL_FOR_MODULES(), replacing EXPORT_SYMBOL_FOR_KVM() since a
symbol can only be exported once and kvm-intel is the only KVM caller.

Based on work by Yilun and Dan.

Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/virt/coco/tdx-host/Kconfig    |   2 +
 arch/x86/virt/vmx/tdx/tdx.c           |   2 +-
 drivers/virt/coco/tdx-host/tdx-host.c | 145 +++++++++++++++++++++++++-
 3 files changed, 147 insertions(+), 2 deletions(-)

diff --git a/drivers/virt/coco/tdx-host/Kconfig b/drivers/virt/coco/tdx-host/Kconfig
index 57d0c01a4357..f8c8cc29d46c 100644
--- a/drivers/virt/coco/tdx-host/Kconfig
+++ b/drivers/virt/coco/tdx-host/Kconfig
@@ -1,6 +1,8 @@
 config TDX_HOST_SERVICES
 	tristate
 	depends on INTEL_TDX_HOST
+	depends on PCI
 	select FW_LOADER
 	select FW_UPLOAD
+	select PCI_TSM
 	default m
diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index f88f92e0d627..293a37041373 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -2270,7 +2270,7 @@ bool tdx_supports_dynamic_pamt(const struct tdx_sys_info *sysinfo)
 {
 	return sysinfo->features.tdx_features0 & TDX_FEATURES0_DYNAMIC_PAMT;
 }
-EXPORT_SYMBOL_FOR_KVM(tdx_supports_dynamic_pamt);
+EXPORT_SYMBOL_FOR_MODULES(tdx_supports_dynamic_pamt, "kvm-intel,tdx-host");
 
 static struct page *tdx_alloc_page_pamt_cache(struct tdx_pamt_cache *cache)
 {
diff --git a/drivers/virt/coco/tdx-host/tdx-host.c b/drivers/virt/coco/tdx-host/tdx-host.c
index e8ed8dfa526e..592a11756b72 100644
--- a/drivers/virt/coco/tdx-host/tdx-host.c
+++ b/drivers/virt/coco/tdx-host/tdx-host.c
@@ -8,11 +8,15 @@
 #include <linux/device/faux.h>
 #include <linux/firmware.h>
 #include <linux/module.h>
+#include <linux/pci.h>
+#include <linux/pci-tsm.h>
 #include <linux/sysfs.h>
+#include <linux/tsm.h>
 
 #include <asm/cpu_device_id.h>
 #include <asm/seamldr.h>
 #include <asm/tdx.h>
+#include <asm/tdx_global_metadata.h>
 
 static const struct x86_cpu_id tdx_host_ids[] = {
 	X86_MATCH_FEATURE(X86_FEATURE_TDX_HOST_PLATFORM, NULL),
@@ -20,6 +24,137 @@ static const struct x86_cpu_id tdx_host_ids[] = {
 };
 MODULE_DEVICE_TABLE(x86cpu, tdx_host_ids);
 
+struct tdx_tsm_link {
+	struct pci_tsm_pf0 pci;
+};
+
+static struct tdx_tsm_link *to_tdx_tsm_link(struct pci_tsm *tsm)
+{
+	return container_of(tsm, struct tdx_tsm_link, pci.base_tsm);
+}
+
+static int tdx_tsm_link_connect(struct pci_dev *pdev)
+{
+	return -ENXIO;
+}
+
+static void tdx_tsm_link_disconnect(struct pci_dev *pdev)
+{
+}
+
+static struct pci_tsm *tdx_tsm_link_pf0_probe(struct tsm_dev *tsm_dev,
+					      struct pci_dev *pdev)
+{
+	struct tdx_tsm_link *tlink;
+	int rc;
+
+	tlink = kzalloc_obj(*tlink);
+	if (!tlink)
+		return NULL;
+
+	rc = pci_tsm_pf0_constructor(pdev, &tlink->pci, tsm_dev);
+	if (rc)
+		goto err_free;
+
+	return &tlink->pci.base_tsm;
+
+err_free:
+	kfree(tlink);
+	return NULL;
+}
+
+static void tdx_tsm_link_pf0_remove(struct pci_tsm *tsm)
+{
+	struct tdx_tsm_link *tlink = to_tdx_tsm_link(tsm);
+
+	pci_tsm_pf0_destructor(&tlink->pci);
+	kfree(tlink);
+}
+
+static struct pci_tsm *tdx_tsm_link_fn_probe(struct tsm_dev *tsm_dev,
+					     struct pci_dev *pdev)
+{
+	struct pci_tsm *pci_tsm;
+	int rc;
+
+	pci_tsm = kzalloc_obj(*pci_tsm);
+	if (!pci_tsm)
+		return NULL;
+
+	rc = pci_tsm_link_constructor(pdev, pci_tsm, tsm_dev);
+	if (rc)
+		goto err_free;
+
+	return pci_tsm;
+
+err_free:
+	kfree(pci_tsm);
+	return NULL;
+}
+
+static struct pci_tsm *tdx_tsm_link_probe(struct tsm_dev *tsm_dev,
+					  struct pci_dev *pdev)
+{
+	if (is_pci_tsm_pf0(pdev))
+		return tdx_tsm_link_pf0_probe(tsm_dev, pdev);
+
+	return tdx_tsm_link_fn_probe(tsm_dev, pdev);
+}
+
+static void tdx_tsm_link_remove(struct pci_tsm *tsm)
+{
+	if (is_pci_tsm_pf0(tsm->pdev)) {
+		tdx_tsm_link_pf0_remove(tsm);
+		return;
+	}
+
+	/* for sub-functions */
+	kfree(tsm);
+}
+
+static struct pci_tsm_ops tdx_tsm_link_ops = {
+	.probe = tdx_tsm_link_probe,
+	.remove = tdx_tsm_link_remove,
+	.connect = tdx_tsm_link_connect,
+	.disconnect = tdx_tsm_link_disconnect,
+};
+
+static void unregister_link_tsm(void *link)
+{
+	tsm_unregister(link);
+}
+
+static bool tdx_supports_tdisp(const struct tdx_sys_info *sysinfo)
+{
+	if (!(sysinfo->features.tdx_features0 & TDX_FEATURES0_TDXCONNECT))
+		return false;
+
+	/* Dynamic PAMT isn't supported with TDX Connect yet. */
+	if (tdx_supports_dynamic_pamt(sysinfo))
+		return false;
+
+	/* TDISP operations aren't implemented yet. */
+	return false;
+}
+
+static void tdx_tdisp_init(struct device *dev)
+{
+	const struct tdx_sys_info *sysinfo = tdx_get_sysinfo();
+	struct tsm_dev *link;
+
+	if (!sysinfo || !tdx_supports_tdisp(sysinfo))
+		return;
+
+	link = tsm_register(dev, &tdx_tsm_link_ops);
+	if (IS_ERR(link)) {
+		dev_warn(dev, "failed to register TSM: %pe\n", link);
+		return;
+	}
+
+	if (devm_add_action_or_reset(dev, unregister_link_tsm, link))
+		dev_warn(dev, "failed to register TSM cleanup\n");
+}
+
 static ssize_t version_show(struct device *dev, struct device_attribute *attr,
 			    char *buf)
 {
@@ -204,7 +339,15 @@ static int seamldr_init(struct device *dev)
 
 static int tdx_host_probe(struct faux_device *fdev)
 {
-	return seamldr_init(&fdev->dev);
+	int ret;
+
+	ret = seamldr_init(&fdev->dev);
+	if (ret)
+		return ret;
+
+	tdx_tdisp_init(&fdev->dev);
+
+	return 0;
 }
 
 static const struct faux_device_ops tdx_host_ops = {
-- 
2.53.0

