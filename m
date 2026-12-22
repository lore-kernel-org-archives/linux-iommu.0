Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906350;
	b=DzSOZ7IZUvytBAepdZkGXMquN7M8VfGSo1e1N7aLZjlRFtZB0UZPSSrAJTUBol31pK5l
	 kJUGFIALSf7Z7V+qTvrrWvcPyL9a6UAXpkruwDlvpZXDdMpCnhh9b7vBm0XWgaNFfCGOS
	 8ch6qeJKhAXe3aWQ3D8AbRLm7FMepfDMTF3aTGUT1AVnqaWBWSpWw8pwkcgPe0sDJKeoR
	 wzAy3ZNXLrybRf+mKuMtGt+o/osBfxCsX2zfdix6meIZZ5fvTuxJCblM1lnc4Dd8zxYHA
	 8ViF4rhRcIV/94QGV8jWGDFgjG5w6Y33KS/ZRGcvrXaX0/k1OSSfbpR4EgfG8gwLKAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906350;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WvehXAEqBGZn0TpXGF5eGAX8ww2TolDC8frC/QJc7X8=;
	b=vTz5ghNgpI83BgtHttkCv8dwLVsc+eaTBTiIDDnoD5ndHULTx40bvx/BmZahAHI2wRzI
	 Zs+JS9uL3wbUt0tB4hRLkPrbsU+lRZhIm7ASP0Mw9IWB6C6xjPv9/O78CX+O2ybs8ek0F
	 8BNPkrd2kgeMNsLAM7SQu29BygsSERWo+PqVC4mxWTj7mZbCo66c4aNGDk/acfNzoqTa5
	 CNHGf0czvK0aeOouo8YRcfqZhQjWoXeE1cak0xAiH64v8qYMUcZitdOTUySmlDUNpcikW
	 xtDq0oW/40rOlQw/0IpZcw6xX/U4wWByccUsWXn7bHUGJ7gKHOuxzZ54npZnsNEE4+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=HhmePgVI;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1FF606A31A;
	Tue, 22 Dec 2026 02:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E1FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=HhmePgVI
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797906347; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=WvehXAEqBGZn0TpXGF5eGAX8ww2TolDC8frC/QJc7X8=;
	b=HhmePgVIwpN2oislsC/3M1rvp9Hslha1lnpxjEQffKilqqmgutKZg/ccJ9XYCBaeEJdWjhlo8ocTo6AaJE+0FLYVUbOe8macSz8GhcBXj+heI6MWYNgJqCOuO0tnFPFSK7n+7ri0Ng8tjMaaLluFXCYYjgWGYnqY2gIHxJvBtKQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=19;SR=0;TI=SMTPD_---0XI0dMi0_1797906343;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XI0dMi0_1797906343 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 10:25:45 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: linux-pci@vger.kernel.org,
	iommu@lists.linux.dev
Cc: bhelgaas@google.com,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	nicolinc@nvidia.com,
	kevin.tian@intel.com,
	jgg@ziepe.ca,
	peterz@infradead.org,
	mingo@redhat.com,
	boqun@kernel.org,
	longman@redhat.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v2 2/2] PCI: Add KUnit tests for slot and bus reset IOMMU handling
Date: Tue, 22 Dec 2026 10:25:24 +0800
Message-ID: <18b762669bd5f6c664b130426678a5b489f1e18d.1797906038.git.jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797906038.git.jiangtianfeng@linux.alibaba.com>
References: <20261221010351.2458971-1-jiangtianfeng@linux.alibaba.com> <cover.1797906038.git.jiangtianfeng@linux.alibaba.com>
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

Add in-build-tree tests for the PCI reset helpers that are otherwise
inaccessible to external test modules. Cover reset topology validation,
virtual-bus and VF rejection, multi-slot prechecks, configuration
restoration before IOMMU recovery and driver callbacks, forward
preparation through subordinate buses, and failure unwinding at the
first, intermediate and final devices.

Exercise the public pci_reset_bus() slot and bus paths with initialized
device locks. Check the complete operation order, two slot probes but
only one physical reset, no physical reset after preparation failure,
restoration after physical reset failure, and rejection of a PF with
enabled VFs before any physical reset. Test both callers that acquire
the rescan/remove lock and callers that already hold it.

Add a deterministic pciehp lock-order test. A worker holds the
rescan/remove lock and can acquire reset_lock for writing only if the
real helper releases its read lock before waiting for rescan/remove.
Timeouts bound failure paths without converting a deadlock into a pass.

Use static stubs only for device save, IOMMU, configuration restore,
secondary-bus reset and bridge wait boundaries. The PCI public entry,
topology traversal, locking and recovery functions under test remain
the production implementations.

