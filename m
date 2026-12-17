Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496581;
	b=HW5oCIWlYkzZFzuSBj1enUVkGQuUSVxPu/aOQ10unwVYhqA1nFRRoNVR7MDm9suyVVJd
	 yR5dbW6NJjdIEELKRur5dxfwJsrvOV2vwOJzbO7F54RaaaH9SF4mtFGWb1KOBypMxPWKs
	 SC+JRVonfYEeAQvZCh1tAG9VzU+w+kUePY57awesAD/P8Pqyo1lztO9GpqdQb7c3mkNL3
	 LEsmlPC+ePY6ZwxdZeWMANXXnvDRSd4leK1JkQFWHv6r9bqnMSRQf5oMxOU1beTzBhnoe
	 WhHm7c5S2ddxFSO8TqhBXMwfDd+JkZyj2u52XXXwiMBV+w6xV100sxTpOJQHC+P7+iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XIJ9o9Owe7HW6VTE3iFb9q9oaa3UdRJoeua3Ga8+iK8=;
	b=bVqagV7M9fENyWSEz9P1fkCeICoKqYoP6/di7sIcff5w7XIzxdUtOpHJE69GgqM6vvg+
	 Oz9vVcnWGhQWHhTWYYS0TXRw1SGFE1sYk7b/iCWl4wDF/EFJeo91bi8Zilzg9E4p8WvLY
	 DKxhyp7u8MypZDnxpfXSOpirz1TrCy6LgmtG5Vw4smdpj98IvpiUZ4CPaCZuRPpMV3zMM
	 NG0l1Qb8cKoxJsyT+ML0054tlda13s00wOTT4Do2bRKEAMRe0OGzqHs5IWkzAPm5thicC
	 a7K3QtQURoezAUx1GTmV3wCsgd92zHOVAFFGUSNI653ZbeI+tzGlI5xPTbRbfa1ushg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D3K7pZlO;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8721E606A6B3
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 08:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8721E606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D3K7pZlO
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so558937c88.1
        for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 00:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496580; x=1798101380; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XIJ9o9Owe7HW6VTE3iFb9q9oaa3UdRJoeua3Ga8+iK8=;
        b=D3K7pZlOIixf8XJnfV8KyErdWnhX2vh52KAWecp/1sgWlhjvY4mOu91kuazE7xPVAs
         gV5dVbSFfAsctjFXQnnFNvdzrKHiUzReMsCGk024Td+PT/BT4f2bM99ed1L/NG4E2A0W
         QHLvfwzkcawmMnj7Djm/MnZROYLpAmL2nvpQU58W4TSezWk0XzBwuw4F12G+xXT4xsYh
         L14DwOfcGpGRCxYbH06JeHNYlDGWktiQTnOLCPhNwdRPnbeTn+uRgIznUZHEDiKs4Zza
         BmD26zGSdRKsMAKeiIs+yUAKibMNqZuvwug/WcUDabTcBIv6LrywpQQk0F6Y5hpLIaNe
         GVEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496580; x=1798101380;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XIJ9o9Owe7HW6VTE3iFb9q9oaa3UdRJoeua3Ga8+iK8=;
        b=meofqsUp9rvomEy1UB1ItzC9PchSPix8+HEh8cyvlloaipV2IMMGHSUsGHqMWMGVqH
         cU7hyjXj4rwrrALj34c8F5LLklWI5HpCKzFTYa7gzUP1csoJv/ZOH48h0BOyAS5DlqIG
         yvXVrDsHe26P3G74Jy1/tlyCd7itE8dHouwrRtMsOBsUkKW/ZcR6DUkfU46VntrnFLDM
         UBZejB/YZm9rQUp/reEcqAbAqabAgmncf2/8D7JrXHU1wbw51NpaDx/sDstZsbn97Egn
         4hza2aXWRI9lbQ6u/Ofy+6jjXmKcYtFtLZk/XPP89Ruyxpe05K53dEwgiehtVvbplVay
         y4hw==
X-Forwarded-Encrypted: i=1; AL+hErHLdBbucmI3pcQt0Os0UNA0H8LJrHBd1amwWScLu43t11DjLKF0sdJPgmSsywBwpSqMrYwGQA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFmDhhFTK1hpc9cFfqnGHgjn4xpozrw0zPRnhVeQC1vnI8bpez9
	wPiUehRYA3bj6RubatTdbe1rr59eh0cZ3Po5scKArqS6aJOOZMSRNnz/
