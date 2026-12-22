Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906348;
	b=zjVVr7QR867zTPhEUJkQFBC7AVF4YD1xnZXeQpOZN5Gv8ork8Zqpp33NVN3iCG00fJLh
	 ZsYxft/WTzg24w5FW8p5Y24QKIOFVWPapOmQ+gstAL2+7sqnMgURcLH6CrB8Tm9rF+P0i
	 FlggOLzEVPmQo1QwvhfsqUeex4AnXf3JDWilRv7j9Zl3EOj7KPm3U63xtrqSGG/tGrGUg
	 yBN7QJd4EWBafI1GTP4w6S5jwubzHorXRFAG4gg9qUh3wTsmaKAL7XxliMK9NpjMMoJjz
	 bspvi/LmkvvNKWncvyqtgAHlqQZy4ERbuV2rDxdIMS4D97pF/ejSRDqBkvV+Y+DWNOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906348;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eQuZjwpICc9L3m9k9ni+jKqHp978+Mq01ERKmUdoA0o=;
	b=lunyCLoznV/05+0I6G83Y6c/onNdQKx2Kb+XCb4Ruyac/FhN/PdVdvAxfz/Xa7xvQtO9
	 /AqhQjlfaXUg3HftBLD/9M+nLuf6VMtY64H+vkRF1/YeiziMz7t5xb3F7Ctr77q25z6fB
	 AVnb0ZoSEB5hThaE06XtXNjhSKUF2ShJHOWGMInNVU0qRc/DfKwSl6lur5MmAKLonvv4p
	 ChAtAhNUB3mWZie23LPNwsc9Rr8GbG/TFkhs9qJWT2Cz8J7cxVBrwTnauSyreDOJ5o64O
	 dMrxew+672Dh+VKkuXJGXKu+k2jmGTL/xRuUcNuiYar0XyeI9aZCcrZNb7MX9w4eFcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=tbSFVvMd;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D87606A68B;
	Tue, 22 Dec 2026 02:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0D87606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=tbSFVvMd
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797906344; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=eQuZjwpICc9L3m9k9ni+jKqHp978+Mq01ERKmUdoA0o=;
	b=tbSFVvMdFtz8+Qy5yvW/S1Eeby9wAvwqY9aL4Ax2zhtqG0w4K74z+oskJVbv0AU37a9QUJxiUqvwLzzTtHXBkw6wJYErHXcQiN8Wss1MS0IyNXod6NfgNlgBatQr9atd4QL+7FdK6LAmZB8QbdyfAGFZvR+sOlMaY9NthdovHZ8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R381e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=19;SR=0;TI=SMTPD_---0XI0dMgT_1797906338;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XI0dMgT_1797906338 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 10:25:43 +0800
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
Subject: [PATCH v2 1/2] PCI: Block IOMMU activity during slot and bus resets
Date: Tue, 22 Dec 2026 10:25:23 +0800
Message-ID: <c3e6c556cc881fed77b4867a05298f80d18ed911.1797906038.git.jiangtianfeng@linux.alibaba.com>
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

Slot and bus resets can reset several functions and subordinate buses.
Each function can have IOMMU state, but the reset core saved and restored
configuration without blocking IOMMU activity across the physical reset.
That leaves a window in which DMA, ATS or PASID activity can use state
that is being reset.

Prepare each affected device after saving its configuration and before
the physical reset. Restore configuration first, then unblock IOMMU
activity, and only then call the driver reset_done callback. Walk parent
devices before children so that bridge state is usable before
subordinate-device recovery. If preparation fails, restore every saved
device but unblock only those devices whose preparation succeeded.

Hold the rescan/remove lock across topology inspection, preparation,
reset and restoration so that device removal cannot change the reset
scope. Recognize callers that already hold the lock to avoid recursive
acquisition, and establish rescan/remove locking before pciehp reset_lock
waiting. For multi-slot bridges, precheck every slot before resetting any
of them.

Check virtual buses so they cannot be missed. This series does not
recover enabled SR-IOV configurations: VFs and PFs with enabled VFs are
rejected with -EOPNOTSUPP before any physical reset. The AER
pci_bus_error_reset() path uses PCI_RESET_NO_RESTORE and is unchanged.

Qoder assisted with source analysis, implementation and validation.
The human submitter is responsible for reviewing and signing the change.

Fixes: f5b16b802174 ("PCI: Suspend iommu function prior to resetting a device")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/pci/hotplug/pciehp_pci.c |  12 ++-
 drivers/pci/pci.c                | 156 +++++++++++++++++++++++++++----
 kernel/locking/rtmutex_api.c     |   8 ++
 3 files changed, 155 insertions(+), 21 deletions(-)

