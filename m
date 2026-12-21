Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815049;
	b=Qkpz9etJ16EwqSxV0QP43Ybfqv0GvVCgVMluDa6gpyr33+XODc/TLbK2E3+iETpfmsHj
	 mn6q9oHpAmhwL22gxwjx7xyY1f9g6N7JoFH9trYW/+NgMOJic5rQO2lRCFdNas0PNOJa0
	 aF80aEAhvKdcRVFF7kGdeT0YwyWVumfIGvy2CgEK7bMOJpCzLcA6gSbUpb5l8VhHE75/G
	 5PpbWaqJi9yIFhpG8hIFHmaN3ULmnXHyVMlEPhOu1me5Rs1RwHH9UBqwxqyMzYVGLx3rr
	 u6GxRgeJyh3UvMIDJgGGUCrAyrmH5rxihnhhNe86yK6qFNtM31QADrPcnFRvcDvnzEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815049;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1/BH28fc7dTHMzT4Xb4oLftjym/9fxf7RbQP5Q+FHn0=;
	b=a3psAH38miJpa7vssQklyxe+2RfUhFT/0I3ujhmfSXeT5WHd2bpugLfvjMpf+KOGTrHn
	 0e9DGRUlqdvr7xMhHXwHG2ojxX46Pf8rp9GrdxisTx8Yyx054ATm/Sxlsj9I/hnGM4+/9
	 jMq4hvdVMHIyG8GOv1hB/EcUoXiq4kNGtTmj3xpkigZpc/vp6tcYU7qA4MkjHi0Wuym0e
	 Lex4MheMRGBzvmDC0kP4RRYpD1czTylX0EwAUnK+pEBQU4F5XZMPfmWnLPrCX57W3ijFw
	 ebQqQMjwVD7MsfyLmvvIYXI6ixz+OXA8plN0k2NW25Ttp07Ipg4uCyQ740zHiYMSKVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ogTDyETU;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE16A606A334
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 01:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE16A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ogTDyETU
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797815041; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=1/BH28fc7dTHMzT4Xb4oLftjym/9fxf7RbQP5Q+FHn0=;
	b=ogTDyETUDnkdsI1ssZ0CVk8IyvN6jLybrhcUQ2bZ5cnrLPE1+y85N3YwuiTI3zudu5UoySIZHlgn55C6W2/Xjxsq5MNVR+LDXjqulRiNn7M/td7NTDkvDawLeNe9JMkqB8ZXx1HLupcJf2Lp1GRyMgEgOZ0G8C3XbBCTeIf9BZI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R601e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XHjsppF_1797815036;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHjsppF_1797815036 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 09:03:59 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: linux-pci@vger.kernel.org,
	iommu@lists.linux.dev
Cc: bhelgaas@google.com,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	nicolinc@nvidia.com,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <fengjiangtian.fjt@alibaba-inc.com>
Subject: [PATCH 2/2] PCI: Add KUnit tests for slot and bus reset IOMMU handling
Date: Mon, 21 Dec 2026 09:03:50 +0800
Message-ID: <20261221010351.2458971-2-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221010351.2458971-1-jiangtianfeng@linux.alibaba.com>
References: <20261221010351.2458971-1-jiangtianfeng@linux.alibaba.com>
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

From: Jiangtian Feng <fengjiangtian.fjt@alibaba-inc.com>

Add tests for the recursive IOMMU prepare/done helpers used by slot and
bus resets. The tests run without PCI hardware and verify the order of
operations, slot filtering, subordinate buses, and rollback when prepare
fails on the first device, in a subordinate tree, or after an entire
subtree has been prepared.

Use the KUnit static-stub interface for the IOMMU prepare/done hooks so
that each call can be recorded and failures can be injected without
changing the production helper interfaces.

Qoder assisted with development of the test implementation.

Signed-off-by: Jiangtian Feng <fengjiangtian.fjt@alibaba-inc.com>
---
 drivers/iommu/iommu.c        |   5 +
 drivers/pci/Kconfig          |  10 ++
 drivers/pci/pci.c            |   4 +
 drivers/pci/pci_kunit_test.c | 197 +++++++++++++++++++++++++++++++++++
 4 files changed, 216 insertions(+)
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
index 0c7408509ba2..fe019a646a68 100644
--- a/drivers/pci/Kconfig
+++ b/drivers/pci/Kconfig
@@ -271,6 +271,16 @@ config VGA_ARB_MAX_GPUS
 	  Reserves space in the kernel to maintain resource locking for
 	  multiple GPUS.  The overhead for each GPU is very small.
 
