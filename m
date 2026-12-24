Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099694;
	b=2OrYyZ8Y1Gxcz2NaLqWlInvVmbQfJtQ1KXY/bcuolHnQv7PH1q3JzBUOBYRoAXUQxD9W
	 7jOM5NmrgR9IHzTFGLr2tk6mowyBPeowlN407AE6Xro5YL3dLCGocKzJVuw35YuCB79pA
	 IpgB/aNXi5Rzb6rJReX+ARbQpvwA/CaeECmC4dPsP1AiUHIjsGqxKlDjVRsgt0rKrv818
	 Y0WUZzQzlgDKKdlw5nRAR8UqVCNi0XsKank511IDJRyl/qGH+83/uuVQ0Z0tuyAWB81Xh
	 uavKJJ93psTN5JPve5mZJLef8mAo1zmr0+8ol+Wv8zUEdHmw+gVPO2FxL+NmU433DSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099694;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N48c+WTFKwGlFDxuzTxeGV7RnaTEKsJCEYNXPJ89vLI=;
	b=dc3cNVcY4P9+oqd9OCnh6E0qHy0l+GALMn2TBNKhhhpI6t3PpqJuQLBVR1KOZkIYHX6l
	 I+tXoUKxKl9FTQQkN3aqvcNrQ+8+MagzrwS4zCZHcWzn806sTpri3AQlRL3WKPGSSdK/m
	 vBIZJmKRHDDSXOVscy/Lpu+mu1BFkjNpVBstfHgxeyffKJt0RIwurK50S8jdihy0LoPM2
	 3BOH1K/U1UkjKz7S8Xo1tVkZK9h6tRMYRfPhAsquVZoNiu/uFVsXwNsF6wSeEkS21RvTf
	 qCRQ4UF4Hbv517AT9wKipsXW234YcFwvywxBgfUcjwEOhNmTshJfgrWhbs+FQIoRudA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=dabrhQm9;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4578B606A33A
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 08:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4578B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=dabrhQm9
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798099684; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=N48c+WTFKwGlFDxuzTxeGV7RnaTEKsJCEYNXPJ89vLI=;
	b=dabrhQm9RRLdnKeX8SNVpSYghI/WsEziV8KKpUeyZgGCfeqjJ0swG4vi1hQUs1ITHFAARf8lAXbEDrzC/9cZnCdVa9do9Knqg1WisDW+rAkhRx67zMa9AQtAGupw+ipncijK4XmmEVTcbiphP9NI51n8tYV0+K2q4BFAhkDoP3I=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R311e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XIQNJu5_1798099682;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XIQNJu5_1798099682 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 16:08:02 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: guanghuifeng@linux.alibaba.com
Cc: bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	iommu@lists.linux.dev,
	joro@8bytes.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mingo@redhat.com,
	pbonzini@redhat.com,
	robin.murphy@arm.com,
	seanjc@google.com,
	suravee.suthikulpanit@amd.com,
	tglx@kernel.org,
	vasant.hegde@amd.com,
	will@kernel.org,
	x86@kernel.org
Subject: [PATCH v2 1/2] iommu/amd: Notify KVM when the guest APIC log overflows
Date: Thu, 24 Dec 2026 16:07:18 +0800
Message-ID: <20261224080719.180959-2-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261224080719.180959-1-guanghuifeng@linux.alibaba.com>
References: <20261217144344.508071-3-guanghuifeng@linux.alibaba.com>
 <20261224080719.180959-1-guanghuifeng@linux.alibaba.com>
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

Add amd_iommu_register_ga_log_overflow_notifier() and wrap the GA
overflow handler to notify KVM unconditionally after the restart
attempt, so the discarded wakeups are compensated either way.  The
notifier is RCU-protected, and synchronize_rcu() in the unregister path
waits for in-flight GA log IRQ handlers before the callback goes away.

Fixes: af47b0a24058 ("iommu/amd: Handle GALog overflows")
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
v2:
- Move __rcu onto the pointer type to fix sparse address-space warnings
  on rcu_assign_pointer()/rcu_dereference() (kernel test robot).
- Add Reported-by/Closes trailers for the sparse report.
- Simplify commit message.

 drivers/iommu/amd/iommu.c | 31 ++++++++++++++++++++++++++++++-
 include/linux/amd-iommu.h |  4 ++++
 2 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 82217d28f12b..25246231ea2e 100644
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
@@ -1030,6 +1031,34 @@ int amd_iommu_register_ga_log_notifier(int (*notifier)(u32))
 }
 EXPORT_SYMBOL(amd_iommu_register_ga_log_notifier);
 
+static void (__rcu *iommu_ga_log_overflow_notifier)(void);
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
@@ -1160,7 +1189,7 @@ irqreturn_t amd_iommu_int_thread_galog(int irq, void *data)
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

