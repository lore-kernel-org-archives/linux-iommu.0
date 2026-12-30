Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624883;
	b=euMN50xwlzMVeW3tXPuEDX8zMhXIXEbAbLuuhub2gyAobAwCl9tt/4lUwVnZNYXq8SfK
	 CkXKJ62W5Y1XujoVOoDz48gZsVQYweT1qcJJDK/GrLTpechtRu8srGGhphQ/Rg5KtpkpP
	 6yradDS14fFfgoM6yW/tFxoFncmOIkgtMierf5+GMPWiz4jhiVKG7RP3fgQOiJiKAGi4d
	 PwrJynDLfcGjQCS/wj39oBUnZl5eLYGzbBho/H6NTLvhErYSaVEMqbZLxtyyjkwhSvsI0
	 oCxaH6m8Fc5jO5bpGDcgkagY52nIm6ym5VqEkMJutfMw3gbySqyZptPmk6V764KbZBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624883;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3NCEn8WbhRmCTs1KOZAw8FEhX+Z+pn28CXMkwzoLHqM=;
	b=qsEVtqS+y9aeJ2Rdbd8jpMVIwi08q18bTQO5vbP98zsoLTHTeKMQhiLZe2cFUvHs4uWQ
	 m76zzvwrVWRbqC6AU2KylTVodKm+kO0PFdXCPXCwBQSg0ahuusBYgp8SBoD+WrpUiO0Fu
	 K0PegJh+shC78sdI9Aj6Sj/yoHats+MLnmsPmu5brijc+S5Y1a9IhdNsQi95NQzlk4pwz
	 nTnISDrxzzgOJ4dOjNdmK0givHBpR4D3/qj09+8XzTn4suP5yY+0hxRDIGlEa5Di6qaNI
	 gsAk+JgD8abTAu77GJG0xQkXaaQZP/SQYBWJwff9gwZagnXSJxipj/iOakwA4IAUSbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oFfLJlv+;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D428606A682
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 10:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D428606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oFfLJlv+
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798624880; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=3NCEn8WbhRmCTs1KOZAw8FEhX+Z+pn28CXMkwzoLHqM=;
	b=oFfLJlv+JfiRpgyX5OL4eshBD9w082KzwqzUCWIKw2Hyac128ADHaGm5xBhbEbDvO6em6VUiTi82aEc62to1REnPfJXTxTP6sQtje4HF9F79CphgEPwHs5CN1rQqsPr7OBYA5FsEp/bU10XmBTgnGA+4xBhjWIow20SUZ3mqp4k=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R631e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XJ5Aqn-_1798624879;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XJ5Aqn-_1798624879 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 18:01:19 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: ankit.soni@amd.com
Cc: guanghuifeng@linux.alibaba.com,
	iommu@lists.linux.dev,
	joro@8bytes.org,
	linux-kernel@vger.kernel.org,
	robin.murphy@arm.com,
	suravee.suthikulpanit@amd.com,
	vasant.hegde@amd.com,
	will@kernel.org
Subject: [PATCH v2 1/2] iommu/amd: Fix spurious IRQ disable from high-rate log MSIs
Date: Wed, 30 Dec 2026 18:00:48 +0800
Message-ID: <20261230100049.48356-2-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261230100049.48356-1-guanghuifeng@linux.alibaba.com>
References: <mhrnh7cyat4cdc2rkouvrrcowjug2fwgu52jqt5rahzlpe24kd@cgiv6yo2tlqb>
 <20261230100049.48356-1-guanghuifeng@linux.alibaba.com>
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

The log interrupt status bits (EvtInt, PPRInt, GAInt) gate MSIs on
0->1 edges. amd_iommu_handle_irq() clears the status up front and then
drains the log in an unbounded loop. Under high-rate logging (e.g.
AVIC GALog entries for non-running vCPUs), entries arriving mid-drain
raise intermediate MSIs that count as unhandled while the previous
thread callback is still running, so threads_handled stalls and the
spurious detector eventually disables the IRQ ("nobody cared"),
permanently for a dedicated IntCapXT IRQ.

