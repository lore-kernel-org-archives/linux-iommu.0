Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644685;
	b=I7GRcjpC2BYID0BXD5/QZn7f68W9P3YsvhTtrHnydGZmtW3l1napQnG+Aw0PhuEPzmCc
	 0hq3GSwjxFZamBMLlLipLD6NJtIrkax8I14WM5rGxMEN6m2EqLQPYLfQohfcV4i1n6aeM
	 U0ge7quAjWQiaj38lGkkW79i35YJIWXmVvVXl0fDe9eH2cdyZdcKoGSqvTZ4mxs9MOXal
	 yTMbgSE1KTa6E8Ri+J6HO7S7mYzBSbT1Fe9QxZr8v9W+mX7BEt/77zL162kyFvpngd6xq
	 +GMzEw7uO7jcJe0rOGKD3wYgCBRlQ9WQWMvc4dwVuZi0f1O2kRXppTLB+s564jOFZUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644685;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tT/iQVc5+wcd2AfEnZpV521MONbTp3t8xajaDPZ9wjQ=;
	b=uGgD5QznSZhMtW0sg9ZwhP6pW10BNceObE9oyEKv7da6H3ywT5lt2U7NtLtGO3ikqDQF
	 GAdeTRJNyCreps8cR5YctrZIGN7u5JXP+agVvFf4/YNh5AYOVNX9GCqh5QlO9xowZN0Ti
	 hhDrcIXxkUwrmcWXvy00iOV40lKTz4m6llDqrsfIGzPF8XwuaKw6ZjTbUzuaPba4q9xbU
	 zZuJVHfNGx969+EjY4YTewjjhKkSTilA+rI69S7jvdiFSWuhEs4fKoLIC2O4j2TGkUQAZ
	 abcqRwGOQMRA2yR4sevQ8SQADcpLrt/D0dPZ4kKru8NKEFvnD9QXmYThW5QJye08oYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hnS9DdpS;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F5C606BB72
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 11:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F5C606BB72
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hnS9DdpS
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644682; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=tT/iQVc5+wcd2AfEnZpV521MONbTp3t8xajaDPZ9wjQ=;
	b=hnS9DdpScAVsaHDkiTOBPlrCv4WKei9SV6ntivPzPVkkbYH15CCTs2+9pqMRJZZwBX81gkOjNOB5kfV7e8yvfApQ/CDmiphxsq337lI0wAc0BSt63BNKe6bNWNgJhGeT4E8caSacQmut+bDk7xNyrS4zr1bBNa5YZcJR9OR1JXU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpuJc_1796644678;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpuJc_1796644678 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:59 +0800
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
Subject: [PATCH v4 27/33] drm/panfrost: switch to iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:45 +0800
Message-ID: <20261207115651.989223-28-guanghuifeng@linux.alibaba.com>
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

Migrate panfrost_mmu to use ops->iova_to_phys_length(ops, iova, iova,
NULL) instead of the deprecated ops->iova_to_phys. Only the translation
is needed to check whether a heap BO still has a page mapped, so pass
NULL as mapped_length to skip the length accumulation.

The failure indication changed from a zero return to PHYS_ADDR_MAX, the
condition is updated accordingly.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/gpu/drm/panfrost/panfrost_mmu.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panfrost/panfrost_mmu.c b/drivers/gpu/drm/panfrost/panfrost_mmu.c
index faa62643caf1..ce159ee3ef75 100644
--- a/drivers/gpu/drm/panfrost/panfrost_mmu.c
+++ b/drivers/gpu/drm/panfrost/panfrost_mmu.c
@@ -519,7 +519,9 @@ void panfrost_mmu_unmap(struct panfrost_gem_mapping *mapping)
 
 		if (bo->is_heap)
 			pgcount = 1;
-		if (!bo->is_heap || ops->iova_to_phys(ops, iova)) {
+		if (!bo->is_heap ||
+		    ops->iova_to_phys_length(ops, iova, iova,
+					     NULL) != PHYS_ADDR_MAX) {
 			unmapped_page = ops->unmap_pages(ops, iova, pgsize, pgcount, NULL);
 			WARN_ON(unmapped_page != pgsize * pgcount);
 		}
-- 
2.43.7

