Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340598;
	b=LNT09iZ/3oDK/8LmheqRiyKlY/ZowVsD0tMaOzf8DonT7UsAL0ddCnWK+hWF4sBzRAVx
	 NhDHFMT62XZWC+TfSJ0GIgNJEOe0hJoVrnTEYSDhbwZmkLeUZmvZ8fxz9l0RFJUxiXv4N
	 2Pja3ckU6WScy0B1hxQhvw5CAX/QZ7wDgaPpR5Ew5hQcJRCGhSSx5hIiHq7zvNW1TLCS8
	 Cid9ACriu04TEq1IPalFvvLraTPqk8y2mdEy9aCKFPyr4Wbf2nAqRtBzqMaxMJ6e9CYUb
	 nlt2BY5yg0FbW1Ch7KtPaRWYYPIQKz6SvNiBYvUeFzRoK71OjZOtY/hBgmUUv3+OlpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340598;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bZb8SKkWc6vdUooMaHOD6wZ8OGsdFK26GLbEYUY4/Bs=;
	b=sGqyWO3K/WgKE+1vJNIykkMUOnFqs2FxqyA0tWUG8GM7pmE6cXLRFjrEDl/qT5Dln63y
	 MRnoL6S1/ekItv0bPKd/Xu0svgbOtWvLe73WXv3haYYS0jj3/PoRVTi1e2SaSYzXMKKHo
	 eDszmXfGyQ8ftlaVhlbvAGYXMee2dEYiwbBkpC5j/VKh9FUouuBV1yDoNu6Cs10jmI3JJ
	 AgfIr9yKdY1jNYr1luZR2CgSMtIYcypmcHrHoYprsSWf06BN2XhLO3BQqkoSZq64wx/x0
	 cx24/19Q5Y9rZ53VY42TWNBscrFOXgSPVfsKM5yxi4BOj4x77PfZktLuGxAZyQwr8SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=R6fMYUtB;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBCF606A31D
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 13:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EBCF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=R6fMYUtB
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797340593; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=bZb8SKkWc6vdUooMaHOD6wZ8OGsdFK26GLbEYUY4/Bs=;
	b=R6fMYUtBFISFxnI+d99tYMgDC6uouDk4+3so8JMW4a6NNELsQZhpZ6po7K50PwAWNonf27y1tHeGwn71ky20fxdD66GFm0k7Z6Rw0i+kgQ7FYsGaSvSoYqT/Avr4rKMlZjgOV6Mu2SeJ10o/KPkXdpvZQdSoVgYBTa1Gb8MASXk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R311e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHRJHVT_1797340579;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XHRJHVT_1797340579 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 21:16:33 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: joro@8bytes.org,
	vasant.hegde@amd.com,
	suravee.suthikulpanit@amd.com,
	will@kernel.org,
	robin.murphy@arm.com
Cc: iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iommu/amd: Wait for the log to halt before restarting it
Date: Tue, 15 Dec 2026 21:16:18 +0800
Message-ID: <20261215131618.3120610-1-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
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
early if the Run bit is still set, even though the hardware may only
be completing in-flight entries.  By then amd_iommu_handle_irq() has
already cleared the observed overflow bit, and GALOverflow raises no
interrupt of its own, so nothing re-enters the handler: the log stays
halted silently.  For the GA log this loses all wakeup notifications
for non-running vCPUs on that IOMMU.

The restart procedures in the IOMMU spec (48882 Rev 3.10), sections
2.5.1 (Event), 2.6.2 (PPR) and 2.7.4 (GA), all require waiting for the
Run bit to clear before the log registers can be modified safely;
changing the log base or length while Run is set leaves the IOMMU
behaviour undefined.

Replace the single read with readl_poll_timeout_atomic() busy-waiting
for the Run bit to clear (10us poll interval, MMIO_STATUS_TIMEOUT = 2s),
matching the existing Run-bit polling idiom used when enabling the GA
log and when disabling it for kdump, and safe in atomic contexts.  On
timeout, warn once and log a rate-limited error, then return without
touching the log registers.  The helper is shared by the Event, GA and
PPR overflow handlers, so this covers all three logs.

Fixes: 386ae59bd7db ("iommu/amd: Generalize log overflow handling")
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/amd/init.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index 58f63298493b..967f40805e4e 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -791,10 +791,25 @@ void amd_iommu_restart_log(struct amd_iommu *iommu, const char *evt_type,
 			   u32 status_run_mask, u32 status_overflow_mask)
 {
 	u32 status;
+	int ret;
 
-	status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
-	if (status & status_run_mask)
+	/*
+	 * The restart procedures (IOMMU spec sections 2.5.1, 2.6.2 and
+	 * 2.7.4) require the Run bit to be clear before the log registers
+	 * can be modified safely; changing the log base or length while
+	 * Run is set leaves the IOMMU behaviour undefined.  A single read
+	 * may still see Run set while the hardware completes in-flight
+	 * entries.
+	 */
+	/* Here MMIO_STATUS_TIMEOUT is a timeout in us (2s), not an iteration count. */
+	ret = readl_poll_timeout_atomic(iommu->mmio_base + MMIO_STATUS_OFFSET, status,
+					!(status & status_run_mask), 10, MMIO_STATUS_TIMEOUT);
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

