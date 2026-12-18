Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578472;
	b=FPeSf48gAby2UKivBf4iqMtAGbeBP/5dhdX3zcSal+2GkOFFOhXl+gY6oywZc7hBciQY
	 xe1833slNSvyfQBzVLt0X2K+POCTxBnm8sHirQe4/aF0+VEvq3KPfaNvXYv5D1qfVWyDr
	 0pnnv+iBtU3V/72PpP3Y1fyX1hhljXs4YwCrNoS5FePBSEj13vgMd+6l2XW8V+8Wn7pp8
	 ve+hdTsiLvUHblIkbQNqADXqSHBGji8a4R+YNyQKFT2NZ51pbucV1FUKGjoRosWJAXAjg
	 yYwMiWftQEEUrXBKnRTQ/KaEuz1zPtPOai6ElqCL/e6vVgOwqqf1Q0ec3+LT8FRqT9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578472;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=qcymNZ+utftjFP6Hawhi7sZbHOuYpkeG9IBKjNuHgBg=;
	b=KsZKQHNOhXfHj+0iCS3P32lilf9pf1Y9dbYHLn4SvOV6MgAzEWfxaOpC1b8CtuP9kRlG
	 QmbnIracT/WOgDkhDaAdefshB+uJ1SKeXlv7FgCvji8O+suICuYyiMZWZFRnWLvF616Ip
	 FDRCQloeoKc2tWFzoWPYKZQsUl3Z2Pv5DR0DZKwJ3Qh/NRmv6fPnaQNXwWxzW9za2zaBr
	 tfEXmSoCLLU+EqEYHkQcH2VZZbNKA1S9NvGD1rwLtmbUgVv2Izss1ihCPqXMXACWoFopz
	 C7vYW5l6abEU9ZrH8cFAHy4LhKGOVV1zAAfDJGtI3YOuX+uwx1nZwz0df3kjxNbk8fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=EmbLJtHC;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3CCC606A336
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 07:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3CCC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=EmbLJtHC
Received: from eahariha-devbox.internal.cloudapp.net (unknown [20.114.54.184])
	by linux.microsoft.com (Postfix) with ESMTPSA id 0E3E920B7170;
	Thu, 17 Dec 2026 23:21:10 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 0E3E920B7170
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797578470;
	bh=qcymNZ+utftjFP6Hawhi7sZbHOuYpkeG9IBKjNuHgBg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=EmbLJtHCQakOTpAonHMj4MEXyo9z/UecBsmkI4FafeKhZbRFpWzYxLDIX/SJkHjil
	 dFPFsXv8rccqwK+dJWShFfID/CUggqbzxIHDZFSOL/O3x3VTbxvV0rFBmlaiYBnZ8O
	 kwbLoFJRL/oD3N4BI2FyAWJCy1DLXMByj0qkJk0E=
From: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
Date: Fri, 18 Dec 2026 07:20:40 +0000
Subject: [PATCH RFC 3/3] iommu/hyperv: Implement SVA support for Hyper-V
 guests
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
Message-Id: <20261218-hyperv-pviommu-gsva-v1-3-4e3501505ea1@linux.microsoft.com>
References: <20261218-hyperv-pviommu-gsva-v1-0-4e3501505ea1@linux.microsoft.com>
In-Reply-To: <20261218-hyperv-pviommu-gsva-v1-0-4e3501505ea1@linux.microsoft.com>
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

Add SVA support for Linux guests on Hyper-V. This enables userspace SVA
for Pasid-capable devices attached to Linux guests on Hyper-V, using the
CPU page tables as the stage 1 page tables, allowing direct DMA to/from
a device into a guest userspace process address space. As the hypervisor
owns the IOMMU, IOTLB flushes are accomplished by hypercall.

Page Request Interface is not supported by this initial implementation.

Signed-off-by: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
---
 drivers/iommu/hyperv/Kconfig          |   4 +
 drivers/iommu/hyperv/Makefile         |   2 +-
 drivers/iommu/hyperv/hv-iommu-gsva.c  | 455 ++++++++++++++++++++++++++++++++++
 drivers/iommu/hyperv/hv-iommu-guest.c |  56 +++--
 drivers/iommu/hyperv/iommu.h          |  33 +++
 drivers/iommu/hyperv/sva.h            |  29 +++
 6 files changed, 554 insertions(+), 25 deletions(-)