Qoder assisted with the test design and implementation. The human
submitter is responsible for reviewing and signing the change.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/iommu/iommu.c            |   5 +
 drivers/pci/Kconfig              |  10 +
 drivers/pci/hotplug/pciehp_pci.c | 102 ++++++
 drivers/pci/pci.c                |  14 +
 drivers/pci/pci_kunit_test.c     | 528 +++++++++++++++++++++++++++++++
 5 files changed, 659 insertions(+)
 create mode 100644 drivers/pci/pci_kunit_test.c

diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
index b486b8bbd1fc..f542a57adb0f 100644
--- a/drivers/iommu/iommu.c
+++ b/drivers/iommu/iommu.c
@@ -35,6 +35,7 @@
 #include <linux/msi.h>
 #include <uapi/linux/iommufd.h>
 #include <linux/generic_pt/iommu.h>
+#include <kunit/static_stub.h>
 
 #include "dma-iommu.h"
 #include "iommu-priv.h"
@@ -4039,6 +4040,8 @@ int pci_dev_reset_iommu_prepare(struct pci_dev *pdev)
 	void *entry;
 	int ret;
 
+	KUNIT_STATIC_STUB_REDIRECT(pci_dev_reset_iommu_prepare, pdev);
+
 	if (!pci_ats_supported(pdev) || !dev_has_iommu(&pdev->dev))
 		return 0;
 
@@ -4150,6 +4153,8 @@ void pci_dev_reset_iommu_done(struct pci_dev *pdev)
 	unsigned long pasid;
 	void *entry;
 
+	KUNIT_STATIC_STUB_REDIRECT(pci_dev_reset_iommu_done, pdev);
+
 	if (!pci_ats_supported(pdev) || !dev_has_iommu(&pdev->dev))
 		return;
 
diff --git a/drivers/pci/Kconfig b/drivers/pci/Kconfig
index 0c7408509ba2..2429f3f9c87c 100644
--- a/drivers/pci/Kconfig
+++ b/drivers/pci/Kconfig
@@ -271,6 +271,16 @@ config VGA_ARB_MAX_GPUS
 	  Reserves space in the kernel to maintain resource locking for
 	  multiple GPUS.  The overhead for each GPU is very small.
 
+config PCI_KUNIT_TEST
+	bool "PCI core KUnit tests" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y && IOMMU_API
+	default KUNIT_ALL_TESTS
+	help
+	  Build unit tests for PCI core reset handling. The tests cover IOMMU
+	  preparation and cleanup for slot and bus resets, including error
+	  unwinding and subordinate buses. The tests run during boot when enabled.
+	  Say N unless developing the PCI core.
+
 source "drivers/pci/hotplug/Kconfig"
 source "drivers/pci/controller/Kconfig"
 source "drivers/pci/endpoint/Kconfig"
diff --git a/drivers/pci/hotplug/pciehp_pci.c b/drivers/pci/hotplug/pciehp_pci.c
index 9f42cb219150..29d5d8845ef3 100644
--- a/drivers/pci/hotplug/pciehp_pci.c
+++ b/drivers/pci/hotplug/pciehp_pci.c
@@ -147,3 +147,105 @@ void pciehp_unconfigure_device(struct controller *ctrl, bool presence)
 
 	pci_unlock_rescan_remove();
 }