Rework the handler into bounded passes that keep the edge gate closed:
the INT bits stay set while work remains -- a non-empty ring or a set
overflow -- reducing the hard MSIs raised while the thread runs, and
each pass returns IRQ_HANDLED so threads_handled advances batch by
batch. The thread is re-kicked via irq_wake_thread(), bypassing the
spurious accounting. Each pass drains at most one ring capacity from a
tail snapshot fixed at entry. Only once the ring is empty and no
overflow remains is the stale INT W1C'd to re-arm the edge gate; the
ERBT1312 readback and a zero-budget ring probe after that W1C close
the probe->W1C gap, including a backlog whose notification an earlier
quiescent W1C removed. The sampled overflow is W1C'd and the restart
run as one unit after the drain, as the spec orders.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/amd/amd_iommu.h |   2 +-
 drivers/iommu/amd/iommu.c     | 149 ++++++++++++++++++++++++----------
 drivers/iommu/amd/ppr.c       |  27 ++++--
 3 files changed, 129 insertions(+), 49 deletions(-)

diff --git a/drivers/iommu/amd/amd_iommu.h b/drivers/iommu/amd/amd_iommu.h
index 76cb2f99f9c8..6e817735e4d3 100644
--- a/drivers/iommu/amd/amd_iommu.h
+++ b/drivers/iommu/amd/amd_iommu.h
@@ -86,7 +86,7 @@ void __init amd_iommu_sva_fault_pgd_free(void);
 int __init amd_iommu_alloc_ppr_log(struct amd_iommu *iommu);
 void __init amd_iommu_free_ppr_log(struct amd_iommu *iommu);
 void amd_iommu_enable_ppr_log(struct amd_iommu *iommu);
-void amd_iommu_poll_ppr_log(struct amd_iommu *iommu);
+bool amd_iommu_poll_ppr_log(struct amd_iommu *iommu, unsigned int budget);
 void amd_iommu_drain_ppr_log(struct iommu_dev_data *dev_data);
 int amd_iommu_complete_ppr(struct amd_iommu *iommu, u16 devid, u32 pasid,
 			   int status, int tag, bool gn);
diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 82217d28f12b..280bbb1eea1c 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -994,21 +994,30 @@ static void iommu_print_event(struct amd_iommu *iommu, void *__evt)
 		memset(__evt, 0, 4 * sizeof(u32));
 }
 
-static void iommu_poll_events(struct amd_iommu *iommu)
+/*
+ * Bounded drain of the tail snapshot; @budget == 0 is a side-effect-free
+ * probe of head != tail. Returns whether entries remain.
+ */
+static bool iommu_poll_events(struct amd_iommu *iommu, unsigned int budget)
 {
 	u32 head, tail;
 
+	if (!iommu->evt_buf)
+		return false;
+
 	head = readl(iommu->mmio_base + MMIO_EVT_HEAD_OFFSET);
 	tail = readl(iommu->mmio_base + MMIO_EVT_TAIL_OFFSET);
 
-	while (head != tail) {
+	while (head != tail && budget) {
 		iommu_print_event(iommu, iommu->evt_buf + head);
 
 		/* Update head pointer of hardware ring-buffer */
 		head = (head + EVTLOG_ENTRY_SIZE) % amd_iommu_evtlog_size;
 		writel(head, iommu->mmio_base + MMIO_EVT_HEAD_OFFSET);
+		budget--;
 	}
 
+	return head != tail;
 }
 
 #ifdef CONFIG_IRQ_REMAP
@@ -1030,14 +1039,21 @@ int amd_iommu_register_ga_log_notifier(int (*notifier)(u32))
 }
 EXPORT_SYMBOL(amd_iommu_register_ga_log_notifier);
 