diff --git a/drivers/iommu/hyperv/Kconfig b/drivers/iommu/hyperv/Kconfig
index f2f993f647c3c..58ee89166daad 100644
--- a/drivers/iommu/hyperv/Kconfig
+++ b/drivers/iommu/hyperv/Kconfig
@@ -7,6 +7,10 @@ config HYPERV_PVIOMMU
 	select GENERIC_PT
 	select IOMMU_PT
 	select IOMMU_PT_X86_64
+	select IOMMU_SVA
+	select MMU_NOTIFIER
+	select PCI_ATS
+	select PCI_PASID
 	default HYPERV
 	help
 	  Para-virtualized IOMMU driver for Linux guests running on
diff --git a/drivers/iommu/hyperv/Makefile b/drivers/iommu/hyperv/Makefile
index d3b2a259439ca..1a3ef3ce08ba4 100644
--- a/drivers/iommu/hyperv/Makefile
+++ b/drivers/iommu/hyperv/Makefile
@@ -1,3 +1,3 @@
 # SPDX-License-Identifier: GPL-2.0
 obj-$(CONFIG_IRQ_REMAP) += hv-irq-remap-x86.o
-obj-$(CONFIG_HYPERV_PVIOMMU) += hv-iommu-guest.o
+obj-$(CONFIG_HYPERV_PVIOMMU) += hv-iommu-guest.o hv-iommu-gsva.o
diff --git a/drivers/iommu/hyperv/hv-iommu-gsva.c b/drivers/iommu/hyperv/hv-iommu-gsva.c
new file mode 100644
index 0000000000000..4bf45d9359290
--- /dev/null
+++ b/drivers/iommu/hyperv/hv-iommu-gsva.c
@@ -0,0 +1,455 @@
+// SPDX-License-Identifier: GPL-2.0
+
+/*
+ * Hyper-V IOMMU driver.
+ *
+ * Copyright (C) 2026 Microsoft Corp.
+ */
+#define pr_fmt(fmt) "Hyper-V iommu: " fmt
+#define dev_fmt(fmt) pr_fmt(fmt)
+
+#include <linux/iommu.h>
+#include <linux/pci.h>
+#include <linux/mmu_notifier.h>
+#include <linux/pci-ats.h>
+#include <linux/generic_pt/iommu.h>
+
+#include <asm/iommu.h>
+#include <asm/hypervisor.h>
+#include <asm/mshyperv.h>
+
+#include "iommu.h"
+#include "sva.h"
+
+static int hv_flush_pasid_address_space(ioasid_t pasid)
+{
+	u64 status;
+	unsigned long irq_flags;
+	struct hv_input_flush_pasid_address_space *input;
+
+	local_irq_save(irq_flags);
+	input = *this_cpu_ptr(hyperv_pcpu_input_arg);
+	memset(input, 0, sizeof(*input));
+
+	input->full_pasid.pasid = pasid;
+	input->full_pasid.pasid_space_id = HV_PASID_SPACE_ID_DEFAULT;
+
+	status = hv_do_hypercall(HVCALL_FLUSH_PASID_ADDRESS_SPACE, input, NULL);
+	local_irq_restore(irq_flags);
+
+	BUG_ON(!hv_result_success(status));
+
+	return hv_result_to_errno(status);
+}
+
+static int hv_flush_pasid_address_list(unsigned long start, unsigned long end, ioasid_t pasid)
+{
+	int va_n;
+	u64 status;
+	unsigned long irq_flags;
+	struct hv_input_flush_pasid_address_list *input;
+
+	local_irq_save(irq_flags);
+	input = *this_cpu_ptr(hyperv_pcpu_input_arg);
+	memset(input, 0, sizeof(*input));
+
+	input->full_pasid.pasid = pasid;
+	input->full_pasid.pasid_space_id = HV_PASID_SPACE_ID_DEFAULT;
+	/*
+	 * Like hyperv_flush_tlb_multi(), we might want to optimize to flush
+	 * the entire address space if va_n exceeds the number of maximum pages
+	 * we can flush in 1 rep hypercall, if needed for performance
+	 */
+	va_n = hv_fill_gva_list(input->va_list, 0, start, end);
+
+	status = hv_do_rep_hypercall(HVCALL_FLUSH_PASID_ADDRESS_LIST, va_n, 0, input, NULL);
+	local_irq_restore(irq_flags);
+
+	BUG_ON(!hv_result_success(status));
+
+	return hv_result_to_errno(status);
+}
+
+static int hv_set_pasid_address_space(ioasid_t pasid, pgd_t *pgd)
+{
+	u64 status;
+	unsigned long irq_flags;
+	struct hv_input_set_pasid_address_space *input;
+
+	local_irq_save(irq_flags);
+	input = *this_cpu_ptr(hyperv_pcpu_input_arg);
+	memset(input, 0, sizeof(*input));
+
+	input->partition_id = HV_PARTITION_ID_SELF;
+	input->full_pasid.pasid = pasid;
+	input->full_pasid.pasid_space_id = HV_PASID_SPACE_ID_DEFAULT;
+#ifdef CONFIG_MITIGATION_PAGE_TABLE_ISOLATION
+	if (boot_cpu_has(X86_FEATURE_PTI) && pgd)
+		pgd = kernel_to_user_pgdp(pgd);
+#endif
+	if (pgd != NULL)
+		input->address_space.as_uint64 = virt_to_phys(pgd);
+	else
+		input->address_space.as_uint64 = 0;
+	input->address_space.x64.present = (pgd != NULL);
+
+	status = hv_do_hypercall(HVCALL_SET_PASID_ADDRESS_SPACE, input, NULL);
+	local_irq_restore(irq_flags);
+
+	if (!hv_result_success(status))
+		pr_err("%s: hypercall failed, status 0x%llx\n", __func__, status);
+
+	return hv_result_to_errno(status);
+}
+
+static int hv_enable_this_pasid(struct pci_dev *pdev, ioasid_t pasid)
+{
+	int ret;
+	u64 status;
+	u32 prefix;
+	unsigned long irq_flags;
+	struct hv_input_enable_pasid *input;
+
+	ret = hv_pci_lookup_dev_id(pci_domain_nr(pdev->bus), &prefix);
+	if (ret)
+		return ret;
+
+	local_irq_save(irq_flags);
+	input = *this_cpu_ptr(hyperv_pcpu_input_arg);
+	memset(input, 0, sizeof(*input));
+
+	input->partition_id = HV_PARTITION_ID_SELF;
+	input->pasid = pasid;
+	input->logical_device_id = (u64)prefix | PCI_FUNC(pdev->devfn);
+
+	status = hv_do_hypercall(HVCALL_ENABLE_PASID, input, NULL);
+	local_irq_restore(irq_flags);
+
+	if (!hv_result_success(status))
+		pr_err("%s: hypercall failed, status 0x%llx\n", __func__, status);
+
+	return hv_result_to_errno(status);
+}
+
+static int hv_disable_this_pasid(struct pci_dev *pdev, ioasid_t pasid)
+{
+	int ret;
+	u64 status;
+	u32 prefix;
+	unsigned long irq_flags;
+	struct hv_input_disable_pasid *input;
+
+	ret = hv_pci_lookup_dev_id(pci_domain_nr(pdev->bus), &prefix);
+	if (ret)
+		return ret;
+
+	local_irq_save(irq_flags);
+	input = *this_cpu_ptr(hyperv_pcpu_input_arg);
+	memset(input, 0, sizeof(*input));
+
+	input->partition_id = HV_PARTITION_ID_SELF;
+	input->pasid = pasid;
+	input->logical_device_id = (u64)prefix | PCI_FUNC(pdev->devfn);
+
+	status = hv_do_hypercall(HVCALL_DISABLE_PASID, input, NULL);
+	local_irq_restore(irq_flags);
+
+	if (!hv_result_success(status))
+		pr_err("%s: hypercall failed, status 0x%llx\n", __func__, status);
+
+	return hv_result_to_errno(status);
+}
+
+int hv_remove_dev_pasid(struct pci_dev *pdev, ioasid_t pasid)
+{
+	hv_flush_pasid_address_space(pasid);
+
+	return hv_disable_this_pasid(pdev, pasid);
+}
+
+static int hv_iommu_set_dev_pasid(struct iommu_domain *domain, struct device *dev,
+			ioasid_t pasid, struct iommu_domain *old)
+{
+	if (!dev_is_pci(dev))
+		return -EINVAL;
+
+	int ret;
+	struct pasid_dev_data *pasid_dev_data;
+	struct pci_dev *pdev = to_pci_dev(dev);
+	struct hv_iommu_domain *hv_domain = to_hv_iommu_domain(domain);
+
+	if (old) {
+		ret = hv_remove_dev_pasid(pdev, pasid);
+		if (ret)
+			return ret;
+	}
+
+	ret = hv_set_pasid_address_space(pasid, domain->mm->pgd);
+	if (ret)
+		return ret;
+
+	ret = hv_enable_this_pasid(pdev, pasid);
+	if (ret)
+		goto remove_pasid;
+
+	pasid_dev_data = kzalloc_obj(*pasid_dev_data);
+	if (!pasid_dev_data) {
+		ret = -ENOMEM;
+		goto remove_pasid;
+	}
+
+	pasid_dev_data->pasid = pasid;
+	pasid_dev_data->dev = dev;
+	list_add(&pasid_dev_data->list, &hv_domain->pasid_dev_list);
+
+	return 0;
+
+remove_pasid:
+	hv_remove_dev_pasid(pdev, pasid);
+	return ret;
+}
+
+static int hv_create_pasid_space(struct hv_iommu_dev *hv_iommu)
+{
+	u64 status;
+	unsigned long irq_flags;
+	struct hv_input_create_pasid_space *input;
+
+	raw_spin_lock_irqsave(&hv_iommu->pasid_space_lock, irq_flags);
+	if (hv_iommu->pasid_space_allocated) {
+		raw_spin_unlock_irqrestore(&hv_iommu->pasid_space_lock, irq_flags);
+		return 0;
+	}
+
+	input = *this_cpu_ptr(hyperv_pcpu_input_arg);
+	memset(input, 0, sizeof(*input));
+
+	input->partition_id = HV_PARTITION_ID_SELF;
+	input->pasid_space_id = HV_PASID_SPACE_ID_DEFAULT;
+	input->pasid_count = 1UL << hv_iommu->max_pasid_width;
+
+	if (hv_iommu_5lvl_supported(hv_iommu->cap))
+		input->flags |= HV_PASID_SPACE_LA57;
+
+	status = hv_do_hypercall(HVCALL_CREATE_PASID_SPACE, input, NULL);
+	if (hv_result_success(status))
+		hv_iommu->pasid_space_allocated = true;
+	else
+		pr_err("Failed to create pasid space: 0x%llx\n", status);
+
+	raw_spin_unlock_irqrestore(&hv_iommu->pasid_space_lock, irq_flags);
+
+	return hv_result_to_errno(status);
+}
+
+static int hv_delete_pasid_space(struct hv_iommu_dev *hv_iommu)
+{
+	u64 status;
+	unsigned long irq_flags;
+	struct hv_input_delete_pasid_space *input;
+
+	raw_spin_lock_irqsave(&hv_iommu->pasid_space_lock, irq_flags);
+
+	input = *this_cpu_ptr(hyperv_pcpu_input_arg);
+	memset(input, 0, sizeof(*input));
+
+	input->partition_id = HV_PARTITION_ID_SELF;
+	input->pasid_space_id = HV_PASID_SPACE_ID_DEFAULT;
+
+	status = hv_do_hypercall(HVCALL_DELETE_PASID_SPACE, input, NULL);
+	if (hv_result_success(status))
+		hv_iommu->pasid_space_allocated = false;
+	else
+		pr_err("Failed to delete pasid space: 0x%llx\n", status);
+
+	raw_spin_unlock_irqrestore(&hv_iommu->pasid_space_lock, irq_flags);
+
+	return hv_result_to_errno(status);
+}
+
+static int hv_attach_to_pasid_space(struct pci_dev *pdev)
+{
+	int ret;
+	u64 status;
+	u32 prefix;
+	unsigned long irq_flags;
+	struct hv_input_attach_pasid_space *input;
+
+	ret = hv_pci_lookup_dev_id(pci_domain_nr(pdev->bus), &prefix);
+	if (ret)
+		return ret;
+
+	local_irq_save(irq_flags);
+	input = *this_cpu_ptr(hyperv_pcpu_input_arg);
+	memset(input, 0, sizeof(*input));
+
+	input->partition_id = HV_PARTITION_ID_SELF;
+	input->logical_device_id = (u64)prefix | PCI_FUNC(pdev->devfn);
+	input->pasid_space_id = HV_PASID_SPACE_ID_DEFAULT;
+
+	status = hv_do_hypercall(HVCALL_ATTACH_PASID_SPACE, input, NULL);
+	local_irq_restore(irq_flags);
+
+	if (!hv_result_success(status))
+		pr_err("%s: hypercall failed, status 0x%llx\n", __func__, status);
+
+	return hv_result_to_errno(status);
+}
+
+static int hv_detach_from_pasid_space(struct pci_dev *pdev)
+{
+	int ret;
+	u64 status;
+	u32 prefix;
+	unsigned long irq_flags;
+	struct hv_input_detach_pasid_space *input;
+
+	ret = hv_pci_lookup_dev_id(pci_domain_nr(pdev->bus), &prefix);
+	if (ret)
+		return ret;
+
+	local_irq_save(irq_flags);
+	input = *this_cpu_ptr(hyperv_pcpu_input_arg);
+	memset(input, 0, sizeof(*input));
+
+	input->partition_id = HV_PARTITION_ID_SELF;
+	input->logical_device_id = (u64)prefix | PCI_FUNC(pdev->devfn);
+
+	status = hv_do_hypercall(HVCALL_DETACH_PASID_SPACE, input, NULL);
+	local_irq_restore(irq_flags);
+
+	if (!hv_result_success(status))
+		pr_err("%s: hypercall failed, status 0x%llx\n", __func__, status);
+
+	return hv_result_to_errno(status);
+}
+
+int hv_disable_pasid(struct pci_dev *pdev)
+{
+	if (!pdev->pasid_enabled)
+		return 0;
+
+	pci_disable_pasid(pdev);
+
+	return hv_detach_from_pasid_space(pdev);
+}
+
+int hv_enable_pasid(struct pci_dev *pdev)
+{
+	int ret, features, num_pasids;
+
+	features = pci_pasid_features(pdev);
+	if (features < 0) {
+		/* No pasid features for this device */
+		return 0;
+	}
+
+	num_pasids = pci_max_pasids(pdev);
+	if (num_pasids <= 0)
+		return num_pasids;
+
+	ret = pci_enable_pasid(pdev, features);
+	if (ret) {
+		dev_err(&pdev->dev, "Failed to enable PASID\n");
+		return ret;
+	}
+
+	return hv_attach_to_pasid_space(pdev);
+}
+
+static void hv_iommu_mm_arch_invalidate_secondary_tlbs(struct mmu_notifier *mn,
+						struct mm_struct *mm,
+						unsigned long start,
+						unsigned long end)
+{
+	ioasid_t pasid = mm->iommu_mm->pasid;
+
+	if (start == 0 && end == ULONG_MAX) {
+		hv_flush_pasid_address_space(pasid);
+		return;
+	}
+
+	/*
+	 * The mm_types defines vm_end as the first byte after the end address,
+	 * different from IOMMU subsystem using the last address of an address
+	 * range. So do a simple translation here by calculating size correctly.
+	 */
+	hv_flush_pasid_address_list(start, end - 1, pasid);
+}
+
+#define for_each_hvdom_dev_safe(dev_data, next, hv_domain) \
+	list_for_each_entry_safe((dev_data), (next), &hv_domain->pasid_dev_list, list)
+
+static void hv_iommu_mm_release(struct mmu_notifier *mn, struct mm_struct *mm)
+{
+	ioasid_t pasid = mm->iommu_mm->pasid;
+	struct pasid_dev_data *pasid_dev_data, *next;
+	struct hv_iommu_domain *hv_domain =
+		container_of(mn, struct hv_iommu_domain, mmu_notifier);
+
+	hv_flush_pasid_address_space(pasid);
+
+	for_each_hvdom_dev_safe(pasid_dev_data, next, hv_domain)
+		hv_disable_this_pasid(to_pci_dev(pasid_dev_data->dev), pasid);
+}
+
+static const struct mmu_notifier_ops hv_iommu_mmu_notifier_ops = {
+	.arch_invalidate_secondary_tlbs	= hv_iommu_mm_arch_invalidate_secondary_tlbs,
+	.release			= hv_iommu_mm_release,
+};
+
+static void hv_iommu_sva_domain_free(struct iommu_domain *domain)
+{
+	struct hv_iommu_domain *hv_domain = to_hv_iommu_domain(domain);
+
+	if (hv_domain->mmu_notifier.ops)
+		mmu_notifier_unregister(&hv_domain->mmu_notifier, domain->mm);
+}
+
+static const struct iommu_domain_ops hv_sva_domain_ops = {
+	.set_dev_pasid	= hv_iommu_set_dev_pasid,
+	.free		= hv_iommu_sva_domain_free,
+};
+
+struct iommu_domain *hv_iommu_domain_alloc_sva(struct device *dev,
+						 struct mm_struct *mm)
+{
+	int ret;
+	struct hv_iommu_domain *hv_domain;
+
+	hv_domain = kzalloc_obj(*hv_domain);
+	if (!hv_domain)
+		return ERR_PTR(-ENOMEM);
+
+	hv_domain->domain.ops = &hv_sva_domain_ops;
+	hv_domain->hv_iommu = hv_iommu_device;
+	hv_domain->mmu_notifier.ops = &hv_iommu_mmu_notifier_ops;
+	INIT_LIST_HEAD(&hv_domain->pasid_dev_list);
+
+	ret = mmu_notifier_register(&hv_domain->mmu_notifier, mm);
+	if (ret)
+		goto out_free;
+
+	return &hv_domain->domain;
+
+out_free:
+	kfree(hv_domain);
+	return ERR_PTR(ret);
+}
+
+int __init hv_init_sva(struct hv_iommu_dev *hv_iommu)
+{
+	if (!hv_iommu_pasid_supported(hv_iommu->cap))
+		return 0;
+
+	return hv_create_pasid_space(hv_iommu);
+}
+
+int __init hv_deinit_sva(struct hv_iommu_dev *hv_iommu)
+{
+	if (!hv_iommu_pasid_supported(hv_iommu->cap))
+		return 0;
+
+	return hv_delete_pasid_space(hv_iommu);
+}
+
diff --git a/drivers/iommu/hyperv/hv-iommu-guest.c b/drivers/iommu/hyperv/hv-iommu-guest.c
index 876a22f21f1ee..b994fae8b045f 100644
--- a/drivers/iommu/hyperv/hv-iommu-guest.c
+++ b/drivers/iommu/hyperv/hv-iommu-guest.c
@@ -21,8 +21,9 @@
 
 #include "iommu.h"
 #include "../iommu-pages.h"
