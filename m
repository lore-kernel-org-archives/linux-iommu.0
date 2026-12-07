Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644689;
	b=2D64ktIAV6+Ts576h22TkM8AM7bxBlRqfkXOFmvMLFIWmhlBCSXX0SU/MboWH/9QSREi
	 WbbDrJKYhL0REsR6mEj9Eb4cgE8oXAL9o1j75f2bZ/+m0LaXuR7N2V+ui2nE0jr4T9/mk
	 D+/Jy+p4mUyRHjD0h4YmC3DgrPtaKxZrjYM1LKSDCiMUKq/E64FbfVjWF10V5q9g5sTew
	 gE7DBUqqs4z/GhrX4XLSbpnR2GR6I/ID6vhnhbZqxFVvy5KH9iny1TllBF8dbNJDbRisb
	 VywXvMqRiTh/LQopCfiqyGVO89FnRsosgedJHnuNcrKZfMgCHdeKna2yB9vQMiGMjbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644689;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OfcnzHMAErc+K2+rK7tvhmlfbaNR5oBAjdmpy25EmAY=;
	b=TXhiVeV303A9JVAnu01QACWSgXL+NdE6gFiZUWCGUZKbw0s+8F2QH4SIi8CN1uOz+3yw
	 Jsm0P1aDS5pLoTr8zmmoPOTFvCEE2Chbp+No0Me/y1DkQ10XYLWdenKW9+lXaueCd2YO/
	 o6liyntuhUKjuELzKX4AnbFTUBr6laOFOg+h8YI2Nq4zSCk2MeOh94YUcBAWL06WK13xT
	 aqZLsdsE7pepnIuLdR0kPzTYV5GbKTmCSzfwlvSwj4TgQeCDy/yxQp09+e+2RVieZojo2
	 PquUPQG0htqJwwDc4v8s8T3BrWvidwTbpFHK9/a0YM1qxFfXVCaK5w2C3yyRozrbamw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="yI/lTPsB";
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F4060A381A
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 11:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F4060A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=yI/lTPsB
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644686; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=OfcnzHMAErc+K2+rK7tvhmlfbaNR5oBAjdmpy25EmAY=;
	b=yI/lTPsBevNTB7aATy4MAiSz70O2D00+Ef4Lfeouk8y8M8nYdsOhLtT89Syk8Iksna14ZRrq8CjViHH5cCP7XrbKcK6dK7YDM4r+/8z4bO6E+t6HzShBy4n0+hM7rcYe1nKwWVEWedrErzJkxo1vnT4qTWsprxFpvQwGssDa/IM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R581e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpuP9_1796644683;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpuP9_1796644683 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:58:04 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: guanghuifeng@linux.alibaba.com
Cc: adrian.larumbe@collabora.com,
	airlied@gmail.com,
	alex@shazbot.org,
	alikernel-developer@linux.alibaba.com,
	baolu.lu@linux.intel.com,
	boris.brezillon@collabora.com,
	dri-devel@lists.freedesktop.org,
	dwmw2@infradead.org,
	iommu@lists.linux.dev,
	jgg@ziepe.ca,
	joro@8bytes.org,
	kevin.tian@intel.com,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	liviu.dudau@arm.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	oliver.yang@linux.alibaba.com,
	robh@kernel.org,
	robin.murphy@arm.com,
	shiyu.zsq@linux.alibaba.com,
	steven.price@arm.com,
	suravee.suthikulpanit@amd.com,
	tzimmermann@suse.de,
	wei.guo.simon@linux.alibaba.com,
	will@kernel.org,
	xlpang@linux.alibaba.com
Subject: [PATCH v4 32/33] iommu/io-pgtable-dart: remove deprecated iova_to_phys wrapper
Date: Mon,  7 Dec 2026 19:56:50 +0800
Message-ID: <20261207115651.989223-33-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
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

Remove the iova_to_phys wrapper function and .iova_to_phys assignment
from DART io-pgtable, as all callers now use iova_to_phys_length.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/io-pgtable-dart.c | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/drivers/iommu/io-pgtable-dart.c b/drivers/iommu/io-pgtable-dart.c
index 4f61ed4fec6f..a22650e332c1 100644
--- a/drivers/iommu/io-pgtable-dart.c
+++ b/drivers/iommu/io-pgtable-dart.c
@@ -367,14 +367,6 @@ static phys_addr_t dart_iova_to_phys_length(struct io_pgtable_ops *ops,
 	return PHYS_ADDR_MAX;
 }
 
-static phys_addr_t dart_iova_to_phys(struct io_pgtable_ops *ops,
-				     unsigned long iova)
-{
-	phys_addr_t phys = dart_iova_to_phys_length(ops, iova, iova, NULL);
-
-	return (phys == PHYS_ADDR_MAX) ? 0 : phys;
-}
-
 static struct dart_io_pgtable *
 dart_alloc_pgtable(struct io_pgtable_cfg *cfg)
 {
@@ -416,7 +408,6 @@ dart_alloc_pgtable(struct io_pgtable_cfg *cfg)
 	data->iop.ops = (struct io_pgtable_ops) {
 		.map_pages		= dart_map_pages,
 		.unmap_pages		= dart_unmap_pages,
-		.iova_to_phys		= dart_iova_to_phys,
 		.iova_to_phys_length	= dart_iova_to_phys_length,
 	};
 
-- 
2.43.7

