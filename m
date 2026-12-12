Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048817;
	b=J7E0ynC66dvQkLZxgB/oXAMyz5qbHKNpTkw2NuuSt55rWWg0C7s98EX7/UbHMaxFE+js
	 lLB1EP6PatEwOWW70vDtixwmfG6YSf+22i7YQrsUwM2Cpq5YwI89yFQ06s7FjbjHzb0Mf
	 2R2AYe5kFjniutHGNguyhlKdNBaVWY0Vh8a0+XGGmtcn6qoY4tcbCp5YA1AyegRyO9QWx
	 SXDl4JerruMVwNr3kHEIb4EHhbS18WE7y5wE+wrhoEYkZ34fMDqnVQU1+PSdpuh9oTeLs
	 dNOh3axsm2SPiERrjjxqZlbdhsU+A4HmDDEPyROvkXZlgWJsbhKQ7EgJsyvJ2Mr/dTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048817;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MMf4AxZurEkTvCzRWFN3vYaKKZtrzz1CQgUuyZW83/I=;
	b=vXSOLl5PxfQWBC4YnPmgL4jdqGKz36p6WgqLMkNbHLcy8WupZ9hmK2LgNJDWiz1Audm9
	 v+rN7BEmYhV4LUZHMaxxmMYrv9gPjAtu8Y97SJCI40ALZjEFUtDiyl3Gd8dN1yBbKXaZp
	 QCYYa+6iz92E/oM3jOcr/Xk0v8A7eoYuWFkEbwoKkyA5x6XH2gnEWhmDdO+tGbSU5uax8
	 WZ3C/94TGzuCsx3HcIZeekyT3HjV4S7X+oaMr8TXg2txHX7qgRZGO5Vrba55tZIfI8fgU
	 GipuRVmPuGGp0rJmv81Z8UycHGtMN3rzcxO3FvYncMOSYdhG1DUBlnS7oWUIYN2opdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=akb0k9Fj;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C62606A339;
	Sat, 12 Dec 2026 04:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C62606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=akb0k9Fj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797048816; x=1828584816;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=MMf4AxZurEkTvCzRWFN3vYaKKZtrzz1CQgUuyZW83/I=;
  b=akb0k9FjJWm1AaVhNeRs0mUR4913ohJZG2KGOwZMhTXzdv84G7dVhW2v
   0gE60dmQoXlrHu03vcExol7JOyWzZ+4nywaEsmwcVeLKTuKAxGwEFZCgn
   AakM3UOWdvuWxbcIse6JM84sjjyE+0RUTIGJtVs/+o72DINg+NB/4KUL/
   CIssh9pE5xrgc2FpWEeVmhrfgWEW5AiORt4jPm/API2HkCTisOE8DTZnQ
   GRdU6RHiVlvQD2TWIyRlT1nlxAoOtq3dGXrT3o5epz5xRzvS7KtCV8zLd
   o7trju/d31x8N9B4IoVRG3i/z7qNYB72HzHR5p88F52a0D9h6UnwL2Ts+
   A==;
X-CSE-ConnectionGUID: vJCZjhrOSjiXuXsnJ8EWPw==
X-CSE-MsgGUID: YwuLzomVQpWimRtjrx4oyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6053203"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="6053203"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 20:13:36 -0800
X-CSE-ConnectionGUID: ncUmi+yzQgWa3n3/G+KUmQ==
X-CSE-MsgGUID: iSV11umrSSyzh9SRXjdl3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16164335"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by fmviesa007.fm.intel.com with ESMTP; 11 Dec 2026 20:13:31 -0800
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
Subject: [PATCH v4 6/6] coco/tdx-host: Enable trusted DMA on IOMMUs on TSM connect
Date: Sat, 12 Dec 2026 11:59:40 +0800
Message-ID: <20261212035940.504658-7-baolu.lu@linux.intel.com>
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