diff --git a/drivers/pci/hotplug/pciehp_pci.c b/drivers/pci/hotplug/pciehp_pci.c
index 65e50bee1a8c..9f42cb219150 100644
--- a/drivers/pci/hotplug/pciehp_pci.c
+++ b/drivers/pci/hotplug/pciehp_pci.c
@@ -21,6 +21,14 @@
 #include "../pci.h"
 #include "pciehp.h"
 
+static void pciehp_lock_rescan_remove(struct controller *ctrl)
+{
+	/* Establish rescan_remove -> reset_lock ordering before waiting. */
+	up_read(&ctrl->reset_lock);
+	pci_lock_rescan_remove();
+	down_read_nested(&ctrl->reset_lock, ctrl->depth);
+}
+
 /**
  * pciehp_configure_device() - enumerate PCI devices below a hotplug bridge
  * @ctrl: PCIe hotplug controller
@@ -36,7 +44,7 @@ int pciehp_configure_device(struct controller *ctrl)
 	struct pci_bus *parent = bridge->subordinate;
 	int num, ret = 0;
 
-	pci_lock_rescan_remove();
+	pciehp_lock_rescan_remove(ctrl);
 
 	dev = pci_get_slot(parent, PCI_DEVFN(0, 0));
 	if (dev) {
@@ -104,7 +112,7 @@ void pciehp_unconfigure_device(struct controller *ctrl, bool presence)
 	if (!presence)
 		pci_walk_bus(parent, pci_dev_set_disconnected, NULL);
 
-	pci_lock_rescan_remove();
+	pciehp_lock_rescan_remove(ctrl);
 
 	/*
 	 * Stopping an SR-IOV PF device removes all the associated VFs,
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba8144..f376e4eab66e 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5168,12 +5168,14 @@ static void pci_dev_save_and_disable(struct pci_dev *dev)
 	pci_write_config_word(dev, PCI_COMMAND, PCI_COMMAND_INTX_DISABLE);
 }
 
-static void pci_dev_restore(struct pci_dev *dev)
+static void pci_dev_restore(struct pci_dev *dev, bool do_iommu)
 {
 	const struct pci_error_handlers *err_handler =
 			dev->driver ? dev->driver->err_handler : NULL;
 
 	pci_restore_state(dev);
+	if (do_iommu)
+		pci_dev_reset_iommu_done(dev);
 
 	/*
 	 * dev->driver->err_handler->reset_done() is protected against
@@ -5325,7 +5327,7 @@ int pci_reset_function(struct pci_dev *dev)
 
 	rc = __pci_reset_function_locked(dev);
 
-	pci_dev_restore(dev);
+	pci_dev_restore(dev, false);
 	pci_dev_unlock(dev);
 
 	if (bridge)
@@ -5367,7 +5369,7 @@ int pci_reset_function_locked(struct pci_dev *dev)
 
 	rc = __pci_reset_function_locked(dev);
 
-	pci_dev_restore(dev);
+	pci_dev_restore(dev, false);
 
 	return rc;
 }
@@ -5391,7 +5393,7 @@ int pci_try_reset_function(struct pci_dev *dev)
 
 	pci_dev_save_and_disable(dev);
 	rc = __pci_reset_function_locked(dev);
-	pci_dev_restore(dev);
+	pci_dev_restore(dev, false);
 	pci_dev_unlock(dev);
 
 	return rc;
@@ -5565,15 +5567,18 @@ static void pci_bus_save_and_disable_locked(struct pci_bus *bus)
  * for the entire tree.  Parent bridges need to be restored before we can
  * get to subordinate devices.
  */
-static void pci_bus_restore_locked(struct pci_bus *bus)
+static void pci_bus_restore_locked(struct pci_bus *bus, struct pci_dev *last,
+				   bool *do_iommu)
 {
 	struct pci_dev *dev;
 
 	list_for_each_entry(dev, &bus->devices, bus_list) {
-		pci_dev_restore(dev);
+		pci_dev_restore(dev, *do_iommu);
+		if (dev == last)
+			*do_iommu = false;
 		if (dev->subordinate) {
 			pci_bridge_wait_for_secondary_bus(dev, "bus reset");
-			pci_bus_restore_locked(dev->subordinate);
+			pci_bus_restore_locked(dev->subordinate, last, do_iommu);
 		}
 	}
 }