X-Gm-Gg: AZFdTZdTydbFohXYPLh3JTCwaqFu3x5qUZi4yXzhGmyYXppS8e59fQ03IJ+Wj9GwUio
	Ddq9t3lTQyHpBBTOEGnruZV6MlX9QBbLaq0N77jkasp6aYqyy+gAfH4fcD3vIj7IFCzo+4s4eDR
	xmjsVH7xt0957+BOgA2B3NXUHqEA1gQAXu+mrxT1GxP+RexFh8S8E97Oo1RH22X9gegSOuDgoch
	LTtiupaWfNcjRKgbOUOdSGtR/Rc39iL2V2IxAlLc7DFpEsa/rcsIgNvfQU0xMs/CIpdwnfS6eqD
	9jnHhkVtFXgrhdS7AqmCNqSAELcFAyOFBKM35b2dEii4VWreSH6/FmPc6Jk8e1a+GI9NtJSsGzE
	YerEt7G3AUrca1OFQJyu6NhwMQrr4LsbEBab35Vius3/8jDGNt6w+F9FVaoWrymjY6/1zQEQWj7
	v3k2oK/PZB+PrrFbpNgIhgai7/1wCOUo+YO++kodJIpVEJBzd0Ha4EdJVou3myBVNRlFOlyOsUw
	MyI3lG6f8DUTgAUgKSZYFynqD3wLkIWHOBbgYeq7ikoalWADQ7M9gPwWAbyEze7b43gS+0/cBPp
	B6tCYl6KEJR+agYxU2qYiabHQYx3Q/+O9UixpL72jzkJ7tXABIW4RIA8Obk=
X-Received: by 2002:a05:7023:c9c7:10b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1bc09484698mr1016449c88.19.1797496579156;
        Thu, 17 Dec 2026 00:36:19 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm16439235c88.8.2026.12.17.00.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:36:18 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Joerg Roedel <joro@8bytes.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	David Woodhouse <dwmw2@infradead.org>
Cc: Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Fenghua Yu <fenghua.yu@intel.com>,
	iommu@lists.linux.dev,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] iommu/vt-d: convert latency_lock to raw_spinlock_t
Date: Thu, 17 Dec 2026 16:36:05 +0800
Message-Id: <20261217083605.3841096-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

modify_irte() and intel_free_irq_resources() hold raw_spinlock_t
irq_2_ir_lock while calling qi_flush_iec() -> qi_submit_sync() ->
dmar_latency_update(), which acquires latency_lock. Because latency_lock
is a sleeping spinlock_t on PREEMPT_RT kernels, enabling DMAR latency
monitoring and changing IRQ affinity triggers an invalid wait context bug:

  [ BUG: Invalid wait context ]
  init/104 is trying to lock:
  (latency_lock){....}-{3:3}, at: dmar_latency_update+0x33/0xe0
  locks held by init/104: 3, on CPU#0:
   #0: (sb_writers#3){.+.+}-{0:0}, at: ksys_write+0x66/0xe0
   #1: (&irq_desc_lock_class){-.-.}-{2:2}, at: irq_set_affinity+0x29/0x60
   #2: (irq_2_ir_lock){....}-{2:2}, at: modify_irte.isra.0+0x3f/0x160
  Call Trace:
   dmar_latency_update+0x33/0xe0
   qi_submit_sync+0xb62/0xc00
   modify_irte.isra.0+0xf8/0x160
   intel_ir_set_affinity+0x94/0xb0

Convert latency_lock to raw_spinlock_t and move the GFP_ATOMIC
perf_statistic allocation in dmar_latency_enable() outside the raw
spinlock (callers in debugfs.c hold rcu_read_lock()). All remaining
critical sections under latency_lock only update or format a small
fixed-size statistics array.

Fixes: 55ee5e67a59a ("iommu/vt-d: Add common code for dmar latency performance monitors")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/iommu/intel/perf.c | 38 +++++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/drivers/iommu/intel/perf.c b/drivers/iommu/intel/perf.c
index bec98dc..d26e6ac 100644
--- a/drivers/iommu/intel/perf.c
+++ b/drivers/iommu/intel/perf.c
@@ -13,7 +13,7 @@
 #include "iommu.h"
 #include "perf.h"
 