+
+#ifdef CONFIG_PCI_KUNIT_TEST
+#include <kunit/test.h>
+#include <linux/completion.h>
+#include <linux/jiffies.h>
+#include <linux/kthread.h>
+
+struct pciehp_test_lock_ctx {
+	struct controller ctrl;
+	struct completion rescan_held;
+	bool rescan_acquired;
+	bool initial_write_acquired;
+	bool write_acquired;
+};
+
+static int pciehp_test_lock_worker(void *data)
+{
+	struct pciehp_test_lock_ctx *ctx = data;
+	unsigned long deadline = jiffies + HZ;
+
+	while (!mutex_trylock(&pci_rescan_remove_lock)) {
+		if (kthread_should_stop() || time_after_eq(jiffies, deadline)) {
+			complete(&ctx->rescan_held);
+			return 0;
+		}
+		cond_resched();
+	}
+	ctx->rescan_acquired = true;
+	if (down_write_trylock(&ctx->ctrl.reset_lock)) {
+		ctx->initial_write_acquired = true;
+		up_write(&ctx->ctrl.reset_lock);
+		complete(&ctx->rescan_held);
+		goto out;
+	}
+
+	complete(&ctx->rescan_held);
+	deadline = jiffies + HZ;
+	while (time_before(jiffies, deadline) && !kthread_should_stop()) {
+		if (down_write_trylock(&ctx->ctrl.reset_lock)) {
+			ctx->write_acquired = true;
+			up_write(&ctx->ctrl.reset_lock);
+			break;
+		}
+		cond_resched();
+	}
+out:
+	pci_unlock_rescan_remove();
+	return 0;
+}
+
+static void pciehp_test_reset_lock_order(struct kunit *test)
+{
+	struct pciehp_test_lock_ctx ctx = {};
+	struct task_struct *worker;
+
+	init_rwsem(&ctx.ctrl.reset_lock);
+	init_completion(&ctx.rescan_held);
+	down_read(&ctx.ctrl.reset_lock);
+	worker = kthread_run(pciehp_test_lock_worker, &ctx,
+			     "pciehp-lock-test");
+	if (IS_ERR(worker)) {
+		up_read(&ctx.ctrl.reset_lock);
+		KUNIT_FAIL(test, "failed to start lock test worker");
+		return;
+	}
+
+	if (!wait_for_completion_timeout(&ctx.rescan_held, HZ)) {
+		up_read(&ctx.ctrl.reset_lock);
+		kthread_stop(worker);
+		KUNIT_FAIL(test, "worker did not acquire rescan/remove lock");
+		return;
+	}
+	if (!ctx.rescan_acquired) {
+		up_read(&ctx.ctrl.reset_lock);
+		kthread_stop(worker);
+		KUNIT_FAIL(test, "timed out acquiring rescan/remove lock");
+		return;
+	}
+
+	pciehp_lock_rescan_remove(&ctx.ctrl);
+	kthread_stop(worker);
+	KUNIT_EXPECT_FALSE(test, ctx.initial_write_acquired);
+	KUNIT_EXPECT_TRUE(test, ctx.write_acquired);
+	KUNIT_EXPECT_TRUE(test, mutex_get_owner(&pci_rescan_remove_lock) ==
+			  (unsigned long)current);
+	KUNIT_EXPECT_TRUE(test, rwsem_is_locked(&ctx.ctrl.reset_lock));
+	pci_unlock_rescan_remove();
+	up_read(&ctx.ctrl.reset_lock);
+}
+
+static struct kunit_case pciehp_test_cases[] = {
+	KUNIT_CASE(pciehp_test_reset_lock_order),
+	{}
+};
+
+static struct kunit_suite pciehp_test_suite = {
+	.name = "pciehp_reset_lock_order",
+	.test_cases = pciehp_test_cases,
+};
+
+kunit_test_suite(pciehp_test_suite);
+#endif
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index f376e4eab66e..530b95d04d74 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -35,6 +35,7 @@
 #include <linux/aer.h>
 #include <linux/bitfield.h>
 #include <linux/suspend.h>
+#include <kunit/static_stub.h>
 #include "pci.h"
 
 DEFINE_MUTEX(pci_slot_mutex);