@@ -5600,21 +5605,78 @@ static void pci_slot_save_and_disable_locked(struct pci_slot *slot)
  * for the entire tree.  Parent bridges need to be restored before we can
  * get to subordinate devices.
  */
-static void pci_slot_restore_locked(struct pci_slot *slot)
+static void pci_slot_restore_locked(struct pci_slot *slot,
+				    struct pci_dev *last, bool *do_iommu)
 {
 	struct pci_dev *dev;
 
 	list_for_each_entry(dev, &slot->bus->devices, bus_list) {
 		if (!dev->slot || dev->slot != slot)
 			continue;
-		pci_dev_restore(dev);
+		pci_dev_restore(dev, *do_iommu);
+		if (dev == last)
+			*do_iommu = false;
 		if (dev->subordinate) {
 			pci_bridge_wait_for_secondary_bus(dev, "slot reset");
-			pci_bus_restore_locked(dev->subordinate);
+			pci_bus_restore_locked(dev->subordinate, last, do_iommu);
 		}
 	}
 }
 
+static bool pci_bus_reset_iommu_supported(struct pci_bus *bus,
+					  struct pci_slot *slot)
+{
+	struct pci_bus *child;
+	struct pci_dev *dev;
+
+	lockdep_assert_held(&pci_rescan_remove_lock);
+	list_for_each_entry(child, &bus->children, node) {
+		if (child->self)
+			continue;
+		if (!slot)
+			return false;
+		list_for_each_entry(dev, &child->devices, bus_list) {
+			if (pci_physfn(dev)->slot == slot)
+				return false;
+		}
+	}
+	list_for_each_entry(dev, &bus->devices, bus_list) {
+		if (slot && dev->slot != slot)
+			continue;
+		if (dev->is_virtfn || pci_num_vf(dev))
+			return false;
+		if (dev->subordinate &&
+		    !pci_bus_reset_iommu_supported(dev->subordinate, NULL))
+			return false;
+	}
+	return true;
+}
+
+static int pci_bus_reset_iommu_prepare(struct pci_bus *bus,
+				       struct pci_slot *slot,
+				       struct pci_dev **last)
+{
+	struct pci_dev *dev;
+	int rc;
+
+	lockdep_assert_held(&pci_rescan_remove_lock);
+	list_for_each_entry(dev, &bus->devices, bus_list) {
+		if (slot && dev->slot != slot)
+			continue;
+		rc = pci_dev_reset_iommu_prepare(dev);
+		if (rc)
+			return rc;
+		*last = dev;
+		if (dev->subordinate) {
+			rc = pci_bus_reset_iommu_prepare(dev->subordinate,
+							 NULL, last);
+			if (rc)
+				return rc;
+		}
+	}
+	return 0;
+}
+
 static int pci_slot_reset(struct pci_slot *slot, bool probe)
 {
 	int rc;
@@ -5664,17 +5726,27 @@ EXPORT_SYMBOL_GPL(pci_probe_reset_slot);
  */
 static int pci_try_reset_slot(struct pci_slot *slot)
 {
+	struct pci_dev *last = NULL;
+	bool do_iommu;
 	int rc;
 
+	lockdep_assert_held(&pci_rescan_remove_lock);
+	if (!pci_bus_reset_iommu_supported(slot->bus, slot))
+		return -EOPNOTSUPP;
 	rc = pci_slot_reset(slot, PCI_RESET_PROBE);
 	if (rc)
 		return rc;
 
 	if (pci_slot_trylock(slot)) {
 		pci_slot_save_and_disable_locked(slot);
-		might_sleep();
-		rc = pci_reset_hotplug_slot(slot->hotplug, PCI_RESET_DO_RESET);
-		pci_slot_restore_locked(slot);
+		rc = pci_bus_reset_iommu_prepare(slot->bus, slot, &last);
+		do_iommu = last;
+		if (!rc) {
+			might_sleep();
+			rc = pci_reset_hotplug_slot(slot->hotplug,
+						    PCI_RESET_DO_RESET);
+		}
+		pci_slot_restore_locked(slot, last, &do_iommu);
 		pci_slot_unlock(slot);
 	} else
 		rc = -EAGAIN;
@@ -5711,17 +5783,26 @@ static int pci_bus_reset(struct pci_bus *bus, bool probe)
  */
 static int pci_try_reset_bus(struct pci_bus *bus)
 {
+	struct pci_dev *last = NULL;
+	bool do_iommu;
 	int rc;
 
+	lockdep_assert_held(&pci_rescan_remove_lock);
+	if (!pci_bus_reset_iommu_supported(bus, NULL))
+		return -EOPNOTSUPP;
 	rc = pci_bus_reset(bus, PCI_RESET_PROBE);
 	if (rc)
 		return rc;
 
 	if (pci_bus_trylock(bus)) {
 		pci_bus_save_and_disable_locked(bus);
-		might_sleep();
-		rc = pci_bridge_secondary_bus_reset(bus->self);
-		pci_bus_restore_locked(bus);
+		rc = pci_bus_reset_iommu_prepare(bus, NULL, &last);
+		do_iommu = last;
+		if (!rc) {
+			might_sleep();
+			rc = pci_bridge_secondary_bus_reset(bus->self);
+		}
+		pci_bus_restore_locked(bus, last, &do_iommu);
 		pci_bus_unlock(bus);
 	} else
 		rc = -EAGAIN;
@@ -5731,6 +5812,17 @@ static int pci_try_reset_bus(struct pci_bus *bus)
 
 #define PCI_RESET_RESTORE true
 #define PCI_RESET_NO_RESTORE false
+static bool pci_bridge_reset_iommu_supported(struct pci_bus *bus)
+{
+	struct pci_slot *slot;
+
+	list_for_each_entry(slot, &bus->slots, list) {
+		if (!pci_bus_reset_iommu_supported(bus, slot))
+			return false;
+	}
+	return true;
+}
+
 /**
  * pci_reset_bridge - reset a bridge's subordinate bus
  * @bridge: bridge that connects to the bus to reset
@@ -5754,6 +5846,11 @@ static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
 	if (list_empty(&bus->slots))
 		goto bus_reset;
 
+	if (restore && !pci_bridge_reset_iommu_supported(bus)) {
+		ret = -EOPNOTSUPP;
+		goto unlock;
+	}
+
 	list_for_each_entry(slot, &bus->slots, list)
 		if (pci_probe_reset_slot(slot))
 			goto bus_reset;
@@ -5767,7 +5864,7 @@ static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
 		if (ret)
 			break;
 	}
-
+unlock:
 	mutex_unlock(&pci_slot_mutex);
 	return ret;
 bus_reset:
@@ -5788,9 +5885,22 @@ int pci_bus_error_reset(struct pci_dev *bridge)
 }
 EXPORT_SYMBOL_GPL(pci_bus_error_reset);
 
+static bool pci_rescan_remove_held_by_current(void)
+{
+	return mutex_get_owner(&pci_rescan_remove_lock) == (unsigned long)current;
+}
+
 int pci_try_reset_bridge(struct pci_dev *bridge)
 {
-	return pci_reset_bridge(bridge, PCI_RESET_RESTORE);
+	int rc;
+
+	/* FINAL quirks can call back here while their caller holds this mutex. */
+	if (pci_rescan_remove_held_by_current())
+		return pci_reset_bridge(bridge, PCI_RESET_RESTORE);
+	pci_lock_rescan_remove();
+	rc = pci_reset_bridge(bridge, PCI_RESET_RESTORE);
+	pci_unlock_rescan_remove();
+	return rc;
 }
 
 /**
@@ -5813,8 +5923,16 @@ EXPORT_SYMBOL_GPL(pci_probe_reset_bus);
  */
 int pci_reset_bus(struct pci_dev *pdev)
 {
-	return (!pci_probe_reset_slot(pdev->slot)) ?
+	bool need_unlock = !pci_rescan_remove_held_by_current();
+	int rc;
+
+	if (need_unlock)
+		pci_lock_rescan_remove();
+	rc = (!pci_probe_reset_slot(pdev->slot)) ?
 	    pci_try_reset_slot(pdev->slot) : pci_try_reset_bus(pdev->bus);
+	if (need_unlock)
+		pci_unlock_rescan_remove();
+	return rc;
 }
 EXPORT_SYMBOL_GPL(pci_reset_bus);
 
diff --git a/kernel/locking/rtmutex_api.c b/kernel/locking/rtmutex_api.c
index eb18b094473c..111e524ece3e 100644
--- a/kernel/locking/rtmutex_api.c
+++ b/kernel/locking/rtmutex_api.c
@@ -4,6 +4,14 @@
  */
 #include <linux/spinlock.h>
 #include <linux/export.h>
+#include <linux/mutex.h>
+
+#ifdef CONFIG_PREEMPT_RT
+unsigned long mutex_get_owner(struct mutex *lock)
+{
+	return (unsigned long)rt_mutex_owner(&lock->rtmutex);
+}
+#endif
 
 #define RT_MUTEX_BUILD_MUTEX
 #include "rtmutex.c"
