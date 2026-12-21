Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815042;
	b=MElDu/rZduvIUzhACFTG93EMFKzRbSsnmnHimgTP0f+SpVQFn797OsZ1eZ60t9QiUKz9
	 atxoNQ5yK4Bts4B4HCXN5uIADgKHN8V4W9qW6xHERTQXAdcZ0VIvt/p4n9B9G9BDy969u
	 Hu/qfgIFoA2Omf/bBq0kB+Rpry9cRIZhZHcAlS/zMu42S4cql2eMc69ocB8fZ/iS0hejR
	 rBQiDawLU4lKtB/dWgdxfEKV5Ac07FT9LrzFIarTaZJyfwNRgy0t1PNoKxQYYjiVZbmGt
	 hTfRdKxUpuwtgseFKWxxSxQSaqgLRFmZ5LA6qf8yMHcPVdVGZc92RK6ULt2fzgVuR2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815042;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9tMXgwsfKr0qvk+EZcvtMJtNDDmEtRHV70EDm+3iEPw=;
	b=PNO0Ha01/0Ui5NjA5caS4i10I3b4PioFRPyaBXBNjLv5o3Pnu9SqhjOPZUXDQxcRjMr8
	 oJaynirOrgV4lIahlg+7FuNt/GW09i3msbuZLJcPu8iloTekzFypDHSVrn9kziaWxbLLq
	 ZJMR1rp+OO6Y/+oUOWMjDeFwujpHWSjGUi3lye8UOO5RiQpzADT4otA6YI4D0B2+8UtTN
	 WCaKT9+5/xjP+o5qAZMd3CMAESec/Gs3vKwEon28ktk/+nHVXuK0BBMOd9abz/XU9zx4m
	 jKweAObUamGSYMKSikvd4op0jrsLiKkRNCEfsXP0CB37IMBKeXq8YK7DZkOOw22NpNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=o9+Q5xyO;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416A4606A31A
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 01:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 416A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=o9+Q5xyO
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797815037; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=9tMXgwsfKr0qvk+EZcvtMJtNDDmEtRHV70EDm+3iEPw=;
	b=o9+Q5xyOhIBy6ElbjsqNbi+OUZ1XlFvOi+r1n6o7k9Hlxmuwsy2kL4dGpFwYJvb7L4ZAWGtSW19DN8wi5c93SsjuWMN+rVet4RkGf2cl+52ShFUgIFa4ZOIdA9gZYqEJrYj1FuxuFDLgprrk7j55G2IlC0/M4uCH9XrSMRcmet4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R241e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XHjspo0_1797815034;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHjspo0_1797815034 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 09:03:56 +0800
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
Subject: [PATCH 1/2] PCI: Block IOMMU activity during slot and bus resets
Date: Mon, 21 Dec 2026 09:03:49 +0800
Message-ID: <20261221010351.2458971-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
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

The IOMMU reset hooks protect against ATS invalidation racing with a
device reset. The single-function reset methods call them, but
pci_try_reset_slot() and pci_try_reset_bus() omit them. This allows IOMMU
domain and deferred attaches to take effect while a slot or bus is being
reset.

Add recursive helpers to prepare every affected device after saving and
disabling PCI state, and to finish them in reverse order before restoring
that state. A prepare failure prevents the reset and unwinds only devices
that were successfully prepared. Devices behind a selected slot's bridge
are all included; unrelated slots are left untouched.

A direct production-function A/B reproducer covers the baseline failure,
slot and bus protection, prepare and reset failures, lock contention, and
nested resets.

Qoder assisted with code analysis, implementation, and test development.

Fixes: f5b16b802174 ("PCI: Suspend iommu function prior to resetting a device")
Signed-off-by: Jiangtian Feng <fengjiangtian.fjt@alibaba-inc.com>
---
 drivers/pci/pci.c | 71 ++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 67 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba8144..f533623e98ad 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5615,6 +5615,60 @@ static void pci_slot_restore_locked(struct pci_slot *slot)
 	}
 }
 
+static void pci_bus_reset_iommu_done(struct pci_bus *bus,
+				     struct pci_slot *slot);
+
+static int pci_bus_reset_iommu_prepare(struct pci_bus *bus,
+				       struct pci_slot *slot)
+{
+	struct pci_dev *dev;
+	int rc;
+
+	list_for_each_entry(dev, &bus->devices, bus_list) {
+		if (slot && dev->slot != slot)
+			continue;
+
+		rc = pci_dev_reset_iommu_prepare(dev);
+		if (rc)
+			goto err;
+
+		if (dev->subordinate) {
+			rc = pci_bus_reset_iommu_prepare(dev->subordinate, NULL);
+			if (rc) {
+				pci_dev_reset_iommu_done(dev);
+				goto err;
+			}
+		}
+	}
+
+	return 0;
+
+err:
+	list_for_each_entry_continue_reverse(dev, &bus->devices, bus_list) {
+		if (slot && dev->slot != slot)
+			continue;
+
+		if (dev->subordinate)
+			pci_bus_reset_iommu_done(dev->subordinate, NULL);
+		pci_dev_reset_iommu_done(dev);
+	}
+	return rc;
+}
+
+static void pci_bus_reset_iommu_done(struct pci_bus *bus, struct pci_slot *slot)
+{
+	struct pci_dev *dev;
+
+	list_for_each_entry_reverse(dev, &bus->devices, bus_list) {
+		if (slot && dev->slot != slot)
+			continue;
+
+		if (dev->subordinate)
+			pci_bus_reset_iommu_done(dev->subordinate, NULL);
+		pci_dev_reset_iommu_done(dev);
+	}
+}
+
 static int pci_slot_reset(struct pci_slot *slot, bool probe)
 {
 	int rc;
@@ -5672,8 +5726,13 @@ static int pci_try_reset_slot(struct pci_slot *slot)
 
 	if (pci_slot_trylock(slot)) {
 		pci_slot_save_and_disable_locked(slot);
-		might_sleep();
-		rc = pci_reset_hotplug_slot(slot->hotplug, PCI_RESET_DO_RESET);
+		rc = pci_bus_reset_iommu_prepare(slot->bus, slot);
+		if (!rc) {
+			might_sleep();
+			rc = pci_reset_hotplug_slot(slot->hotplug,
+						    PCI_RESET_DO_RESET);
+			pci_bus_reset_iommu_done(slot->bus, slot);
+		}
 		pci_slot_restore_locked(slot);
 		pci_slot_unlock(slot);
 	} else
@@ -5719,8 +5778,12 @@ static int pci_try_reset_bus(struct pci_bus *bus)
 
 	if (pci_bus_trylock(bus)) {
 		pci_bus_save_and_disable_locked(bus);
-		might_sleep();
-		rc = pci_bridge_secondary_bus_reset(bus->self);
+		rc = pci_bus_reset_iommu_prepare(bus, NULL);
+		if (!rc) {
+			might_sleep();
+			rc = pci_bridge_secondary_bus_reset(bus->self);
+			pci_bus_reset_iommu_done(bus, NULL);
+		}
 		pci_bus_restore_locked(bus);
 		pci_bus_unlock(bus);
 	} else

base-commit: 58f3ac3651dd8cc52c3c0422283aa7e66203beef
-- 
2.47.3

