Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605988;
	b=Xsx7tjIO5XKBg/P0p4J05sPsMJifjC24wwI0ERoVpAkDfMqX0KcyA7ZzdbjzQgore3ek
	 W4vpvkqfPyHxDgjBz8+7KtCxDGEX8zRncaOPMlj36XYr0cHHXDNDW3xn2kaOJuMmRuogZ
	 1pVTWmn1UPiQ/BtqW1kK01d42/5oU+HZv1dsT+X9297aiKJW5JczNsPsJr1qWrLn9GqOl
	 M/RKUJw54ci24Rr7oOrV1aZCSzed41txmYCQ6ejW+aF6KhgfQRxZyGFTXjLPCzXM0RgRj
	 4YbreGYr26tdzWMVEIfXkN5HSJMqWxkIK+sU5t4HrC1JyB336ag3i4BWvgEhZxq9+oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605988;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=haQUFZp6HcW4MNdhXy1hhZXHI+9zYXyBOOs2eq3ZYBQ=;
	b=2L+rsdN0iB6RXzug7Exrll8RnGrQ07DxThNQxZfXJQgmgPyk0rYV44P0b5mK6rr2NR6T
	 3xDmAsMSGQ0eHJ3Dr/TsB+gqaBkdSWksMadi7nDfSToBSu05UZb8olrktD+vqVHfPfJUw
	 QR0CmXczdujelzniq9E0EaNdeijCfuEJAcRV+yiKnAA/SHDwDnwBuWv5SmPFdK5fb65o/
	 CCdUn3Ofx4vzC1B+WRjkKRVRwifrOrXiCag79wWFVfQYlorVezJWkMXs3ynAadjYepg3O
	 JtvRoQFY90pPHtITXR13/TtlqG3wGXP35pppOnm9RnNuGCraaHqcecSkXEhkFRktydw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rGJfQfFY;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21028606A339
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 14:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21028606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rGJfQfFY
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797605984; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=haQUFZp6HcW4MNdhXy1hhZXHI+9zYXyBOOs2eq3ZYBQ=;
	b=rGJfQfFY7Dd3vo2AkNRhdv18Ecp9WNIRPDX1sMpu/UgcyTp1RQEJc0seeczl99xKDgj5YllHGkyvOnSYGaYvxHzeXcJKzMvD5+1iHT1BoRnrZAOgPvUFZknNtjS3nuwtqzTOm4IOkE+sGHacTRth6aQuBsDyDqpFD9POT93z1gk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHeoAVS_1797605976;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XHeoAVS_1797605976 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 22:59:43 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: joro@8bytes.org,
	vasant.hegde@amd.com,
	suravee.suthikulpanit@amd.com,
	will@kernel.org,
	robin.murphy@arm.com
Cc: iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>
Subject: [PATCH 2/2] iommu/amd: Clear stale GA log status when enabling the GA log
Date: Fri, 18 Dec 2026 22:58:34 +0800
Message-ID: <20261218145834.1269554-3-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261218145834.1269554-1-guanghuifeng@linux.alibaba.com>
References: <20261218145834.1269554-1-guanghuifeng@linux.alibaba.com>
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

GAInt and GALOverflow (MMIO status bits 10 and 9) are only cleared by
a system reset or an explicit W1C, not by toggling GALogEn, and
neither iommu_ga_log_enable() nor the kdump disable path in
enable_iommus_vapic() clears them. A stale GAInt suppresses the 0->1
edge for the first entry of the new GA log. A sticky GALOverflow
stops log writes, and its own 0->1 transition does not raise an MSI;
with no interrupt in flight at enable time, the overflow restart
path can never run, leaving the GA log permanently silent. With
AVIC, interrupts targeting non-running vCPUs are then not delivered.

W1C both bits in iommu_ga_log_enable() after programming the ring
and resetting the head/tail pointers, before GAInt/GALog are
enabled, and in the kdump disable path once GALogRun has been
observed clear. The log is disabled or not running at both points,
so this matches the clear-before-enable step of the overflow restart
flow. Runtime overflow recovery still goes through the restart path.

This restores the first notification edge and log writing after
takeover or kdump. Wake notifications lost while the log was silent
are not replayed. The spec does not say whether GALogEn itself
clears GALOverflow; the explicit W1C is correct either way.

Fixes: 8bda0cfbdc1a ("iommu/amd: Detect and initialize guest vAPIC log")
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/amd/init.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index 69f38ca8ff87..5f4991a49253 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -987,6 +987,18 @@ static bool iommu_ga_log_enable(struct amd_iommu *iommu)
 	writel(0x00, iommu->mmio_base + MMIO_GA_HEAD_OFFSET);
 	writel(0x00, iommu->mmio_base + MMIO_GA_TAIL_OFFSET);
 
+	/*
+	 * Toggling GALogEn clears neither GAInt nor GALOverflow. A stale
+	 * GAInt suppresses the 0->1 edge for the first log entry; a stale
+	 * GALOverflow stops log writes and its own 0->1 transition does
+	 * not raise an MSI. No interrupt is in flight at enable time, so
+	 * the restart path would never run and the log would stay silent.
+	 * The log is disabled here, so W1C both bits, matching the
+	 * clear-before-enable step of the restart flow. Runtime overflow
+	 * recovery still goes through the restart path.
+	 */
+	writel(MMIO_STATUS_GALOG_INT_MASK | MMIO_STATUS_GALOG_OVERFLOW_MASK,
+	       iommu->mmio_base + MMIO_STATUS_OFFSET);
 
 	iommu_feature_enable(iommu, CONTROL_GAINT_EN);
 	iommu_feature_enable(iommu, CONTROL_GALOG_EN);
@@ -3120,6 +3132,18 @@ static void enable_iommus_vapic(void)
 
 		if (WARN_ON(i >= MMIO_STATUS_TIMEOUT))
 			return;
+
+		/*
+		 * Clear stale GAInt and GALOverflow left by the previous
+		 * kernel: GALogEn transitions clear neither. A stale GAInt
+		 * masks the first 0->1 edge; a sticky GALOverflow stops log
+		 * writes without an MSI, and with the log halted no restart
+		 * can ever run. This W1C matches the clear-before-enable
+		 * step of the restart flow.
+		 */
+		writel(MMIO_STATUS_GALOG_INT_MASK |
+		       MMIO_STATUS_GALOG_OVERFLOW_MASK,
+		       iommu->mmio_base + MMIO_STATUS_OFFSET);
 	}
 
 	if (!AMD_IOMMU_GUEST_IR_VAPIC(amd_iommu_guest_ir))
-- 
2.43.7

