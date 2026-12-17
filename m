Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518759;
	b=aMw1cpCc3FGX28m2ihlZKmgcyqKaIQBw8qGuO3eTIA6t86mzbod4DGNADg+zZuMLYtrI
	 1jruad/w3hbB4h1EwRVC3zhf1vwcsgwtHlIi4SEwMOwtUjtjFAbKPhUxjHoA5ozwoOmiT
	 wabrQWaK+O3NuIT3FeFoDrhzUBsoT8ANmYK0MYF65TpH8xWX7s3nQrEPR0x5hmmqoNobc
	 xZYUa9Enbm+Mf2v3BECI9OTRDjKd3uMyH4YOAomC8eLm8WD3uWAwnLjE5gz/DtRQ/bICK
	 VX3VqsX4wxCMd/qU2Wq6hNcbdWXpEFMznUiVx8xp6+/ZnThyi9PQeEQfMCOqhkq4Y+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518759;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hnj5bkn45/Tbnw2tk91X9CLbO9hDsEsjnlXW1sTnr4k=;
	b=m53K7yEiAUNkfj5Olm1jb/2iHIx9Gtd64EpILplIE7IRizOxPgoy2X1reC8F77gEKLRy
	 sqLdbKPMuGZWGqS+8OI3MtUzAoOhKUGijpjfYf8sV9f/LNixCHUV+AfJh82qT1v9MnvWr
	 ckyXgnFWPQZ4SdUaMwPK0VsxayTZqJCL8Q8glVXf7OFGFyhyHJsxsWKIgY0f7y+o9bx68
	 uqoCr4sryTudSrume1bhBS5k9p+2hAVv48zPE4VYnEvQ4vpI95RAKB91FFCAIfNoXQ4HE
	 O+OLNqFMVBSJ52ivh2WoGu+lyMRCALw3FLjxZz3HBcpQZYC1XaNht9KnwVF37VqAKLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=S391AbGc;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5036606A31D
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 14:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5036606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=S391AbGc
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797518749; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Hnj5bkn45/Tbnw2tk91X9CLbO9hDsEsjnlXW1sTnr4k=;
	b=S391AbGcPfmGUYYy0IR7Y0sKeeFB8kcRRPyr53DDxC4Wg4ZNTqafRSzsQ7H5VKBB10KcEq/DA6DKVVpKkNiPM4KIrpsZgpjHPuEvYZbDgnNI/So1nl1e8dBZgYi4xc0o1FWK/UaJcJNOmWS9xB5RWQgsmhZkDWrxRlvhOxPGRZw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R421e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XHbphi7_1797518702;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XHbphi7_1797518702 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 22:45:48 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: seanjc@google.com,
	pbonzini@redhat.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	joro@8bytes.org,
	vasant.hegde@amd.com,
	suravee.suthikulpanit@amd.com,
	will@kernel.org,
	robin.murphy@arm.com
Cc: x86@kernel.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>
Subject: [PATCH 1/2] iommu/amd: Notify KVM when the guest APIC log overflows
Date: Thu, 17 Dec 2026 22:43:43 +0800
Message-ID: <20261217144344.508071-2-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261217144344.508071-1-guanghuifeng@linux.alibaba.com>
References: <20261217144344.508071-1-guanghuifeng@linux.alibaba.com>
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

When the GA log overflows, the IOMMU discards new log entries but still
updates the vAPIC backing page IRR (IOMMU spec 48882 Rev 3.10, MMIO
Offset 2020h[GALOverflow]), so the interrupt itself is not lost.  What
is lost is the wakeup notification carried by the discarded entry: the
target vCPU may be blocked and nothing tells KVM to wake it.
Restarting the log alone never recovers those wakeups, a gap left by
commit af47b0a24058 ("iommu/amd: Handle GALog overflows").

