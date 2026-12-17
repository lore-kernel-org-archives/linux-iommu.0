Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508101;
	b=hnnKB3xtfN/xxeM2YJvrSx6gTu5u+kWTvMxH84dC+qqzP8w6Hs2/rYS+wLSdnf/fLJjd
	 7cocPlp9n60wGmtiwG4J2MWG9H41jSgmsK6LQtAP5XTfS9X7GWE/7sNSPng2qUY4AMonS
	 lanzyJUmbC0Qbxxs12zBR86jKMqf/PicS0tVz1DI9qPhxLSINO6X4OoOo7IqKgWADG+Gl
	 0t92tjYy7DhTKy1yHQW3MFcTwlyK1uDtvm0z0CG3KRRIyF/gEPBsN6IbozEX/ERNS3xNb
	 uQzBdn5vGLjPW+rFaExkyCMe0AlN7+jrB2qqX6UYmpi7nw6f4Rk6FG8xMc3/S7edzdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508101;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lPbSCNEwTfZ43yCNmblsGC3VQssZ/8JbjaRjL2c2xA8=;
	b=oSt99QSQsvlLb9nDIq0bqkSeLKf79lkI3ohEtea/RruCaofpfN+nRjkHfOtEjm7aL1+s
	 SkhCogt4zRaWqBQms07EmD1PyHOHUqGFWKq/MszruMz/Yr/Z/59alELYaj2b5tbgFoGux
	 jK1SxDYmcgDF3AnrorZqTZATBG+oAtyMKZNbSkIJ8kn7NI2t4uAuRQh+8elnMoOf179uz
	 VehPbZbfNmEqZ0SRvUo+2l8ombEKCiJwgD+wSEa93nOUlgqas69AX8JzbfCYuYER40+wa
	 AnVkK8JdMAodbuBtrPYCggXEt7fNOj1seWWxENTB0P03+ng+mIA25MURHUcqS0pJRYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=tYErYICZ;
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 809A7606A31D
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 11:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 809A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=tYErYICZ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797508096; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=lPbSCNEwTfZ43yCNmblsGC3VQssZ/8JbjaRjL2c2xA8=;
	b=tYErYICZOQybJ4uU1mfIm4gOHmU6JwIOMrelqSoXjx/9A2rWdstdrf3VkFRO9DdfteQFbSKvX/0z0o8xuOz2DETRCSmnhCnVBW+ETQe2FZ8AXrIhNy/0M66zz8baMiPV9VdexSWEN2fNNtoks3pp4Y5r4hLoq1i/hDgXsMTrRyA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XHbYoBq_1797508080;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XHbYoBq_1797508080 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 19:48:15 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: yi.l.liu@intel.com
Cc: baolu.lu@linux.intel.com,
	dwmw2@infradead.org,
	guanghuifeng@linux.alibaba.com,
	iommu@lists.linux.dev,
	joro@8bytes.org,
	linux-kernel@vger.kernel.org,
	robin.murphy@arm.com,
	stable@vger.kernel.org,
	will@kernel.org
Subject: [PATCH v2] iommu/vt-d: Drop the PD flag in the IQE recovery wait descriptor
Date: Thu, 17 Dec 2026 19:47:50 +0800
Message-ID: <20261217114750.356258-1-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <b5cbd142-e0ac-4f2b-9531-e673c96c46cf@intel.com>
References: <b5cbd142-e0ac-4f2b-9531-e673c96c46cf@intel.com>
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

The goal of recovery is to let hardware skip the failed batch
properly and roll up the error to the upper level caller of
qi_submit_sync(). So the recovery wait descriptor does not need any
flag other than FN and SW. So drop the PD flag.

Fixes: 754d07b940c4 ("iommu/vt-d: Fix IQE handling to cover all descriptors in submission range")
Cc: stable@vger.kernel.org
Reviewed-by: Yi Liu <yi.l.liu@intel.com>
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
v2: Simplify the commit message and use 'Drop' in the subject per Yi
Liu's review. Collect Reviewed-by. Message-only change, no code change.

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

