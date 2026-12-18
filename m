Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608884;
	b=DtaEJ2Zlr2IsQ3LITGICUWf/6DdNblggvk59QfUDSDj1O1QTvlZHlCR8se3zDQ/Rwi9f
	 B/XBaRrbeTPkwKyXW8YjyUscP8meHyIAal9Xf2WZ5gifcnOmEBSNVphHSNkXVgAL3zQx3
	 uP5Oes3YcjL0fCT3HU52QcvasVtFregRV+grh+oi6dwfZLP8Zj39WNjbOBSmRpGkw8IQS
	 ZwOLjCQ7qvIOcg1toElgFrSNufhh/MCW4FzdISQ2osgZ0l3IED29YwqUfrnIkAHPOI+Bn
	 KOVwfCVAcSezj3aTwi3flNiW22uVNhizVgHAsH9NQBqCoYj7TDf1501Zj4XcymOR6Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608884;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FuchRkzY01apEcGfea1DubKiGJwLxbO86t54WSFAEKg=;
	b=NYZUo0N5wntf/dL/uAxqNN5LGJDdw5Bu9JxoOHVbOCaSf25ZBqvxe3ZEluiFcloVoiyC
	 yk6/RAaER+Ez572ormdO2hOygqTpDsuD7MdWiazGQS26FAcZDTGsEOTOGcS9M4IDZA55E
	 EXdtg3Zl4KYUju/NYVXW/lYmD6iIa73dM9jb004QVEtianNir0whn62x7L5G/h96SyoZW
	 01p2DB2LjAeDhtEzTHCH8Lx4v8lVVI4FG0JT9KsnyzuRcv0TY1zXJh+YersxtLtQGveY9
	 Dq4+UJ7g6L8rxsD43llfuDY+8i9Fgcva1bfaJDW51ZnAb5ekgnNixz7vcGFYKilqBbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WnJPDWb7;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780A1606A333
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 15:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 780A1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WnJPDWb7
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797608874; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=FuchRkzY01apEcGfea1DubKiGJwLxbO86t54WSFAEKg=;
	b=WnJPDWb7cRwFdwZeVMUnDoK376L36kpKyDRjFHVFuEfzGPJgoh4YBFMsbHtGE7V9enGcVTeWPgUmQZdmJA/K9QxtjqiWDx453oXBNUzO8e05r5p0ZP5bXYI+v63H6g9FFo5GjkhoRPTyDMyYuDIlIzOpJzUo4MQVG+buB6Zn9Xc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R251e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHeqyvG_1797608865;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XHeqyvG_1797608865 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 23:47:54 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: vasant.hegde@amd.com
Cc: guanghuifeng@linux.alibaba.com,
	iommu@lists.linux.dev,
	joro@8bytes.org,
	linux-kernel@vger.kernel.org,
	robin.murphy@arm.com,
	suravee.suthikulpanit@amd.com,
	will@kernel.org
Subject: [PATCH v2] iommu/amd: Wait for the log to halt before restarting it
Date: Fri, 18 Dec 2026 23:47:28 +0800
Message-ID: <20261218154728.1309975-1-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <b9244e37-3f0b-4dad-ad65-63fb4911d6e6@amd.com>
References: <b9244e37-3f0b-4dad-ad65-63fb4911d6e6@amd.com>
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

amd_iommu_restart_log() samples the status register once and returns
early if the Run bit is still set, while the spec's log restart
procedures prescribe "Wait until ...Run=0b ... as circumstances
allow" before the log registers are modified.  The Run-bit
descriptions (MMIO Offset 2020h) explicitly allow Run=1 while
overflow is set ("even when EventLogRun = 1b", likewise for PPRLogRun
and GALogRun).  If the single read sees Run=1 while the hardware is
still completing in-flight entries, the early return skips the whole
restart sequence: amd_iommu_handle_irq() has already cleared the
overflow bit, and GALOverflow raises no interrupt of its own, so
nothing re-enters the handler.  The early return can thus skip the
restart in that window, silently; for the GA log this loses wakeup
notifications for non-running vCPUs on that IOMMU.

Replace the single read with readl_poll_timeout_atomic() busy-waiting
for the Run bit to clear (10us poll interval, dedicated 100ms timeout
MMIO_LOG_RESTART_TIMEOUT), matching the Run-bit polling idiom used
when enabling the GA log and when disabling it for kdump, and safe
in atomic contexts.  In the common case Run is already clear and the
first read returns immediately, so the fast path is unchanged.  On
timeout, warn once and log a rate-limited error, then return without
touching the log registers.  The helper is shared by the Event, GA
and PPR overflow handlers, so this covers all three logs.

Fixes: 386ae59bd7db ("iommu/amd: Generalize log overflow handling")
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
v2:
- Use a dedicated 100ms timeout (MMIO_LOG_RESTART_TIMEOUT) instead of
  reusing MMIO_STATUS_TIMEOUT (2s), which the existing GA enable and
  kdump loops use as an iteration count (Vasant).
- Drop the spec section numbers from the code comment (Vasant).
- Clarify the commit message: the Run-bit descriptions allow Run=1
  while overflow is set, the restart procedures prescribe a wait
  rather than a single sample, and the early return can skip the
  restart silently in the in-flight window (Vasant).

 drivers/iommu/amd/init.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index 58f63298493b..57a751d0ab4e 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -782,6 +782,9 @@ static int __init alloc_command_buffer(struct amd_iommu *iommu)
 	return iommu->cmd_buf ? 0 : -ENOMEM;
 }
 
+/* Timeout for waiting for the log to halt before restarting it (100ms). */
+#define MMIO_LOG_RESTART_TIMEOUT (100 * USEC_PER_MSEC)
+
 /*
  * Interrupt handler has processed all pending events and adjusted head
  * and tail pointer. Reset overflow mask and restart logging again.
@@ -791,10 +794,24 @@ void amd_iommu_restart_log(struct amd_iommu *iommu, const char *evt_type,
 			   u32 status_run_mask, u32 status_overflow_mask)
 {
 	u32 status;
+	int ret;
 
-	status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
-	if (status & status_run_mask)
+	/*
+	 * The IOMMU spec's log restart procedures require the Run bit to
+	 * be clear before the log registers can be modified safely;
+	 * changing the log base or length while Run is set leaves the
+	 * IOMMU behaviour undefined.  A single read may still see Run set
+	 * while the hardware completes in-flight entries, so wait for it
+	 * to clear instead of sampling once.
+	 */
+	ret = readl_poll_timeout_atomic(iommu->mmio_base + MMIO_STATUS_OFFSET, status,
+					!(status & status_run_mask), 10, MMIO_LOG_RESTART_TIMEOUT);
+	if (ret) {
+		WARN_ON_ONCE(1);
+		pr_err_ratelimited("IOMMU (ivhd%d) %s log failed to halt\n",
+				   iommu->index, evt_type);
 		return;
+	}
 
 	pr_info_ratelimited("IOMMU %s log restarting\n", evt_type);
 

base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
-- 
2.43.7