Add amd_iommu_register_ga_log_overflow_notifier() and route the GA
overflow_handler through a wrapper that restarts the log and then
notifies unconditionally: the callback runs after the restart attempt,
whether or not the log was successfully restarted, since the discarded
wakeups need compensating either way.  Only the GA path is wrapped.
The notifier is published with rcu_assign_pointer() and called under
rcu_read_lock(), so synchronize_rcu() in the unregister path waits for
in-flight threaded GA log IRQ handlers before the callback can
disappear.

Fixes: af47b0a24058 ("iommu/amd: Handle GALog overflows")
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/amd/iommu.c | 31 ++++++++++++++++++++++++++++++-
 include/linux/amd-iommu.h |  4 ++++
 2 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 0f04013f590d..4b43bc5680c0 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -25,6 +25,7 @@
 #include <linux/delay.h>
 #include <linux/amd-iommu.h>
 #include <linux/notifier.h>
+#include <linux/rcupdate.h>
 #include <linux/export.h>
 #include <linux/irq.h>
 #include <linux/irqchip/irq-msi-lib.h>
@@ -1053,6 +1054,34 @@ int amd_iommu_register_ga_log_notifier(int (*notifier)(u32))
 }
 EXPORT_SYMBOL(amd_iommu_register_ga_log_notifier);
 
+static void (* __rcu iommu_ga_log_overflow_notifier)(void);
+
+void amd_iommu_register_ga_log_overflow_notifier(void (*notifier)(void))
+{
+	rcu_assign_pointer(iommu_ga_log_overflow_notifier, notifier);
+	if (!notifier)
+		synchronize_rcu();
+}
+EXPORT_SYMBOL_GPL(amd_iommu_register_ga_log_overflow_notifier);
+
+static void iommu_notify_ga_log_overflow(void)
+{
+	void (*notifier)(void);
+
+	rcu_read_lock();
+	notifier = rcu_dereference(iommu_ga_log_overflow_notifier);
+	if (notifier)
+		notifier();
+	rcu_read_unlock();
+}
+
+static void amd_iommu_ga_log_overflow_handler(struct amd_iommu *iommu)
+{
+	amd_iommu_restart_ga_log(iommu);
+	/* Dropped entries still leave their interrupts pending in vAPIC IRR. */
+	iommu_notify_ga_log_overflow();
+}
+
 static void iommu_poll_ga_log(struct amd_iommu *iommu)
 {
 	u32 head, tail;
@@ -1169,7 +1198,7 @@ irqreturn_t amd_iommu_int_thread_galog(int irq, void *data)
 #ifdef CONFIG_IRQ_REMAP
 	amd_iommu_handle_irq(data, "GA", MMIO_STATUS_GALOG_INT_MASK,
 			     MMIO_STATUS_GALOG_OVERFLOW_MASK,
-			     iommu_poll_ga_log, amd_iommu_restart_ga_log);
+			     iommu_poll_ga_log, amd_iommu_ga_log_overflow_handler);
 #endif
 
 	return IRQ_HANDLED;
diff --git a/include/linux/amd-iommu.h b/include/linux/amd-iommu.h
index 5c9dcf720f84..dd3df4bbfaea 100644
--- a/include/linux/amd-iommu.h
+++ b/include/linux/amd-iommu.h
@@ -29,6 +29,7 @@ static inline void amd_iommu_detect(void) { }
 
 /* IOMMU AVIC Function */
 extern int amd_iommu_register_ga_log_notifier(int (*notifier)(u32));
+void amd_iommu_register_ga_log_overflow_notifier(void (*notifier)(void));
 
 extern int amd_iommu_update_ga(void *data, int cpu, bool ga_log_intr);
 extern int amd_iommu_activate_guest_mode(void *data, int cpu, bool ga_log_intr);
@@ -42,6 +43,9 @@ amd_iommu_register_ga_log_notifier(int (*notifier)(u32))
 	return 0;
 }
 
+static inline void
+amd_iommu_register_ga_log_overflow_notifier(void (*notifier)(void)) { }
+
 static inline int amd_iommu_update_ga(void *data, int cpu, bool ga_log_intr)
 {
 	return 0;
-- 
2.43.7