-static DEFINE_SPINLOCK(latency_lock);
+static DEFINE_RAW_SPINLOCK(latency_lock);
 
 bool dmar_latency_enabled(struct intel_iommu *iommu, enum latency_type type)
 {
@@ -24,21 +24,24 @@ bool dmar_latency_enabled(struct intel_iommu *iommu, enum latency_type type)
 
 int dmar_latency_enable(struct intel_iommu *iommu, enum latency_type type)
 {
-	struct latency_statistic *lstat;
+	struct latency_statistic *lstat, *new_lstat = NULL;
 	unsigned long flags;
 	int ret = -EBUSY;
 
 	if (dmar_latency_enabled(iommu, type))
 		return 0;
 
-	spin_lock_irqsave(&latency_lock, flags);
+	if (!READ_ONCE(iommu->perf_statistic)) {
+		new_lstat = kzalloc_objs(*new_lstat, DMAR_LATENCY_NUM,
+					 GFP_ATOMIC);
+		if (!new_lstat)
+			return -ENOMEM;
+	}
+
+	raw_spin_lock_irqsave(&latency_lock, flags);
 	if (!iommu->perf_statistic) {
-		iommu->perf_statistic = kzalloc_objs(*lstat, DMAR_LATENCY_NUM,
-						     GFP_ATOMIC);
-		if (!iommu->perf_statistic) {
-			ret = -ENOMEM;
-			goto unlock_out;
-		}
+		WRITE_ONCE(iommu->perf_statistic, new_lstat);
+		new_lstat = NULL;
 	}
 
 	lstat = iommu->perf_statistic;
@@ -48,8 +51,9 @@ int dmar_latency_enable(struct intel_iommu *iommu, enum latency_type type)
 		lstat[type].counter[COUNTS_MIN] = UINT_MAX;
 		ret = 0;
 	}
-unlock_out:
-	spin_unlock_irqrestore(&latency_lock, flags);
+	raw_spin_unlock_irqrestore(&latency_lock, flags);
+
+	kfree(new_lstat);
 
 	return ret;
 }
@@ -62,9 +66,9 @@ void dmar_latency_disable(struct intel_iommu *iommu, enum latency_type type)
 	if (!dmar_latency_enabled(iommu, type))
 		return;
 
-	spin_lock_irqsave(&latency_lock, flags);
+	raw_spin_lock_irqsave(&latency_lock, flags);
 	memset(&lstat[type], 0, sizeof(*lstat));
-	spin_unlock_irqrestore(&latency_lock, flags);
+	raw_spin_unlock_irqrestore(&latency_lock, flags);
 }
 
 void dmar_latency_update(struct intel_iommu *iommu, enum latency_type type, u64 latency)
@@ -76,7 +80,7 @@ void dmar_latency_update(struct intel_iommu *iommu, enum latency_type type, u64
 	if (!dmar_latency_enabled(iommu, type))
 		return;
 
-	spin_lock_irqsave(&latency_lock, flags);
+	raw_spin_lock_irqsave(&latency_lock, flags);
 	if (latency < 100)
 		lstat[type].counter[COUNTS_10e2]++;
 	else if (latency < 1000)
@@ -98,7 +102,7 @@ void dmar_latency_update(struct intel_iommu *iommu, enum latency_type type, u64
 	lstat[type].counter[COUNTS_MAX] = max_t(u64, max, latency);
 	lstat[type].counter[COUNTS_SUM] += latency;
 	lstat[type].samples++;
-	spin_unlock_irqrestore(&latency_lock, flags);
+	raw_spin_unlock_irqrestore(&latency_lock, flags);
 }
 
 static char *latency_counter_names[] = {
@@ -125,7 +129,7 @@ void dmar_latency_snapshot(struct intel_iommu *iommu, char *str, size_t size)
 		bytes += scnprintf(str + bytes, size - bytes,
 				  "%s", latency_counter_names[i]);
 
-	spin_lock_irqsave(&latency_lock, flags);
+	raw_spin_lock_irqsave(&latency_lock, flags);
 	for (i = 0; i < DMAR_LATENCY_NUM; i++) {
 		if (!dmar_latency_enabled(iommu, i))
 			continue;
@@ -160,5 +164,5 @@ void dmar_latency_snapshot(struct intel_iommu *iommu, char *str, size_t size)
 					  "%12lld", val);
 		}
 	}
-	spin_unlock_irqrestore(&latency_lock, flags);
+	raw_spin_unlock_irqrestore(&latency_lock, flags);
 }
-- 
2.34.1