Assigning a device to a TD for private memory access requires DMA from
that device to be translated by structures controlled by the TDX module.
An Intel IOMMU with trusted DMA support provides a parallel set of
translation and invalidation resources for this purpose, initialized
when TDH.IOMMU.SETUP puts the IOMMU into TDX mode while the host keeps
the regular translation path.

Issue TDH.IOMMU.SETUP on demand when the first device behind an IOMMU
connects through the TSM, rather than for every capable IOMMU at probe
time, to avoid paying the resource cost (TDX metadata pages and half
of the domain ID space) for unused IOMMUs. A mutex serializes setup so
concurrent connects behind the same IOMMU set it up only once.

Keep an IOMMU in TDX mode until tdx-host unregisters the TSM, then run
TDH.IOMMU.CLEAR for each configured IOMMU. Exiting TDX mode on the
last device disconnect could let the host allocate from the upper domain
ID range before a reconnect (such as after a link error), causing a
subsequent TDH.IOMMU.SETUP to fail.

The IOMMU_MT parameter page lists two contiguous buffers for the
trusted invalidation queue, followed by the metadata pages. The TDX
module reports how many metadata pages it needs in its global metadata.
All of them are allocated as one physically contiguous block to keep
the bookkeeping simple. The parameter page itself is only read by
TDH.IOMMU.SETUP, so it is freed right after the SEAMCALL.

If TDH.IOMMU.CLEAR fails, leave the IOMMU_MT pages allocated and keep
the IOMMU acquired in the VT-d driver since the TDX module may still
reference them; later setup attempts (including after module reload)
will fail with -EBUSY.

Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/virt/coco/tdx-host/Kconfig    |   1 +
 drivers/virt/coco/tdx-host/tdx-host.c | 209 ++++++++++++++++++++++++++
 2 files changed, 210 insertions(+)

diff --git a/drivers/virt/coco/tdx-host/Kconfig b/drivers/virt/coco/tdx-host/Kconfig
index f8c8cc29d46c..285c36e0c68e 100644
--- a/drivers/virt/coco/tdx-host/Kconfig
+++ b/drivers/virt/coco/tdx-host/Kconfig
@@ -2,6 +2,7 @@ config TDX_HOST_SERVICES
 	tristate
 	depends on INTEL_TDX_HOST
 	depends on PCI
+	depends on INTEL_IOMMU
 	select FW_LOADER
 	select FW_UPLOAD
 	select PCI_TSM
diff --git a/drivers/virt/coco/tdx-host/tdx-host.c b/drivers/virt/coco/tdx-host/tdx-host.c
index 592a11756b72..66604705a1e2 100644
--- a/drivers/virt/coco/tdx-host/tdx-host.c
+++ b/drivers/virt/coco/tdx-host/tdx-host.c
@@ -4,12 +4,17 @@
  *
  * Copyright (C) 2025 Intel Corporation
  */
+#define pr_fmt(fmt) "tdx-host: " fmt
 
 #include <linux/device/faux.h>
+#include <linux/dmar.h>
 #include <linux/firmware.h>
+#include <linux/list.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/pci.h>
 #include <linux/pci-tsm.h>
+#include <linux/sizes.h>
 #include <linux/sysfs.h>
 #include <linux/tsm.h>
 
@@ -33,8 +38,211 @@ static struct tdx_tsm_link *to_tdx_tsm_link(struct pci_tsm *tsm)
 	return container_of(tsm, struct tdx_tsm_link, pci.base_tsm);
 }
 