+#include "sva.h"
 
-static struct hv_iommu_dev *hv_iommu_device;
+struct hv_iommu_dev *hv_iommu_device;
 
 /*
  * Identity and blocking domains are static singletons: identity is a 1:1
@@ -49,26 +50,6 @@ static struct hv_iommu_domain hv_blocking_domain = {
 	},
 };
 
-static inline bool hv_iommu_present(u64 cap)
-{
-	return cap & HV_IOMMU_CAP_PRESENT;
-}
-
-static inline bool hv_iommu_s1_domain_supported(u64 cap)
-{
-	return cap & HV_IOMMU_CAP_S1;
-}
-
-static inline bool hv_iommu_5lvl_supported(u64 cap)
-{
-	return cap & HV_IOMMU_CAP_S1_5LVL;
-}
-
-static inline bool hv_iommu_ats_supported(u64 cap)
-{
-	return cap & HV_IOMMU_CAP_ATS;
-}
-
 static int hv_create_device_domain(struct hv_iommu_domain *hv_domain)
 {
 	int ret;
@@ -324,6 +305,8 @@ static struct iommu_device *hv_iommu_probe_device(struct device *dev)
 	if (ret || !(property.device_iommu & HV_DEVICE_IOMMU_ENABLED))
 		return ERR_PTR(-ENODEV);
 
+	hv_enable_pasid(to_pci_dev(dev));
+
 	return &hv_iommu_device->iommu;
 }
 
@@ -359,12 +342,16 @@ static int __init hv_initialize_static_domains(void)
 	if (ret)
 		return ret;
 
+	INIT_LIST_HEAD(&hv_identity_domain.pasid_dev_list);
+
 	/* Default stage-1 blocked domain */
 	ret = hv_create_configure_device_domain(&hv_blocking_domain,
 						&blocked_settings);
 	if (ret)
 		goto delete_identity_domain;
 
