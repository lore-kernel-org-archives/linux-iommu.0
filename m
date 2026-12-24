Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122102;
	b=v2CtO9YVg+6nNh6SgTAFcTSGvGAuquGFXMsIg5EJpCT2TiGT9FA58pKzml/vW21RLC3G
	 xVff7AUK/9nHJHDPizSFVO4UUcguD/xQz62Lda8JLiUKQth51/RlLeoBETapYFqqqRFz6
	 /VXEy9Vy7lbXOlbHpTQ9B0h9ekmmzJAo4ESwaY6/iRZ2V2yrXf5fMvwp38qoyb1Q59yyD
	 fRypvv+XTSAM8BDB/r4bDa4Qv8OzRzztPh1THNvyKgRgIs84xgoLujGWbx0ew6Y2699yM
	 yjQNRvb/4iWGDKgVnMrFn08Wjn37NYR12qg5KjEhCF6HuMxUcnVF4uDVbTMfNto9oHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122102;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eZNPdGRt76C/L0mATfNRef0Kf0hTJJxfjJDh7442gzU=;
	b=GiHmSINT8Xe6ywSJ6ZAl4CLl/LjVxLyzdRZdpcxX2GobYBXYNPvpAP10+VlL1gTrkrFS
	 ZESvB842lcxx9glkh27aMA71dl9C5ZJRiB2r3sJgUZhioU/4+WY1/iO90RYukcLosq8hz
	 fkpWgIylD9LGaSwro/rPJayXc/S/Oz9g113/2YUeZ3hDj2hs4cA9aCzxE67SEbqUDP/uZ
	 asUiztlhGFfzgWSZJT4E2G5UBbW3GYQOh9YTRU6iHEWwZowEjDIWKJ4/ZzcHtjNmo7p7b
	 F8uCYbXl8q1/7/FpmsDeM1r1wuSuEGi6fSbF9rq190CBMfhrzsEjTRxOcHg19K/Oa2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=BhV+L74c;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F9F606A322
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 14:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F9F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=BhV+L74c
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798122097; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=eZNPdGRt76C/L0mATfNRef0Kf0hTJJxfjJDh7442gzU=;
	b=BhV+L74cg3wW9LBzZWCB69DbflulonVyhakq0VHkr+msdBEYhCWdoRN0jzv2xx8vXfYv0JcncSCBkdFikEKrtzpNFvlahvcl8cqT6QGTtOIi7CcIgDumKhviiZ88pDfnjCVeinGIt3NP5s0zfrYb190KXQXGUzCAGpS0Gxmh1fk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=18;SR=0;TI=SMTPD_---0XITJp7l_1798122096;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XITJp7l_1798122096 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 22:21:36 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: sarunkod@amd.com
Cc: bp@alien8.de,
	dave.hansen@linux.intel.com,
	guanghuifeng@linux.alibaba.com,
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
Subject: [PATCH v3 1/2] iommu/amd: Notify KVM when the guest APIC log overflows
Date: Thu, 24 Dec 2026 22:21:03 +0800
Message-ID: <20261224142104.411607-2-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261224142104.411607-1-guanghuifeng@linux.alibaba.com>
References: <20261224142104.411607-1-guanghuifeng@linux.alibaba.com>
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