+/* These describe the trusted invalidation queue buffers. */
+#define IQ_BUFFER_PAGES		2
+#define IQ_BUFFER_SIZE		(IQ_BUFFER_PAGES * SZ_4K)
+
+/*
+ * struct tdx_iommu - Host state of an IOMMU in TDX mode
+ * @node: Link in tdx_iommu_list
+ * @params: IOMMU information from the VT-d driver
+ * @tdx_iommu_id: Identifier returned by TDH.IOMMU.SETUP
+ * @mt_pages: Pages handed to the TDX module by TDH.IOMMU.SETUP
+ * @mt_order: Allocation order of @mt_pages
+ */
+struct tdx_iommu {
+	struct list_head node;
+	struct dmar_tdx_params params;
+	u64 tdx_iommu_id;
+	void *mt_pages;
+	unsigned int mt_order;
+};
+
+/* Serializes setup so concurrent connects can't set up an IOMMU twice. */
+static DEFINE_MUTEX(tdx_iommu_lock);
+static LIST_HEAD(tdx_iommu_list);
+
+/* @pages holds the IQ buffers first, followed by the metadata pages. */
+static void populate_mt_param(struct tdx_iommu_mt_param *param, void *pages,
+			      unsigned int nr_mt_pages)
+{
+	phys_addr_t pa = __pa(pages);
+	unsigned int i;
+
+	for (i = 0; i < TDX_IOMMU_MT_IQ_NR; i++, pa += IQ_BUFFER_SIZE)
+		param->iq[i] = pa | IQ_BUFFER_PAGES;
+
+	for (i = 0; i < nr_mt_pages; i++, pa += SZ_4K)
+		param->mt[i] = pa;
+}
+
+static struct tdx_iommu *tdx_iommu_find(u64 reg_base_addr)
+{
+	struct tdx_iommu *tiommu;
+
+	lockdep_assert_held(&tdx_iommu_lock);
+
+	list_for_each_entry(tiommu, &tdx_iommu_list, node)
+		if (tiommu->params.reg_base_addr == reg_base_addr)
+			return tiommu;
+
+	return NULL;
+}
+
+/* Allocate the IOMMU_MT pages and issue TDH.IOMMU.SETUP. */
+static int tdx_iommu_setup(struct tdx_iommu *tiommu)
+{
+	const struct tdx_sys_info *sysinfo = tdx_get_sysinfo();
+	struct dmar_tdx_params *params = &tiommu->params;
+	struct tdx_iommu_mt_param *mt_param;
+	unsigned int nr_mt_pages;
+	unsigned int mt_order;
+	struct page *page;
+	void *mt_pages;
+	int ret;
+	u64 r;
+
+	if (!sysinfo)
+		return -ENXIO;
+
+	nr_mt_pages = sysinfo->tdx_connect.iommu_mt_page_count;
+	if (!nr_mt_pages || nr_mt_pages > TDX_IOMMU_MT_MAX_PAGES)
+		return -EINVAL;
+
+	/* Only read by TDH.IOMMU.SETUP; the TDX module doesn't keep it. */
+	mt_param = kzalloc_obj(*mt_param);
+	if (!mt_param)
+		return -ENOMEM;
+
+	/* IOMMU_MT is only a few pages, so a single block is enough. */
+	mt_order = get_order(TDX_IOMMU_MT_IQ_NR * IQ_BUFFER_SIZE +
+			     nr_mt_pages * SZ_4K);
+	page = alloc_pages_node(params->node, GFP_KERNEL | __GFP_ZERO, mt_order);
+	if (!page) {
+		ret = -ENOMEM;
+		goto free_mt_param;
+	}
+	mt_pages = page_address(page);
+
+	populate_mt_param(mt_param, mt_pages, nr_mt_pages);
+
+	ret = dmar_tdx_acquire(params);
+	if (ret)
+		goto free_pages;
+
+	r = tdh_iommu_setup(params->reg_base_addr, mt_param, &tiommu->tdx_iommu_id);
+	if (r) {
+		dmar_tdx_release(params);
+		pr_err("TDH.IOMMU.SETUP failed, regbase 0x%llx status 0x%llx\n",
+		       params->reg_base_addr, r);
+		ret = -EIO;
+		goto free_pages;
+	}
+
+	tiommu->mt_pages = mt_pages;
+	tiommu->mt_order = mt_order;
+	kfree(mt_param);
+
+	pr_info("Trusted DMA initialized, regbase 0x%llx\n", params->reg_base_addr);
+
+	return 0;
+
+free_pages:
+	free_pages((unsigned long)mt_pages, mt_order);
+free_mt_param:
+	kfree(mt_param);
+	return ret;
+}
+
+/* Issue TDH.IOMMU.CLEAR and release what TDH.IOMMU.SETUP took. */
+static void tdx_iommu_clear(struct tdx_iommu *tiommu)
+{
+	u64 r;
+
+	r = tdh_iommu_clear(tiommu->tdx_iommu_id);
+	if (r) {
+		pr_err("TDH.IOMMU.CLEAR failed, regbase 0x%llx tdx_iommu_id 0x%llx status 0x%llx\n",
+		       tiommu->params.reg_base_addr, tiommu->tdx_iommu_id, r);
+		/* The pages stay with the TDX module. */
+		return;
+	}
+
+	dmar_tdx_release(&tiommu->params);
+	free_pages((unsigned long)tiommu->mt_pages, tiommu->mt_order);
+	tiommu->mt_pages = NULL;
+}
+
+/*
+ * tdx_iommu_enable() - Enable trusted DMA on the IOMMU translating a device
+ * @pdev: PCI device that will use trusted DMA
+ *
+ * The first device behind an IOMMU transitions that IOMMU into TDX mode.
+ * The IOMMU then stays in TDX mode until tdx_iommu_disable_all(), so
+ * that reconnecting devices don't repeat the setup.
+ *
+ * Return: 0 on success and error number on failure.
+ */
+static int tdx_iommu_enable(struct pci_dev *pdev)
+{
+	struct dmar_tdx_params params;
+	struct tdx_iommu *tiommu;
+	int ret;
+
+	ret = dmar_tdx_get_params(pdev, &params);
+	if (ret)
+		return ret;
+
+	guard(mutex)(&tdx_iommu_lock);
+
+	if (tdx_iommu_find(params.reg_base_addr))
+		return 0;
+
+	tiommu = kzalloc_obj(*tiommu);
+	if (!tiommu)
+		return -ENOMEM;
+
+	tiommu->params = params;
+	ret = tdx_iommu_setup(tiommu);
+	if (ret) {
+		kfree(tiommu);
+		return ret;
+	}
+
+	list_add(&tiommu->node, &tdx_iommu_list);
+
+	return 0;
+}
+
+/*
+ * tdx_iommu_disable_all() - Take all IOMMUs out of TDX mode
+ *
+ * Call this only after the TSM is unregistered, so no device can still
+ * be using trusted DMA. If TDH.IOMMU.CLEAR fails for an IOMMU, the TDX
+ * module may still own its IOMMU_MT pages, so they are leaked. The VT-d
+ * driver then keeps the IOMMU acquired and rejects later setup attempts.
+ */
+static void tdx_iommu_disable_all(void)
+{
+	struct tdx_iommu *tiommu, *tmp;
+
+	guard(mutex)(&tdx_iommu_lock);
+
+	list_for_each_entry_safe(tiommu, tmp, &tdx_iommu_list, node) {
+		tdx_iommu_clear(tiommu);
+		list_del(&tiommu->node);
+		kfree(tiommu);
+	}
+}
+
 static int tdx_tsm_link_connect(struct pci_dev *pdev)
 {
+	int ret;
+
+	ret = tdx_iommu_enable(pdev);
+	if (ret)
+		return ret;
+
+	/* TDISP connect flow isn't complete yet. Leave the IOMMU in TDX mode. */
 	return -ENXIO;
 }
 
@@ -122,6 +330,7 @@ static struct pci_tsm_ops tdx_tsm_link_ops = {
 static void unregister_link_tsm(void *link)
 {
 	tsm_unregister(link);
+	tdx_iommu_disable_all();
 }
 
 static bool tdx_supports_tdisp(const struct tdx_sys_info *sysinfo)
-- 
2.53.0