@@ -1883,6 +1884,8 @@ static void pci_restore_config_space(struct pci_dev *pdev)
  */
 void pci_restore_state(struct pci_dev *dev)
 {
+	KUNIT_STATIC_STUB_REDIRECT(pci_restore_state, dev);
+
 	pci_restore_pcie_state(dev);
 	pci_restore_pasid_state(dev);
 	pci_restore_pri_state(dev);
@@ -4808,6 +4811,9 @@ int pci_bridge_wait_for_secondary_bus(struct pci_dev *dev, char *reset_type)
 	struct pci_dev *child __free(pci_dev_put) = NULL;
 	int delay;
 
+	KUNIT_STATIC_STUB_REDIRECT(pci_bridge_wait_for_secondary_bus, dev,
+				   reset_type);
+
 	if (pci_dev_is_disconnected(dev))
 		return 0;
 
@@ -4948,6 +4954,8 @@ void __weak pcibios_reset_secondary_bus(struct pci_dev *dev)
  */
 int pci_bridge_secondary_bus_reset(struct pci_dev *dev)
 {
+	KUNIT_STATIC_STUB_REDIRECT(pci_bridge_secondary_bus_reset, dev);
+
 	if (!dev->block_cfg_access)
 		pci_warn_once(dev, "unlocked secondary bus reset via: %pS\n",
 			      __builtin_return_address(0));
@@ -5133,6 +5141,8 @@ EXPORT_SYMBOL_GPL(pci_dev_unlock);
 
 static void pci_dev_save_and_disable(struct pci_dev *dev)
 {
+	KUNIT_STATIC_STUB_REDIRECT(pci_dev_save_and_disable, dev);
+
 	const struct pci_error_handlers *err_handler =
 			dev->driver ? dev->driver->err_handler : NULL;
 
@@ -7064,3 +7074,7 @@ static int __init pci_realloc_setup_params(void)
 	return 0;
 }
 pure_initcall(pci_realloc_setup_params);
+
+#ifdef CONFIG_PCI_KUNIT_TEST
+#include "pci_kunit_test.c"
+#endif
diff --git a/drivers/pci/pci_kunit_test.c b/drivers/pci/pci_kunit_test.c
new file mode 100644
index 000000000000..da8f07bc21cd
--- /dev/null
+++ b/drivers/pci/pci_kunit_test.c
@@ -0,0 +1,528 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <kunit/test.h>
+#include <kunit/static_stub.h>
+
+#define RESET_EVENT(op, id) (((op) << 8) | (id))
+
+struct reset_test_fixture {
+	struct pci_bus bus[2];
+	struct pci_dev dev[6];
+	struct pci_dev upstream;
+	struct pci_slot slot[2];
+	struct hotplug_slot hotplug;
+	struct hotplug_slot_ops hotplug_ops;
+	struct pci_driver driver;
+	struct pci_error_handlers err_handler;
+	u16 events[96];
+	unsigned int nr_events;
+	unsigned int physical_resets;
+	unsigned int hotplug_probes;
+	int physical_rc;
+	int fail_id;
+};
+
+static void reset_test_record(char op, unsigned int id)
+{
+	struct reset_test_fixture *fx = kunit_get_current_test()->priv;
+
+	if (fx->nr_events < ARRAY_SIZE(fx->events))
+		fx->events[fx->nr_events++] = RESET_EVENT(op, id);
+}
+
+static int reset_test_prepare(struct pci_dev *pdev)
+{
+	struct reset_test_fixture *fx = kunit_get_current_test()->priv;
+	unsigned int id = pdev->devfn;
+
+	reset_test_record('P', id);
+	return id == fx->fail_id ? -EIO : 0;
+}
+
+static void reset_test_done(struct pci_dev *pdev)
+{
+	reset_test_record('I', pdev->devfn);
+}
+
+static void reset_test_save(struct pci_dev *pdev)
+{
+	device_lock_assert(&pdev->dev);
+	reset_test_record('S', pdev->devfn);
+}
+
+static void reset_test_restore(struct pci_dev *pdev)
+{
+	reset_test_record('R', pdev->devfn);
+}
+
+static int reset_test_hotplug_reset(struct hotplug_slot *slot, bool probe)
+{
+	struct reset_test_fixture *fx = kunit_get_current_test()->priv;
+
+	if (probe) {
+		fx->hotplug_probes++;
+		return 0;
+	}
+	fx->physical_resets++;
+	reset_test_record('H', 0);
+	return fx->physical_rc;
+}
+
+static int reset_test_physical_bus_reset(struct pci_dev *pdev)
+{
+	struct reset_test_fixture *fx = kunit_get_current_test()->priv;
+
+	fx->physical_resets++;
+	reset_test_record('B', pdev->devfn);
+	return fx->physical_rc;
+}
+
+static void reset_test_driver_done(struct pci_dev *pdev)
+{
+	reset_test_record('C', pdev->devfn);
+}
+
+static int reset_test_bridge_wait(struct pci_dev *dev, char *reset_type)
+{
+	return 0;
+}
+
+static int reset_test_init(struct kunit *test)
+{
+	struct reset_test_fixture *fx;
+	int i;
+
+	fx = kunit_kzalloc(test, sizeof(*fx), GFP_KERNEL);
+	if (!fx)
+		return -ENOMEM;
+	INIT_LIST_HEAD(&fx->bus[0].devices);
+	INIT_LIST_HEAD(&fx->bus[1].devices);
+	INIT_LIST_HEAD(&fx->bus[0].children);
+	INIT_LIST_HEAD(&fx->bus[1].children);
+	INIT_LIST_HEAD(&fx->bus[0].slots);
+	list_add_tail(&fx->slot[0].list, &fx->bus[0].slots);
+	list_add_tail(&fx->slot[1].list, &fx->bus[0].slots);
+	fx->slot[0].bus = &fx->bus[0];
+	fx->slot[0].hotplug = &fx->hotplug;
+	fx->slot[1].bus = &fx->bus[0];
+	for (i = 0; i < ARRAY_SIZE(fx->dev); i++) {
+		struct pci_bus *bus = i < 4 ? &fx->bus[0] : &fx->bus[1];
+
+		fx->dev[i].devfn = i;
+		fx->dev[i].bus = bus;
+		fx->dev[i].driver = &fx->driver;
+		mutex_init(&fx->dev[i].dev.mutex);
+		lockdep_set_novalidate_class(&fx->dev[i].dev.mutex);
+		list_add_tail(&fx->dev[i].bus_list, &bus->devices);
+	}
+	mutex_init(&fx->upstream.dev.mutex);
+	lockdep_set_novalidate_class(&fx->upstream.dev.mutex);
+	fx->upstream.subordinate = &fx->bus[0];
+	fx->bus[0].self = &fx->upstream;
+	fx->hotplug_ops.reset_slot = reset_test_hotplug_reset;
+	fx->hotplug.ops = &fx->hotplug_ops;
+	fx->dev[0].slot = &fx->slot[0];
+	fx->dev[1].slot = &fx->slot[1];
+	fx->dev[2].slot = &fx->slot[0];
+	fx->dev[3].slot = &fx->slot[0];
+	fx->dev[2].subordinate = &fx->bus[1];
+	fx->bus[1].self = &fx->dev[2];
+	fx->err_handler.reset_done = reset_test_driver_done;
+	fx->driver.err_handler = &fx->err_handler;
+	fx->fail_id = -1;
+	test->priv = fx;
+	return 0;
+}
+
+static void reset_test_activate_stubs(struct kunit *test)
+{
+	kunit_activate_static_stub(test, pci_dev_save_and_disable,
+				   reset_test_save);
+	kunit_activate_static_stub(test, pci_bridge_secondary_bus_reset,
+				   reset_test_physical_bus_reset);
+	kunit_activate_static_stub(test, pci_dev_reset_iommu_prepare,
+				   reset_test_prepare);
+	kunit_activate_static_stub(test, pci_dev_reset_iommu_done,
+				   reset_test_done);
+	kunit_activate_static_stub(test, pci_restore_state,
+				   reset_test_restore);
+	kunit_activate_static_stub(test, pci_bridge_wait_for_secondary_bus,
+				   reset_test_bridge_wait);
+}
+
+static void reset_test_deactivate_stubs(struct kunit *test)
+{
+	kunit_deactivate_static_stub(test, pci_dev_save_and_disable);
+	kunit_deactivate_static_stub(test, pci_bridge_secondary_bus_reset);
+	kunit_deactivate_static_stub(test, pci_dev_reset_iommu_prepare);
+	kunit_deactivate_static_stub(test, pci_dev_reset_iommu_done);
+	kunit_deactivate_static_stub(test, pci_restore_state);
+	kunit_deactivate_static_stub(test, pci_bridge_wait_for_secondary_bus);
+}
+
+static void reset_test_expect_events(struct kunit *test, const u16 *expected,
+				     unsigned int count)
+{
+	struct reset_test_fixture *fx = test->priv;
+	unsigned int i;
+
+	KUNIT_EXPECT_EQ(test, fx->nr_events, count);
+	for (i = 0; i < min(fx->nr_events, count); i++)
+		KUNIT_EXPECT_EQ(test, fx->events[i], expected[i]);
+}
+
+static bool reset_test_supported(struct reset_test_fixture *fx,
+				 struct pci_slot *slot)
+{
+	return pci_bus_reset_iommu_supported(&fx->bus[0], slot);
+}
+
+static int reset_test_call_prepare(struct reset_test_fixture *fx,
+				   struct pci_slot *slot, struct pci_dev **last)
+{
+	return pci_bus_reset_iommu_prepare(&fx->bus[0], slot, last);
+}
+
+static void reset_test_call_restore(struct reset_test_fixture *fx,
+				    struct pci_slot *slot, struct pci_dev *last)
+{
+	bool do_iommu = last;
+
+	pci_slot_restore_locked(slot, last, &do_iommu);
+}
+
+static void reset_test_call_restore_bus(struct reset_test_fixture *fx,
+					struct pci_dev *last)
+{
+	bool do_iommu = last;
+
+	pci_bus_restore_locked(&fx->bus[0], last, &do_iommu);
+}
+
+static void reset_test_supported_scope(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+
+	pci_lock_rescan_remove();
+	KUNIT_EXPECT_TRUE(test, reset_test_supported(fx, &fx->slot[0]));
+	fx->dev[1].is_virtfn = 1;
+	KUNIT_EXPECT_TRUE(test, reset_test_supported(fx, &fx->slot[0]));
+	KUNIT_EXPECT_FALSE(test, pci_bus_reset_iommu_supported(&fx->bus[0], NULL));
+	fx->dev[1].is_virtfn = 0;
+	fx->dev[0].is_virtfn = 1;
+	KUNIT_EXPECT_FALSE(test, reset_test_supported(fx, &fx->slot[0]));
+	fx->dev[0].is_virtfn = 0;
+#if IS_ENABLED(CONFIG_PCI_IOV) && IS_ENABLED(CONFIG_PCI_ATS)
+	fx->bus[1].self = NULL;
+	fx->dev[2].subordinate = NULL;
+	list_add_tail(&fx->bus[1].node, &fx->bus[0].children);
+	fx->dev[4].is_virtfn = 1;
+	fx->dev[4].physfn = &fx->dev[1];
+	KUNIT_EXPECT_TRUE(test, reset_test_supported(fx, &fx->slot[0]));
+	KUNIT_EXPECT_FALSE(test, pci_bridge_reset_iommu_supported(&fx->bus[0]));
+	KUNIT_EXPECT_FALSE(test, pci_bus_reset_iommu_supported(&fx->bus[0], NULL));
+	fx->dev[4].physfn = &fx->dev[0];
+	KUNIT_EXPECT_FALSE(test, reset_test_supported(fx, &fx->slot[0]));
+	fx->dev[4].is_virtfn = 0;
+	fx->dev[4].physfn = NULL;
+	list_del_init(&fx->bus[1].node);
+#endif
+	fx->dev[2].subordinate = &fx->bus[1];
+	fx->bus[1].self = &fx->dev[2];
+	list_add_tail(&fx->bus[1].node, &fx->bus[0].children);
+	KUNIT_EXPECT_TRUE(test, reset_test_supported(fx, &fx->slot[0]));
+	pci_unlock_rescan_remove();
+}
+
+static void reset_test_reentrant_lock(struct kunit *test)
+{
+	static const u16 expected[] = {
+		RESET_EVENT('S', 0), RESET_EVENT('S', 2),
+		RESET_EVENT('S', 4), RESET_EVENT('S', 5),
+		RESET_EVENT('S', 3),
+		RESET_EVENT('P', 0), RESET_EVENT('P', 2),
+		RESET_EVENT('P', 4), RESET_EVENT('P', 5),
+		RESET_EVENT('P', 3), RESET_EVENT('H', 0),
+		RESET_EVENT('R', 0), RESET_EVENT('I', 0),
+		RESET_EVENT('C', 0), RESET_EVENT('R', 2),
+		RESET_EVENT('I', 2), RESET_EVENT('C', 2),
+		RESET_EVENT('R', 4), RESET_EVENT('I', 4),
+		RESET_EVENT('C', 4), RESET_EVENT('R', 5),
+		RESET_EVENT('I', 5), RESET_EVENT('C', 5),
+		RESET_EVENT('R', 3), RESET_EVENT('I', 3),
+		RESET_EVENT('C', 3),
+	};
+	struct reset_test_fixture *fx = test->priv;
+	int rc;
+
+	reset_test_activate_stubs(test);
+	pci_lock_rescan_remove();
+	KUNIT_EXPECT_TRUE(test, pci_rescan_remove_held_by_current());
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 2);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 1);
+	KUNIT_EXPECT_TRUE(test, pci_rescan_remove_held_by_current());
+	reset_test_expect_events(test, expected, ARRAY_SIZE(expected));
+	pci_unlock_rescan_remove();
+	reset_test_deactivate_stubs(test);
+}
+
+static void reset_test_public_slot_prepare_failure(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	int rc;
+
+	reset_test_activate_stubs(test);
+	fx->fail_id = 0;
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, -EIO);
+	KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 2);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 0);
+	KUNIT_EXPECT_EQ(test, fx->nr_events, 16);
+	if (fx->nr_events)
+		KUNIT_EXPECT_EQ(test, fx->events[fx->nr_events - 1],
+				RESET_EVENT('C', 3));
+	KUNIT_EXPECT_FALSE(test, pci_rescan_remove_held_by_current());
+	reset_test_deactivate_stubs(test);
+}
+
+static void reset_test_public_bus_entry(struct kunit *test)
+{
+	static const u16 expected[] = {
+		RESET_EVENT('S', 0), RESET_EVENT('S', 1),
+		RESET_EVENT('S', 2), RESET_EVENT('S', 4),
+		RESET_EVENT('S', 5), RESET_EVENT('S', 3),
+		RESET_EVENT('P', 0), RESET_EVENT('P', 1),
+		RESET_EVENT('P', 2), RESET_EVENT('P', 4),
+		RESET_EVENT('P', 5), RESET_EVENT('P', 3),
+		RESET_EVENT('B', 0),
+		RESET_EVENT('R', 0), RESET_EVENT('I', 0),
+		RESET_EVENT('C', 0), RESET_EVENT('R', 1),
+		RESET_EVENT('I', 1), RESET_EVENT('C', 1),
+		RESET_EVENT('R', 2), RESET_EVENT('I', 2),
+		RESET_EVENT('C', 2), RESET_EVENT('R', 4),
+		RESET_EVENT('I', 4), RESET_EVENT('C', 4),
+		RESET_EVENT('R', 5), RESET_EVENT('I', 5),
+		RESET_EVENT('C', 5), RESET_EVENT('R', 3),
+		RESET_EVENT('I', 3), RESET_EVENT('C', 3),
+	};
+	struct reset_test_fixture *fx = test->priv;
+	int rc;
+
+	reset_test_activate_stubs(test);
+	fx->dev[0].slot = NULL;
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 1);
+	reset_test_expect_events(test, expected, ARRAY_SIZE(expected));
+	KUNIT_EXPECT_FALSE(test, pci_rescan_remove_held_by_current());
+
+	fx->nr_events = 0;
+	fx->physical_resets = 0;
+	fx->fail_id = 0;
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, -EIO);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 0);
+	KUNIT_EXPECT_EQ(test, fx->nr_events, 19);
+	if (fx->nr_events)
+		KUNIT_EXPECT_EQ(test, fx->events[fx->nr_events - 1],
+				RESET_EVENT('C', 3));
+	KUNIT_EXPECT_FALSE(test, pci_rescan_remove_held_by_current());
+
+	fx->nr_events = 0;
+	fx->fail_id = -1;
+	fx->physical_rc = -EIO;
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, -EIO);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 1);
+	reset_test_expect_events(test, expected, ARRAY_SIZE(expected));
+	KUNIT_EXPECT_FALSE(test, pci_rescan_remove_held_by_current());
+	reset_test_deactivate_stubs(test);
+}
+
+#if IS_ENABLED(CONFIG_PCI_IOV)
+static void reset_test_sriov_public_rejection(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	struct pci_sriov *sriov;
+	int rc;
+
+	sriov = kunit_kzalloc(test, sizeof(*sriov), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, sriov);
+	sriov->num_VFs = 1;
+	fx->dev[0].is_physfn = 1;
+	fx->dev[0].sriov = sriov;
+	reset_test_activate_stubs(test);
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, -EOPNOTSUPP);
+	KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 1);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 0);
+	KUNIT_EXPECT_EQ(test, fx->nr_events, 0);
+	KUNIT_EXPECT_FALSE(test, pci_rescan_remove_held_by_current());
+	reset_test_deactivate_stubs(test);
+}
+#endif
+
+static void reset_test_restore_order(struct kunit *test)
+{
+	static const u16 with_iommu[] = {
+		RESET_EVENT('R', 0), RESET_EVENT('I', 0), RESET_EVENT('C', 0),
+	};
+	static const u16 without_iommu[] = {
+		RESET_EVENT('R', 0), RESET_EVENT('C', 0),
+	};
+	struct reset_test_fixture *fx = test->priv;
+
+	reset_test_activate_stubs(test);
+	pci_dev_restore(&fx->dev[0], true);
+	reset_test_expect_events(test, with_iommu, ARRAY_SIZE(with_iommu));
+	fx->nr_events = 0;
+	pci_dev_restore(&fx->dev[0], false);
+	reset_test_expect_events(test, without_iommu, ARRAY_SIZE(without_iommu));
+	reset_test_deactivate_stubs(test);
+}
+
+static void reset_test_prepare_forward(struct kunit *test)
+{
+	static const u16 expected[] = {
+		RESET_EVENT('P', 0), RESET_EVENT('P', 2),
+		RESET_EVENT('P', 4), RESET_EVENT('P', 5),
+		RESET_EVENT('P', 3),
+	};
+	static const u16 restored[] = {
+		RESET_EVENT('R', 0), RESET_EVENT('I', 0),
+		RESET_EVENT('C', 0), RESET_EVENT('R', 2),
+		RESET_EVENT('I', 2), RESET_EVENT('C', 2),
+		RESET_EVENT('R', 4), RESET_EVENT('I', 4),
+		RESET_EVENT('C', 4), RESET_EVENT('R', 5),
+		RESET_EVENT('I', 5), RESET_EVENT('C', 5),
+		RESET_EVENT('R', 3), RESET_EVENT('I', 3),
+		RESET_EVENT('C', 3),
+	};
+	struct reset_test_fixture *fx = test->priv;
+	struct pci_dev *last = NULL;
+	int rc;
+
+	reset_test_activate_stubs(test);
+	pci_lock_rescan_remove();
+	rc = reset_test_call_prepare(fx, &fx->slot[0], &last);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	reset_test_expect_events(test, expected, ARRAY_SIZE(expected));
+	KUNIT_EXPECT_PTR_EQ(test, last, &fx->dev[3]);
+	fx->nr_events = 0;
+	reset_test_call_restore(fx, &fx->slot[0], last);
+	reset_test_expect_events(test, restored, ARRAY_SIZE(restored));
+	pci_unlock_rescan_remove();
+	reset_test_deactivate_stubs(test);
+}
+
+static void reset_test_slot_prepare_failures(struct kunit *test)
+{
+	static const struct {
+		int fail_id;
+		u16 events[24];
+		unsigned int count;
+	} cases[] = {
+		{ 0, { RESET_EVENT('P', 0),
+		       RESET_EVENT('R', 0), RESET_EVENT('C', 0),
+		       RESET_EVENT('R', 2), RESET_EVENT('C', 2),
+		       RESET_EVENT('R', 4), RESET_EVENT('C', 4),
+		       RESET_EVENT('R', 5), RESET_EVENT('C', 5),
+		       RESET_EVENT('R', 3), RESET_EVENT('C', 3) }, 11 },
+		{ 4, { RESET_EVENT('P', 0), RESET_EVENT('P', 2),
+		       RESET_EVENT('P', 4),
+		       RESET_EVENT('R', 0), RESET_EVENT('I', 0),
+		       RESET_EVENT('C', 0), RESET_EVENT('R', 2),
+		       RESET_EVENT('I', 2), RESET_EVENT('C', 2),
+		       RESET_EVENT('R', 4), RESET_EVENT('C', 4),
+		       RESET_EVENT('R', 5), RESET_EVENT('C', 5),
+		       RESET_EVENT('R', 3), RESET_EVENT('C', 3) }, 15 },
+		{ 5, { RESET_EVENT('P', 0), RESET_EVENT('P', 2),
+		       RESET_EVENT('P', 4), RESET_EVENT('P', 5),
+		       RESET_EVENT('R', 0), RESET_EVENT('I', 0),
+		       RESET_EVENT('C', 0), RESET_EVENT('R', 2),
+		       RESET_EVENT('I', 2), RESET_EVENT('C', 2),
+		       RESET_EVENT('R', 4), RESET_EVENT('I', 4),
+		       RESET_EVENT('C', 4), RESET_EVENT('R', 5),
+		       RESET_EVENT('C', 5), RESET_EVENT('R', 3),
+		       RESET_EVENT('C', 3) }, 17 },
+		{ 3, { RESET_EVENT('P', 0), RESET_EVENT('P', 2),
+		       RESET_EVENT('P', 4), RESET_EVENT('P', 5),
+		       RESET_EVENT('P', 3),
+		       RESET_EVENT('R', 0), RESET_EVENT('I', 0),
+		       RESET_EVENT('C', 0), RESET_EVENT('R', 2),
+		       RESET_EVENT('I', 2), RESET_EVENT('C', 2),
+		       RESET_EVENT('R', 4), RESET_EVENT('I', 4),
+		       RESET_EVENT('C', 4), RESET_EVENT('R', 5),
+		       RESET_EVENT('I', 5), RESET_EVENT('C', 5),
+		       RESET_EVENT('R', 3), RESET_EVENT('C', 3) }, 19 },
+	};
+	struct reset_test_fixture *fx = test->priv;
+	struct pci_dev *last;
+	int i, rc;
+
+	reset_test_activate_stubs(test);
+	pci_lock_rescan_remove();
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		fx->nr_events = 0;
+		fx->fail_id = cases[i].fail_id;
+		last = NULL;
+		rc = reset_test_call_prepare(fx, &fx->slot[0], &last);
+		KUNIT_EXPECT_EQ(test, rc, -EIO);
+		reset_test_call_restore(fx, &fx->slot[0], last);
+		reset_test_expect_events(test, cases[i].events, cases[i].count);
+	}
+	pci_unlock_rescan_remove();
+	reset_test_deactivate_stubs(test);
+}
+
+static void reset_test_bus_prepare_failure(struct kunit *test)
+{
+	static const u16 expected[] = {
+		RESET_EVENT('P', 0), RESET_EVENT('P', 1),
+		RESET_EVENT('P', 2),
+		RESET_EVENT('R', 0), RESET_EVENT('I', 0),
+		RESET_EVENT('C', 0), RESET_EVENT('R', 1),
+		RESET_EVENT('I', 1), RESET_EVENT('C', 1),
+		RESET_EVENT('R', 2), RESET_EVENT('C', 2),
+		RESET_EVENT('R', 4), RESET_EVENT('C', 4),
+		RESET_EVENT('R', 5), RESET_EVENT('C', 5),
+		RESET_EVENT('R', 3), RESET_EVENT('C', 3),
+	};
+	struct reset_test_fixture *fx = test->priv;
+	struct pci_dev *last = NULL;
+	int rc;
+
+	reset_test_activate_stubs(test);
+	pci_lock_rescan_remove();
+	fx->fail_id = 2;
+	rc = reset_test_call_prepare(fx, NULL, &last);
+	KUNIT_EXPECT_EQ(test, rc, -EIO);
+	reset_test_call_restore_bus(fx, last);
+	reset_test_expect_events(test, expected, ARRAY_SIZE(expected));
+	pci_unlock_rescan_remove();
+	reset_test_deactivate_stubs(test);
+}
+
+static struct kunit_case reset_test_cases[] = {
+	KUNIT_CASE(reset_test_supported_scope),
+	KUNIT_CASE(reset_test_reentrant_lock),
+	KUNIT_CASE(reset_test_public_slot_prepare_failure),
+	KUNIT_CASE(reset_test_public_bus_entry),
+#if IS_ENABLED(CONFIG_PCI_IOV)
+	KUNIT_CASE(reset_test_sriov_public_rejection),
+#endif
+	KUNIT_CASE(reset_test_restore_order),
+	KUNIT_CASE(reset_test_prepare_forward),
+	KUNIT_CASE(reset_test_slot_prepare_failures),
+	KUNIT_CASE(reset_test_bus_prepare_failure),
+	{}
+};
+
+static struct kunit_suite reset_test_suite = {
+	.name = "pci_reset_iommu_rework",
+	.init = reset_test_init,
+	.test_cases = reset_test_cases,
+};
+
+kunit_test_suite(reset_test_suite);
