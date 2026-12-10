Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910676;
	b=E0ieTbBi6cFx+Q16+ZlHpNUfz9WvkyCNk/qSFhM4U2t5ieiOPqRO2rFZKKX4OrPSJvMM
	 avub7+fmnYq73l3JI00Zd1ybDElakFME3tOM+rnno6Ng549L2s/+1PQL+FmOwKc67Q1eV
	 ioShwSROhnGj7RNeLjs9ojLM/PV6D4tMGQiNRPdjBL415awamELujkXQ9O8wXzbGPdIPd
	 fhIB4y8tiWGv0zfqSUK96vkubECdJVmFRE55LIwoQlWB7cg0PPhy1TJBVAeTlE1R+yDTH
	 xLHOm9i5MsOQi/XC36PbcUQhXs40UtyUgaEBUvKgfNXR9PVYnP/9YNymKMlF9OzeepA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910676;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xlF7/hGIswlwuTf/3O82iPGkmbuNXFeLHRTd6Q4CK+Q=;
	b=KtBWcPDeDJYOmGzWsq7VO40/O5jxVyY1kpDfAKhFdfvXMNHTYPFZeQExdv1BiPG2ve8w
	 /P3yQWYoX3YLvne3y4fN9YWJLUUZRTtRbTKNe5N3ryMKSsDSl7/CUYYEB8+iylzhgdslK
	 vKigpWgqd1xKKcX7bjxpdEMVZhzGx+TsK46BJAm0MHz29K4BhDd77FI92suete/uJRnjS
	 9BQ66Op2IAK/a8zu8ADe3/NW5Lcr9MJxgi6oaLyXNtsARLNDtwWe+YSpw3BSOCz5Wo9mZ
	 g3VxgCPxaVYK9qng3ViGFoapGR9RcNLmvh8lBeT5Q87to/hqEgkTUatY60CJRb2i6lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=pvmjMEQ2;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB3A606A32D
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 13:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB3A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=pvmjMEQ2
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796910671; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=xlF7/hGIswlwuTf/3O82iPGkmbuNXFeLHRTd6Q4CK+Q=;
	b=pvmjMEQ2dTAeyQfsneQtMhQY0gTVuVGATnzaH/yPwNZ8bdrdLfQa3hBBS8E30HFqo2eJviRnFDnbV4WLCje6OV3YEwQeSBLjOdYbVJMVrwO5Vd5pSy/mW1I0TiWjjDtqL1fBC1sX7RQJQcjBLDSq08wSL66IbiiDnY1XBDwNdKc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=30;SR=0;TI=SMTPD_---0XGwpMmV_1796910668;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XGwpMmV_1796910668 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 21:51:09 +0800
From: fangyu.yu@linux.alibaba.com
To: tomasz.jeznach@linux.dev,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	baolu.lu@linux.intel.com,
	jroedel@suse.de,
	zong.li@sifive.com,
	andrew.jones@linux.dev,
	anup@brainfault.org,
	jgg@nvidia.com,
	jgg@ziepe.ca,
	kevin.tian@intel.com,
	atish.patra@linux.dev,
	skhawaja@google.com,
	vasant.hegde@amd.com,
	joerg.roedel@amd.com,
	tanchi25@mails.ucas.ac.cn,
	gong.shuai@sanechips.com.cn
Cc: fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	kvm-riscv@lists.infradead.org,
	Andrew Jones <andrew.jones@oss.qualcomm.com>,
	Nutty Liu <nutty.liu@hotmail.com>
Subject: [PATCH v8 01/10] iommu/generic_pt: Fix the RISC-V supported feature mask
Date: Thu, 10 Dec 2026 21:50:50 +0800
Message-Id: <20261210135059.47699-2-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261210135059.47699-1-fangyu.yu@linux.alibaba.com>
References: <20261210135059.47699-1-fangyu.yu@linux.alibaba.com>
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

From: Andrew Jones <andrew.jones@oss.qualcomm.com>

The RISC-V format advertises Svpbmt to its users, but omits the feature
from PT_SUPPORTED_FEATURES. Add it there so configurations which enable
Svpbmt pass generic page-table feature validation.

Fixes: f196a8668797 ("iommu/riscv: Advertise Svpbmt support to generic page table")
Signed-off-by: Andrew Jones <andrew.jones@oss.qualcomm.com>
Tested-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
---
 drivers/iommu/generic_pt/fmt/iommu_riscv64.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/generic_pt/fmt/iommu_riscv64.c b/drivers/iommu/generic_pt/fmt/iommu_riscv64.c
index b18fc4d109f5..1bb74114fb02 100644
--- a/drivers/iommu/generic_pt/fmt/iommu_riscv64.c
+++ b/drivers/iommu/generic_pt/fmt/iommu_riscv64.c
@@ -7,7 +7,8 @@
 #define PT_SUPPORTED_FEATURES                                  \
 	(BIT(PT_FEAT_SIGN_EXTEND) | BIT(PT_FEAT_FLUSH_RANGE) | \
 	 BIT(PT_FEAT_RISCV_SVNAPOT_64K) |                      \
-	 BIT(PT_FEAT_DETAILED_GATHER))
+	 BIT(PT_FEAT_DETAILED_GATHER) |                        \
+	 BIT(PT_FEAT_RISCV_SVPBMT))
 #define PT_FORCE_ENABLED_FEATURES BIT(PT_FEAT_DETAILED_GATHER)
 
 #include "iommu_template.h"
-- 
2.50.1

