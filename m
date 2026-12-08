Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722574;
	b=vGJve15dELauMFuBKdq5l13cvLktXS+PFkU5TtpuuZKDToCJhJHrePNhCCmjZFIfCfTL
	 bUeQv3T9Vb+FFWsjSVVEpFKfCjy5jeqwUNvJzCetqVajBH4w/L5CaRv6/XRDzUb+qStpM
	 9GWaOmQnJG/40W6vJ19H+dcgcPgot7QUPrmBs4DRmeo+pP2SrpCdwNedDThLvxMk285JG
	 Kgy6AKfOw4yIGzgodEmN4Qo0Q1iYrd07qfeEiu2xs4u1xm2v2mJlUDNYF7KiuwP3qBvnq
	 5ubBme8JB8auiEh4+CzqgvzKi34YVU5EsbAnclxiU2XMH2pZ/VkGmJg2FNDCRGJDvgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722574;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CEBc+pLcvAYHb+nIQZ475NgyQMBqinwdS5DHCmM7Rdg=;
	b=RTqoxxCrLKLhG6BU19FLRzNzhiHimEXix+OV1LnQlu/wGl4v/OX76D1+pEfc89g2H9UA
	 20xNpceRsn/x4etwOvNcIR8AvkTuo4v0k09/kF8TfuQWWFu9BLXdn23GOw4xbEbjcJgnS
	 QRmmq0fr9AAVUP0+GQgFpkLeUC+Ns7kapacv9SxoI+zGqxW3LVqfxd4Cd+OsFXZgsbCig
	 mp/GYojoyU5eCXh0SZ88EMui/rt707TcciybTdkP08+qXMPccnqaNbane/rLkm5lerLo5
	 QUS0uo2ryGiUQSsrgQcB1IB9006q6WtzT/Y5frQhJnnpzzE5F9/9RfoyzbB9VLpMq8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kPBR+WSs;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3379606A33C
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 09:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3379606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kPBR+WSs
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796722570; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=CEBc+pLcvAYHb+nIQZ475NgyQMBqinwdS5DHCmM7Rdg=;
	b=kPBR+WSs50+BLOYXWOBQRynz4iqf6NkZkqdeZEQN72k7Bs3WPG8o5wYLB0EDrUL9jpaY6hJHafwdvPQNm3/Ej9sqo6ewkrygv7YPKWULT5ClLCarmIj/GFpLnXACGHYdAHIOSXy5IElRPJ8EkPCyl88CyVnDC9jhrbknUgcRKMk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R831e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XGi6an9_1796722569;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGi6an9_1796722569 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 17:36:09 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Joerg Roedel <joro@8bytes.org>,
	Vasant Hegde <vasant.hegde@amd.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>
Cc: iommu@lists.linux.dev
Subject: [PATCH 1/2] iommu/amd: Account the lower-level GCR3 table pages in nr_iommu_pages
Date: Tue,  8 Dec 2026 17:36:02 +0800
Message-ID: <20261208093603.488200-2-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261208093603.488200-1-kanie@linux.alibaba.com>
References: <20261208093603.488200-1-kanie@linux.alibaba.com>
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

The level-1 and leaf tables of a GCR3 table are allocated with
get_zeroed_page(), but the leaf tables are freed with iommu_free_pages(),
which subtracts each page from NR_IOMMU_PAGES. Nothing ever added those
pages to the counter, so every teardown of a GCR3 table lowers
nr_iommu_pages by the number of leaf tables it frees.

Allocate the lower levels with iommu_alloc_pages_sz(), which counts the
pages the same way the root table is counted.

Fixes: 75114cbaa136f ("iommu/amd: use page allocation function provided by iommu-pages.h")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
 drivers/iommu/amd/iommu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 0f04013f590d..ed9b440e6f56 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -2029,7 +2029,7 @@ static u64 *__get_gcr3_pte(struct gcr3_tbl_info *gcr3_info,
 			if (!alloc)
 				return NULL;
 
-			root = (void *)get_zeroed_page(GFP_ATOMIC);
+			root = iommu_alloc_pages_sz(GFP_ATOMIC, SZ_4K);
 			if (root == NULL)
 				return NULL;
 
-- 
2.43.7