-static void iommu_poll_ga_log(struct amd_iommu *iommu)
+/*
+ * Bounded drain of the tail snapshot; @budget == 0 is a side-effect-free
+ * probe of head != tail. Returns whether entries remain.
+ */
+static bool iommu_poll_ga_log(struct amd_iommu *iommu, unsigned int budget)
 {
 	u32 head, tail;
 
+	if (!iommu->ga_log)
+		return false;
+
 	head = readl(iommu->mmio_base + MMIO_GA_HEAD_OFFSET);
 	tail = readl(iommu->mmio_base + MMIO_GA_TAIL_OFFSET);
 
-	while (head != tail) {
+	while (head != tail && budget) {
 		volatile u64 *raw;
 		u64 log_entry;
 
@@ -1070,7 +1086,10 @@ static void iommu_poll_ga_log(struct amd_iommu *iommu)
 		default:
 			break;
 		}
+		budget--;
 	}
+
+	return head != tail;
 }
 
 static void
@@ -1088,59 +1107,102 @@ static inline void
 amd_iommu_set_pci_msi_domain(struct device *dev, struct amd_iommu *iommu) { }
 #endif /* !CONFIG_IRQ_REMAP */
 
-static void amd_iommu_handle_irq(void *data, const char *evt_type,
+/*
+ * The log INT bit gates MSIs on 0->1 edges. Keep it set while work remains
+ * so entries published mid-drain do not re-open the edge gate and raise a
+ * hard MSI counted unhandled while this thread runs. Each pass drains at
+ * most @budget entries from the tail snapshot fixed at entry; the thread
+ * returns IRQ_HANDLED so threads_handled advances batch by batch. INT is
+ * W1C'd only once the ring is empty and no overflow remains, re-arming the
+ * edge gate.
+ */
+static void amd_iommu_handle_irq(int irq, void *data, const char *evt_type,
 				 u32 int_mask, u32 overflow_mask,
-				 void (*int_handler)(struct amd_iommu *),
+				 unsigned int budget,
+				 bool (*int_handler)(struct amd_iommu *,
+						     unsigned int),
 				 void (*overflow_handler)(struct amd_iommu *))
 {
 	struct amd_iommu *iommu = (struct amd_iommu *) data;
 	u32 status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
 	u32 mask = int_mask | overflow_mask;
 
-	while (status & mask) {
-		/*
-		 * Clear only the status bits observed in this round.  The log
-		 * overflow bits are RW1C; clearing one unconditionally here
-		 * would drop an overflow that hardware set between the readl()
-		 * above and this write, without ever running overflow_handler().
-		 * Leaving such a bit asserted lets the existing ERBT1312
-		 * read-back below re-observe it and re-enter the loop so
-		 * overflow_handler() runs.  This matters most for the GA log,
-		 * whose GALOverflow bit generates no interrupt of its own, so a
-		 * dropped overflow can otherwise halt GA logging permanently.
-		 */
-		writel(status & mask, iommu->mmio_base + MMIO_STATUS_OFFSET);
+	/*
+	 * Enter on a sampled status bit, or on a zero-status backlog whose
+	 * notification an earlier quiescent W1C removed (budget-0 probe).
+	 */
+	if (!(status & mask) && (!int_handler || !int_handler(iommu, 0)))
+		return;
 
-		if (int_handler) {
-			pr_devel("Processing IOMMU (ivhd%d) %s Log\n",
-				 iommu->index, evt_type);
-			int_handler(iommu);
-		}
+	/* Closed gate: INT stays set; drain the fixed tail snapshot. */
+	if (int_handler) {
+		pr_devel("Processing IOMMU (ivhd%d) %s Log\n",
+			 iommu->index, evt_type);
+		int_handler(iommu, budget);
+	}
 
-		if ((status & overflow_mask) && overflow_handler)
+	/*
+	 * Service the sampled OVERFLOW as one unit after the drain freed ring
+	 * space: the spec orders head/tail adjustment before the W1C and
+	 * re-enable, and restart assumes the entries are already consumed. W1C
+	 * first releases the write inhibition without re-opening the INT edge
+	 * (GALOverflow raises no MSI); restart then re-enables a halted log. An
+	 * overflow set after the restart is left for the readback below.
+	 */
+	if (status & overflow_mask) {
+		writel(status & overflow_mask,
+		       iommu->mmio_base + MMIO_STATUS_OFFSET);
+		if (overflow_handler)
 			overflow_handler(iommu);
+	}
 
-		/*
-		 * Hardware bug: ERBT1312
-		 * When re-enabling interrupt (by writing 1
-		 * to clear the bit), the hardware might also try to set
-		 * the interrupt bit in the event status register.
-		 * In this scenario, the bit will be set, and disable
-		 * subsequent interrupts.
-		 *
-		 * Workaround: The IOMMU driver should read back the
-		 * status register and check if the interrupt bits are cleared.
-		 * If not, driver will need to go through the interrupt handler
-		 * again and re-clear the bits
-		 */
-		status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
+	/*
+	 * Work remains if an overflow is set or the ring is non-empty; a set INT
+	 * alone is the closed gate, not work, so it must not force a re-kick.
+	 * irq_wake_thread() re-kicks the thread bypassing the spurious accounting.
+	 */
+	status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
+	if ((status & overflow_mask) || (int_handler && int_handler(iommu, 0))) {
+		cond_resched();
+		irq_wake_thread(irq, iommu);
+		return;
+	}
+
+	/*
+	 * Quiescent: a set INT is now a stale notification. W1C only the INT bits
+	 * to re-arm the 0->1 edge gate; OVERFLOW is serviced above, never here.
+	 */
+	writel(status & int_mask, iommu->mmio_base + MMIO_STATUS_OFFSET);
+
+	/*
+	 * Hardware bug: ERBT1312
+	 * When re-enabling interrupt (by writing 1
+	 * to clear the bit), the hardware might also try to set
+	 * the interrupt bit in the event status register.
+	 * In this scenario, the bit will be set, and disable
+	 * subsequent interrupts.
+	 *
+	 * Workaround: The IOMMU driver should read back the
+	 * status register and check if the interrupt bits are cleared.
+	 * If not, the handler has to run again to re-clear the bits.
+	 */
+	status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
+	/*
+	 * Re-probe after the W1C to close the probe->W1C gap: an entry published
+	 * in between raised no edge (INT was set) and its notification was just
+	 * removed, so catch it here; a later entry raises a fresh 0->1 edge.
+	 */
+	if ((status & mask) || (int_handler && int_handler(iommu, 0))) {
+		cond_resched();
+		irq_wake_thread(irq, iommu);
 	}
 }
 
 irqreturn_t amd_iommu_int_thread_evtlog(int irq, void *data)
 {
-	amd_iommu_handle_irq(data, "Evt", MMIO_STATUS_EVT_INT_MASK,
+	amd_iommu_handle_irq(irq, data, "Evt", MMIO_STATUS_EVT_INT_MASK,
 			     MMIO_STATUS_EVT_OVERFLOW_MASK,
+			     amd_iommu_evtlog_size / EVTLOG_ENTRY_SIZE,
 			     iommu_poll_events, amd_iommu_restart_event_logging);
 
 	return IRQ_HANDLED;
@@ -1148,8 +1210,9 @@ irqreturn_t amd_iommu_int_thread_evtlog(int irq, void *data)
 
 irqreturn_t amd_iommu_int_thread_pprlog(int irq, void *data)
 {
-	amd_iommu_handle_irq(data, "PPR", MMIO_STATUS_PPR_INT_MASK,
+	amd_iommu_handle_irq(irq, data, "PPR", MMIO_STATUS_PPR_INT_MASK,
 			     MMIO_STATUS_PPR_OVERFLOW_MASK,
+			     amd_iommu_pprlog_size / PPRLOG_ENTRY_SIZE,
 			     amd_iommu_poll_ppr_log, amd_iommu_restart_ppr_log);
 
 	return IRQ_HANDLED;
@@ -1158,8 +1221,8 @@ irqreturn_t amd_iommu_int_thread_pprlog(int irq, void *data)
 irqreturn_t amd_iommu_int_thread_galog(int irq, void *data)
 {
 #ifdef CONFIG_IRQ_REMAP
-	amd_iommu_handle_irq(data, "GA", MMIO_STATUS_GALOG_INT_MASK,
-			     MMIO_STATUS_GALOG_OVERFLOW_MASK,
+	amd_iommu_handle_irq(irq, data, "GA", MMIO_STATUS_GALOG_INT_MASK,
+			     MMIO_STATUS_GALOG_OVERFLOW_MASK, GA_LOG_ENTRIES,
 			     iommu_poll_ga_log, amd_iommu_restart_ga_log);
 #endif
 
diff --git a/drivers/iommu/amd/ppr.c b/drivers/iommu/amd/ppr.c
index 6d4b29905d40..b3c269af36af 100644
--- a/drivers/iommu/amd/ppr.c
+++ b/drivers/iommu/amd/ppr.c
@@ -203,7 +203,12 @@ static void iommu_call_iopf_notifier(struct amd_iommu *iommu, u64 *raw)
 	pci_dev_put(pdev);
 }
 
-static void __amd_iommu_poll_ppr_log(struct amd_iommu *iommu)
+/*
+ * Bounded drain of the tail snapshot; @budget == 0 is a side-effect-free
+ * probe of head != tail. Returns whether entries remain.
+ */
+static bool __amd_iommu_poll_ppr_log(struct amd_iommu *iommu,
+				     unsigned int budget)
 {
 	u32 head, tail;
 
@@ -212,7 +217,7 @@ static void __amd_iommu_poll_ppr_log(struct amd_iommu *iommu)
 	head = readl(iommu->mmio_base + MMIO_PPR_HEAD_OFFSET);
 	tail = readl(iommu->mmio_base + MMIO_PPR_TAIL_OFFSET);
 
-	while (head != tail) {
+	while (head != tail && budget) {
 		volatile u64 *raw;
 		u64 entry[2];
 		int i;
@@ -249,14 +254,24 @@ static void __amd_iommu_poll_ppr_log(struct amd_iommu *iommu)
 
 		/* Handle PPR entry */
 		iommu_call_iopf_notifier(iommu, entry);
+		budget--;
 	}
+
+	return head != tail;
 }
 
-void amd_iommu_poll_ppr_log(struct amd_iommu *iommu)
+bool amd_iommu_poll_ppr_log(struct amd_iommu *iommu, unsigned int budget)
 {
+	bool ret;
+
+	if (!iommu->ppr_log)
+		return false;
+
 	mutex_lock(&iommu->ppr_lock);
-	__amd_iommu_poll_ppr_log(iommu);
+	ret = __amd_iommu_poll_ppr_log(iommu, budget);
 	mutex_unlock(&iommu->ppr_lock);
+
+	return ret;
 }
 
 /*
@@ -271,7 +286,9 @@ void amd_iommu_drain_ppr_log(struct iommu_dev_data *dev_data)
 		return;
 
 	mutex_lock(&iommu->ppr_lock);
-	__amd_iommu_poll_ppr_log(iommu);
+	/* The tail snapshot holds at most capacity - 1 entries. */
+	__amd_iommu_poll_ppr_log(iommu,
+				 amd_iommu_pprlog_size / PPRLOG_ENTRY_SIZE);
 	mutex_unlock(&iommu->ppr_lock);
 
 	iopf_queue_flush_dev(dev_data->dev);

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.7

