Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408624;
	b=oLhiE9Hxku09bhHGREy03wmm5ULE+NwvaqzQzClrWjDTj+sLb1Ff5Fw4Qnk4r3jlARY9
	 G/fWW0zHZoZW259OrurlxDtyUUMj+YtSIoWRezEcx9Xryi8c9JHoY/JPC2FpJXsDNWVig
	 69D56w6kHJPNFR8nR79/RloW55z7WjhGGONUb21Y8z4OF5kToFqUdgB8xGaEH6y7qg/AZ
	 WNI92dPR54R/uSuwmurG1rnobPi9R3ClC31SLOTGo6hulTad4yAdeykBPDiRe/LTYrrTg
	 WXnb4ezo8R3kqDKV5vw0Scmp6J56jlKdNgydpGcmi9zMgTGdDHbDsOgmoMyFYKtib0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408624;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eh1YiVmhXcTLp9rji5IgmlfQgDAJJZdNKH7pptourOg=;
	b=0qlCBMsJedgXyRyTEf1ANDMdtRxdRkiZB7ymLj0xMzPSvd4APJrwghwq4GjvjHw57Gkp
	 x+HBewAvAf3chA68x/NqFsTydKotzCeqA1gdLZ8+a4a4pOdpafv0nirYFABHOCawJTypX
	 ccIpEUMRipA20x1VTYmSooZ5sGC85/sqwrTIuG9CD07wut1dK8w2YX3PgF/u0rRtlcqDB
	 neE/0SvC/0aDHl3UBvMEVincK5eyvScFwbNeiusjXTAX9wTIo+t5DRJZW1psWtMgxK75g
	 4fATmliIq/wYvY0rCvThx7xh3MQkDcUTFUSQp8CbhkouGwICbdg96PFAUu5q5BXVlLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=iOE2vOvE;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B28F606A31F
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 08:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B28F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=iOE2vOvE
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797408620; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=eh1YiVmhXcTLp9rji5IgmlfQgDAJJZdNKH7pptourOg=;
	b=iOE2vOvELyZYOoJPa/9ZlzF9uH56EheEQq2QwOLM3yP13IenFIi5GK9E40cX2GkCeEGgQ1/X6yHS4DRVg/yyJ+0sfoLAoqxLhQShmNfUK6Tgxc8/Zim24LCnHHb1YegCizHIoV6f+DnfgUDatYMzs/5xRm2btYoGkl13KMxLzxI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R371e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XHXOl-N_1797408609;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XHXOl-N_1797408609 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 16:10:19 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: dwmw2@infradead.org,
	baolu.lu@linux.intel.com,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com
Cc: iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>,
	stable@vger.kernel.org
Subject: [PATCH] iommu/vt-d: Do not set the PD flag in the IQE recovery wait descriptor
Date: Wed, 16 Dec 2026 16:09:11 +0800
Message-ID: <20261216080911.3588346-1-guanghuifeng@linux.alibaba.com>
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

qi_drain_remaining_descs() unconditionally sets the PD flag in the
wait descriptor used to recover from an Invalidation Queue Error
(IQE). When ECAP.PDS=0 the PD field is reserved (VT-d Rev 5.0,
section 6.5.2.9) and software must program reserved fields as zero
(section 6.5.2). On implementations that validate reserved fields,
the recovery wait descriptor triggers a second IQE (IQEI=4); the
recovery poll then times out after 10 seconds with FSTS.IQE still
set, leaving the invalidation queue permanently stalled.

Recovery only needs the fence and the status write to confirm that
the hardware consumed the batch. The nop descriptors have already
overwritten the original batch, including any dev_tlb_inv_dsc, so
the drain sequence cannot be preserved, and section 6.5.2.9 says to
set PD only if Page Request draining is required. The normal wait
descriptor path already gates PD on ecap_pds(). Drop the flag from
the recovery wait descriptor.

Fixes: 754d07b940c4 ("iommu/vt-d: Fix IQE handling to cover all descriptors in submission range")
Cc: stable@vger.kernel.org
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/intel/dmar.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/intel/dmar.c b/drivers/iommu/intel/dmar.c
index 6377ba97a9ea..e42fc02625b2 100644
--- a/drivers/iommu/intel/dmar.c
+++ b/drivers/iommu/intel/dmar.c
@@ -1355,8 +1355,8 @@ static int qi_drain_remaining_descs(struct intel_iommu *iommu, int head,
 
 	nop_desc.qw0 = QI_IWD_FENCE | QI_IWD_TYPE;
 
-	wait_desc.qw0 = QI_IWD_STATUS_DATA(QI_DONE) | QI_IWD_PRQ_DRAIN |
-			QI_IWD_STATUS_WRITE | QI_IWD_FENCE | QI_IWD_TYPE;
+	wait_desc.qw0 = QI_IWD_STATUS_DATA(QI_DONE) | QI_IWD_STATUS_WRITE |
+			QI_IWD_FENCE | QI_IWD_TYPE;
 	wait_desc.qw1 = virt_to_phys(&qi->desc_status[wait_index]);
 
 	while (head != wait_index) {

base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.43.7

