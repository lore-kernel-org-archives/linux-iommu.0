Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644688;
	b=UQG48bN2+Bf0AJhW+KiRVhFJFScxbAlrb7WFHIsIPy3IPJzUYB8eUTuYlMpL8zsyiApz
	 sx4GZ5I0HyZ1EXRL/dSmVMGeRfcGLVGhB8fAQJDEql7Qt868Us9wnxo5rWnigHhpe8+kP
	 en8JkwXf9n5ZiUbj+oahdjesfEoZXndrSX9EXgvsMxPHac0OMIOTOJzwVwkFVlzcOHLHu
	 kqDGh12OaqS0TXWRPsYXfvQmEhHPbF0j/MLI+GKXULgtyoiXAised80mg3I0l3u1P6KG3
	 g6MS1SPhZ+nIia/0+Nt2loVsKUXzSJ1doTXmHKWICL8l6yjBA/9YcvCWlQQKg5aq1Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644688;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wksYw1nWKHZuhG8lQrQ+JCc7QXWkWszKjC0D6R67R6w=;
	b=sxRQW92+E3xWa20iFwrpU21Z27iYvXyLzqWJj42rZKsoo113eYeT7lUQ//kxdWkP+Eer
	 1a0FyBaeOsv0a/L6+VM6Pm/hYvNkf9wHXVuf1+3PMaWya1Qlj/COjWCgHsg8P0rNe2Dph
	 SxcvQcxt49JYJVDH54Wou5eSdGPBBE477mZKp0V88uqaV/U9UBMZMAWTEr4qGlGqc5YXc
	 umDcNmG3YW74jnWjKHMYifRP00oDyNwNEru9D+TRdwhb09n71/d0rC3QJsiUgVKM4I+HP
	 TEbX9PUH0aWgLpDIGzBDngJ6nKrldEFtIpPs8ohrmUUlKu2NzMfwNAVusnN+C3za3cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="ABpP4Pz/";
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8114F606D9A3
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 11:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8114F606D9A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ABpP4Pz/
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644684; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=wksYw1nWKHZuhG8lQrQ+JCc7QXWkWszKjC0D6R67R6w=;
	b=ABpP4Pz/jDSa0iShWEaM6hDTAdnBVTMUsUUhQ5WNAXck1DxsjEvG/z/5FJtNQkgnw6aEhu0P2NVOJjO1q9N40lmuRkg9zbi4MxXgXY0X1SjUf2L0QqJ3J0M5K+d98qHAAIoQGSWdeQ0F3u0mbXzlTQ7KHX99Rd0ShecjW0dmkVY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R671e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpuLF_1796644679;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpuLF_1796644679 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:58:00 +0800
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
Subject: [PATCH v4 28/33] drm/panthor: switch to iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:46 +0800
Message-ID: <20261207115651.989223-29-guanghuifeng@linux.alibaba.com>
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

Migrate panthor_mmu to use ops->iova_to_phys_length(ops, iova, iova,
NULL) instead of the deprecated ops->iova_to_phys. Only the translation
is needed to probe whether a page is still mapped while walking a
sparsely unmapped region, so pass NULL as mapped_length to skip the
length accumulation.

The failure indication changed from a zero return to PHYS_ADDR_MAX, the
loop condition is updated accordingly. The two loop predicates are pure
and side effect free, so they are reordered to keep the multi line
condition within the 80 column limit.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/gpu/drm/panthor/panthor_mmu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_mmu.c b/drivers/gpu/drm/panthor/panthor_mmu.c
index 86d0b8f9e7d7..c434e3bf89da 100644
--- a/drivers/gpu/drm/panthor/panthor_mmu.c
+++ b/drivers/gpu/drm/panthor/panthor_mmu.c
@@ -944,8 +944,11 @@ static void panthor_vm_unmap_pages(struct panthor_vm *vm, u64 iova, u64 size)
 			 * are out-of-sync. This is not supposed to happen, hence the
 			 * above WARN_ON().
 			 */
-			while (!ops->iova_to_phys(ops, iova + unmapped_sz) &&
-			       unmapped_sz < pgsize * pgcount)
+			while (unmapped_sz < pgsize * pgcount &&
+			       ops->iova_to_phys_length(ops,
+						       iova + unmapped_sz,
+						       iova + unmapped_sz,
+						       NULL) == PHYS_ADDR_MAX)
 				unmapped_sz += SZ_4K;
 
 			/* We're passed the point where we can try to fix things,
-- 
2.43.7