+	INIT_LIST_HEAD(&hv_blocking_domain.pasid_dev_list);
+
 	return 0;
 
 delete_identity_domain:
@@ -474,12 +461,19 @@ static void hv_iommu_paging_domain_free(struct iommu_domain *domain)
 	kfree(hv_domain);
 }
 
+static int hv_blocking_set_dev_pasid(struct iommu_domain *domain, struct device *dev,
+			ioasid_t pasid, struct iommu_domain *old)
+{
+	return hv_remove_dev_pasid(to_pci_dev(dev), pasid);
+}
+
 static const struct iommu_domain_ops hv_iommu_identity_domain_ops = {
 	.attach_dev	= hv_iommu_attach_dev,
 };
 
 static const struct iommu_domain_ops hv_iommu_blocking_domain_ops = {
 	.attach_dev	= hv_iommu_blocking_attach_dev,
+	.set_dev_pasid	= hv_blocking_set_dev_pasid,
 };
 
 static const struct iommu_domain_ops hv_iommu_paging_domain_ops = {
@@ -507,6 +501,7 @@ static struct iommu_domain *hv_iommu_domain_alloc_paging(struct device *dev)
 		return ERR_PTR(-ENOMEM);
 
 	hv_domain->pt_iommu.nid = dev_to_node(dev);
+	INIT_LIST_HEAD(&hv_domain->pasid_dev_list);
 
 	cfg.common.hw_max_vasz_lg2 = hv_iommu_device->max_iova_width;
 	cfg.common.hw_max_oasz_lg2 = 52;
@@ -547,6 +542,7 @@ static struct iommu_domain *hv_iommu_domain_alloc_paging(struct device *dev)
 static struct iommu_ops hv_iommu_ops = {
 	.capable		  = hv_iommu_capable,
 	.domain_alloc_paging	  = hv_iommu_domain_alloc_paging,
+	.domain_alloc_sva	  = hv_iommu_domain_alloc_sva,
 	.probe_device		  = hv_iommu_probe_device,
 	.device_group		  = hv_iommu_device_group,
 	.get_resv_regions	  = hv_iommu_get_resv_regions,
@@ -586,9 +582,11 @@ hv_init_iommu_device(struct hv_iommu_dev *hv_iommu,
 		     struct hv_output_get_iommu_capabilities *hv_iommu_cap)
 {
 	ida_init(&hv_iommu->domain_ids);
+	raw_spin_lock_init(&hv_iommu->pasid_space_lock);
 
 	hv_iommu->cap = hv_iommu_cap->iommu_cap;
 	hv_iommu->max_iova_width = hv_iommu_cap->max_iova_width;
+	hv_iommu->max_pasid_width = hv_iommu_cap->max_pasid_width;
 	if (!hv_iommu_5lvl_supported(hv_iommu->cap) &&
 	    hv_iommu->max_iova_width > 48) {
 		pr_info("5-level paging not supported, limiting iova width to 48.\n");
@@ -598,6 +596,7 @@ hv_init_iommu_device(struct hv_iommu_dev *hv_iommu,
 	hv_iommu->first_domain = HV_DEVICE_DOMAIN_ID_DEFAULT + 1;
 	hv_iommu->last_domain = HV_DEVICE_DOMAIN_ID_NULL - 1;
 	hv_iommu->pgsize_bitmap = hv_iommu_cap->pgsize_bitmap;
+	hv_iommu->iommu.max_pasids = 1UL << hv_iommu_cap->max_pasid_width;
 	hv_iommu_device = hv_iommu;
 }
 
@@ -655,10 +654,16 @@ int __init hv_iommu_init(void)
 	if (ret)
 		goto err_free;
 
+	ret = hv_init_sva(hv_iommu);
+	if (ret) {
+		pr_err("init sva failed: %d\n", ret);
+		goto err_delete_static_domains;
+	}
+
 	ret = iommu_device_sysfs_add(&hv_iommu->iommu, NULL, NULL, "%s", "hv-iommu");
 	if (ret) {
 		pr_err("iommu_device_sysfs_add failed: %d\n", ret);
-		goto err_delete_static_domains;
+		goto err_deinit_sva;
 	}
 
 	ret = iommu_device_register(&hv_iommu->iommu, &hv_iommu_ops, NULL);
@@ -667,12 +672,15 @@ int __init hv_iommu_init(void)
 		goto err_sysfs_remove;
 	}
 
-	pr_info("initialized: %u-bit IOVA aperture, page-size bitmap %#llx\n",
-		hv_iommu->max_iova_width, hv_iommu->pgsize_bitmap);
+	pr_info("initialized: %u-bit IOVA, %u-bit PASIDs, pgsz bitmap %#llx\n",
+		hv_iommu->max_iova_width, hv_iommu->max_pasid_width,
+		hv_iommu->pgsize_bitmap);
 	return 0;
 
 err_sysfs_remove:
 	iommu_device_sysfs_remove(&hv_iommu->iommu);
+err_deinit_sva:
+	hv_deinit_sva(hv_iommu);
 err_delete_static_domains:
 	hv_delete_device_domain(&hv_blocking_domain);
 	hv_delete_device_domain(&hv_identity_domain);
diff --git a/drivers/iommu/hyperv/iommu.h b/drivers/iommu/hyperv/iommu.h
index c412dc1fd037c..4791925e918aa 100644
--- a/drivers/iommu/hyperv/iommu.h
+++ b/drivers/iommu/hyperv/iommu.h
@@ -22,6 +22,9 @@ struct hv_iommu_dev {
 
 	u64 first_domain;
 	u64 last_domain;
+
+	raw_spinlock_t pasid_space_lock;
+	bool pasid_space_allocated; /* protected by pasid_space_lock */
 };
 
 struct hv_iommu_domain {
@@ -33,6 +36,11 @@ struct hv_iommu_domain {
 	struct hv_iommu_dev *hv_iommu;
 	struct hv_input_device_domain device_domain;
 	u64		pgsize_bitmap;
+
+	/* SVA domains */
+	struct mmu_notifier mmu_notifier;
+	/* List of PASID-capable devices in this domain */
+	struct list_head pasid_dev_list;
 };
 
 PT_IOMMU_CHECK_DOMAIN(struct hv_iommu_domain, pt_iommu, domain);
@@ -41,4 +49,29 @@ PT_IOMMU_CHECK_DOMAIN(struct hv_iommu_domain, pt_iommu_x86_64.iommu, domain);
 #define to_hv_iommu_domain(d) \
 	container_of(d, struct hv_iommu_domain, domain)
 
+static inline bool hv_iommu_present(u64 cap)
+{
+	return cap & HV_IOMMU_CAP_PRESENT;
+}
+
+static inline bool hv_iommu_s1_domain_supported(u64 cap)
+{
+	return cap & HV_IOMMU_CAP_S1;
+}
+
+static inline bool hv_iommu_5lvl_supported(u64 cap)
+{
+	return cap & HV_IOMMU_CAP_S1_5LVL;
+}
+
+static inline bool hv_iommu_ats_supported(u64 cap)
+{
+	return cap & HV_IOMMU_CAP_ATS;
+}
+
+static inline bool hv_iommu_pasid_supported(u64 cap)
+{
+	return cap & HV_IOMMU_CAP_PASID;
+}
+
 #endif /* _HYPERV_IOMMU_H */
diff --git a/drivers/iommu/hyperv/sva.h b/drivers/iommu/hyperv/sva.h
new file mode 100644
index 0000000000000..88522c383b41c
--- /dev/null
+++ b/drivers/iommu/hyperv/sva.h
@@ -0,0 +1,29 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+
+/*
+ * Hyper-V IOMMU driver.
+ *
+ * Copyright (C) 2026, Microsoft Corp.
+ *
+ */
+
+#ifndef _HYPERV_SVA_H
+#define _HYPERV_SVA_H
+
+extern struct hv_iommu_dev *hv_iommu_device;
+
+/* Track dev<->pasid association for SVA domains */
+struct pasid_dev_data {
+	ioasid_t pasid;
+	struct device *dev;
+	struct list_head list; /* For domain->pasid_dev_list */
+};
+
+int __init hv_init_sva(struct hv_iommu_dev *hv_iommu);
+int __init hv_deinit_sva(struct hv_iommu_dev *hv_iommu);
+int hv_disable_pasid(struct pci_dev *pdev);
+int hv_enable_pasid(struct pci_dev *pdev);
+struct iommu_domain *hv_iommu_domain_alloc_sva(struct device *dev,
+						 struct mm_struct *mm);
+int hv_remove_dev_pasid(struct pci_dev *pdev, ioasid_t pasid);
+#endif /* _HYPERV_SVA_H */

-- 
2.53.0