+config PCI_KUNIT_TEST
+	bool "PCI core KUnit tests"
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
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index f533623e98ad..afe854e9160d 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -7009,3 +7009,7 @@ static int __init pci_realloc_setup_params(void)
 	return 0;
 }
 pure_initcall(pci_realloc_setup_params);
+
+#ifdef CONFIG_PCI_KUNIT_TEST
+#include "pci_kunit_test.c"
+#endif
diff --git a/drivers/pci/pci_kunit_test.c b/drivers/pci/pci_kunit_test.c
new file mode 100644
index 000000000000..2dbcd5f5db96
--- /dev/null
+++ b/drivers/pci/pci_kunit_test.c
@@ -0,0 +1,197 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <kunit/test.h>
+#include <kunit/static_stub.h>
+
+#define RESET_EVENT(op, id) (((op) << 8) | (id))
+
+struct reset_test_fixture {
+	struct pci_bus bus[2];
+	struct pci_dev dev[6];
+	struct pci_slot slot[2];
+	u16 events[32];
+	unsigned int nr_events;
+	int fail_id;
+};
+
+static int reset_test_prepare(struct pci_dev *pdev)
+{
+	struct kunit *test = kunit_get_current_test();
+	struct reset_test_fixture *fx = test->priv;
+	unsigned int id = pdev->devfn;
+
+	if (fx->nr_events < ARRAY_SIZE(fx->events))
+		fx->events[fx->nr_events++] = RESET_EVENT('P', id);
+	return id == fx->fail_id ? -EIO : 0;
+}
+
+static void reset_test_done(struct pci_dev *pdev)
+{
+	struct kunit *test = kunit_get_current_test();
+	struct reset_test_fixture *fx = test->priv;
+	unsigned int id = pdev->devfn;
+
+	if (fx->nr_events < ARRAY_SIZE(fx->events))
+		fx->events[fx->nr_events++] = RESET_EVENT('D', id);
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
+
+	INIT_LIST_HEAD(&fx->bus[0].devices);
+	INIT_LIST_HEAD(&fx->bus[1].devices);
+	for (i = 0; i < ARRAY_SIZE(fx->dev); i++) {
+		struct pci_bus *bus = i < 4 ? &fx->bus[0] : &fx->bus[1];
+
+		fx->dev[i].devfn = i;
+		fx->dev[i].bus = bus;
+		list_add_tail(&fx->dev[i].bus_list, &bus->devices);
+	}
+	fx->dev[0].slot = &fx->slot[0];
+	fx->dev[1].slot = &fx->slot[1];
+	fx->dev[2].slot = &fx->slot[0];
+	fx->dev[3].slot = &fx->slot[0];
+	fx->dev[2].subordinate = &fx->bus[1];
+	fx->dev[4].slot = &fx->slot[1];
+	fx->dev[5].slot = &fx->slot[1];
+	fx->fail_id = -1;
+	test->priv = fx;
+	return 0;
+}
+
+static void reset_test_activate_stubs(struct kunit *test)
+{
+	kunit_activate_static_stub(test, pci_dev_reset_iommu_prepare,
+				   reset_test_prepare);
+	kunit_activate_static_stub(test, pci_dev_reset_iommu_done,
+				   reset_test_done);
+}
+
+static void reset_test_deactivate_stubs(struct kunit *test)
+{
+	kunit_deactivate_static_stub(test, pci_dev_reset_iommu_prepare);
+	kunit_deactivate_static_stub(test, pci_dev_reset_iommu_done);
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
+static void reset_test_slot_prepare_done(struct kunit *test)
+{
+	static const u16 prepare[] = {
+		RESET_EVENT('P', 0), RESET_EVENT('P', 2), RESET_EVENT('P', 4),
+		RESET_EVENT('P', 5), RESET_EVENT('P', 3),
+	};
+	static const u16 done[] = {
+		RESET_EVENT('D', 3), RESET_EVENT('D', 5), RESET_EVENT('D', 4),
+		RESET_EVENT('D', 2), RESET_EVENT('D', 0),
+	};
+	struct reset_test_fixture *fx = test->priv;
+	int rc;
+
+	reset_test_activate_stubs(test);
+	rc = pci_bus_reset_iommu_prepare(&fx->bus[0], &fx->slot[0]);
+	KUNIT_ASSERT_EQ(test, rc, 0);
+	reset_test_expect_events(test, prepare, ARRAY_SIZE(prepare));
+	fx->nr_events = 0;
+	pci_bus_reset_iommu_done(&fx->bus[0], &fx->slot[0]);
+	reset_test_expect_events(test, done, ARRAY_SIZE(done));
+	reset_test_deactivate_stubs(test);
+}
+
+static void reset_test_bus_prepare_done(struct kunit *test)
+{
+	static const u16 prepare[] = {
+		RESET_EVENT('P', 0), RESET_EVENT('P', 1), RESET_EVENT('P', 2),
+		RESET_EVENT('P', 4), RESET_EVENT('P', 5), RESET_EVENT('P', 3),
+	};
+	static const u16 done[] = {
+		RESET_EVENT('D', 3), RESET_EVENT('D', 5), RESET_EVENT('D', 4),
+		RESET_EVENT('D', 2), RESET_EVENT('D', 1), RESET_EVENT('D', 0),
+	};
+	struct reset_test_fixture *fx = test->priv;
+
+	reset_test_activate_stubs(test);
+	KUNIT_ASSERT_EQ(test, pci_bus_reset_iommu_prepare(&fx->bus[0], NULL), 0);
+	reset_test_expect_events(test, prepare, ARRAY_SIZE(prepare));
+	fx->nr_events = 0;
+	pci_bus_reset_iommu_done(&fx->bus[0], NULL);
+	reset_test_expect_events(test, done, ARRAY_SIZE(done));
+	reset_test_deactivate_stubs(test);
+}
+
+static void reset_test_slot_prepare_failures(struct kunit *test)
+{
+	static const struct {
+		int fail_id;
+		u16 events[10];
+		unsigned int count;
+	} cases[] = {
+		{ 0, { RESET_EVENT('P', 0) }, 1 },
+		{ 4, { RESET_EVENT('P', 0), RESET_EVENT('P', 2),
+		       RESET_EVENT('P', 4), RESET_EVENT('D', 2),
+		       RESET_EVENT('D', 0) }, 5 },
+		{ 3, { RESET_EVENT('P', 0), RESET_EVENT('P', 2),
+		       RESET_EVENT('P', 4), RESET_EVENT('P', 5),
+		       RESET_EVENT('P', 3), RESET_EVENT('D', 5),
+		       RESET_EVENT('D', 4), RESET_EVENT('D', 2),
+		       RESET_EVENT('D', 0) }, 9 },
+	};
+	struct reset_test_fixture *fx = test->priv;
+	int i, rc;
+
+	reset_test_activate_stubs(test);
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		fx->nr_events = 0;
+		fx->fail_id = cases[i].fail_id;
+		rc = pci_bus_reset_iommu_prepare(&fx->bus[0], &fx->slot[0]);
+		KUNIT_EXPECT_EQ(test, rc, -EIO);
+		reset_test_expect_events(test, cases[i].events, cases[i].count);
+	}
+	reset_test_deactivate_stubs(test);
+}
+
+static void reset_test_bus_prepare_failure(struct kunit *test)
+{
+	static const u16 events[] = {
+		RESET_EVENT('P', 0), RESET_EVENT('P', 1), RESET_EVENT('P', 2),
+		RESET_EVENT('D', 1), RESET_EVENT('D', 0),
+	};
+	struct reset_test_fixture *fx = test->priv;
+
+	reset_test_activate_stubs(test);
+	fx->fail_id = 2;
+	KUNIT_EXPECT_EQ(test, pci_bus_reset_iommu_prepare(&fx->bus[0], NULL),
+			-EIO);
+	reset_test_expect_events(test, events, ARRAY_SIZE(events));
+	reset_test_deactivate_stubs(test);
+}
+
+static struct kunit_case reset_test_cases[] = {
+	KUNIT_CASE(reset_test_slot_prepare_done),
+	KUNIT_CASE(reset_test_bus_prepare_done),
+	KUNIT_CASE(reset_test_slot_prepare_failures),
+	KUNIT_CASE(reset_test_bus_prepare_failure),
+	{}
+};
+
+static struct kunit_suite reset_test_suite = {
+	.name = "pci_reset_iommu",
+	.init = reset_test_init,
+	.test_cases = reset_test_cases,
+};
+
+kunit_test_suite(reset_test_suite);
-- 
2.47.3

