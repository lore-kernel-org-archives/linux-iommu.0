Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722574;
	b=0c3QGjG34NSI10YHsOHAIRvZVta6gpISjObuQ/9E837ZyEX155S5cDVSDBlodehpqRoz
	 t/9JrzeiMOt5rgloCjlXBjrH9W0N892TdxaDCIIZUU1dZaNq49VrWp+azJHiOrlRw90IL
	 UZpBfabuXHu7Ib70OctImrWti/n4P+KD/BO8MyBKmdl0VG1Own1UTsHxzwGXzWvIHaYjl
	 wwzbLsRSjM9AnJLqH6Gl22yCkCrrB9GSLaLtJ3C3EkYZ4busvr3GwO9mqCmX71hDPouZ+
	 eVT2JNmVaWxLruiGV/N7bCieBEcy+Rps6FSuyRFRd3Ubn9XnG4xgq0/+B0+TV7ZrQUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722574;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B7b/TUMGdYxEr3Cqmkz+hnxzYXB/aeNaF8wjebOhZoo=;
	b=zCQ8k4IBKT5/43SXWKK/29f+0Ikq85XU4Y2VzwoZaFiNcFZwP2TriEHGkyGof0Iz9ggj
	 S0HdMmeBSRJ7Dgl7RxuJtDzALgGnPnAq1IvjojVi3vDLZXXwqqqnVr89ZO9vbSR+TLSpE
	 y5jNsPndRSq8Ly5ya5CYKM80ssy5Wx6bhUVgWk5phJ3sccDa/ZNROgDCj+ZM2fuzRnXWQ
	 kAdWd9VHHYssDhOmrFPDRvRPhSovnhzeCRyigyoCsNnOdUw6xVkYRLal2G6GzwwK/SANg
	 56Nkzovpqj9pAwjmicw8zZybe0uF2NlrSUktuSsYGG929gjbI5APjsd7ejA2694wm0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=s9MJ9f5y;
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F02C606A680
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 09:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F02C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=s9MJ9f5y
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796722571; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=B7b/TUMGdYxEr3Cqmkz+hnxzYXB/aeNaF8wjebOhZoo=;
	b=s9MJ9f5yn8XYdCrle/RA39wZEfRQ2sybYRAwNuHQwtTWC+/vBrht+75eiJl7YQT4TK7e5GfW22u62g56OcsS6XLekbaabggV5pTnIsyGjV0ZRK8RJu2g43BUs986CUWCKmFRuRIRvvVbBhikVNOCQfyCu3j81ckkw2c0LN+JjIU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XGi27Dj_1796722569;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGi27Dj_1796722569 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 17:36:10 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Joerg Roedel <joro@8bytes.org>,
	Vasant Hegde <vasant.hegde@amd.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>
Cc: iommu@lists.linux.dev
Subject: [PATCH 2/2] iommu/amd: Free the level-1 tables when freeing a GCR3 table
Date: Tue,  8 Dec 2026 17:36:03 +0800
Message-ID: <20261208093603.488200-3-kanie@linux.alibaba.com>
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

A GCR3 table for a device that supports more than 2^18 PASIDs has three
levels: a root table, one level-1 table per valid root entry, and one
leaf table per valid level-1 entry. __get_gcr3_pte() allocates the lower
two levels on demand with iommu_alloc_pages_sz().

free_gcr3_tbl_level2() frees the leaf tables that each level-1 table
points to, but not the level-1 table itself. The table is torn down on
every device detach and rebuilt on the next attach, so each detach leaks
4 KiB for every level-1 table that had been allocated.

Free each level-1 table with iommu_free_pages() after its leaf tables.

Fixes: b16137b11b4b4 ("iommu/amd: Implement functions to manage GCR3 table")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
 drivers/iommu/amd/iommu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index ed9b440e6f56..479e3a19b76d 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -1942,6 +1942,7 @@ static void free_gcr3_tbl_level2(u64 *tbl)
 		ptr = iommu_phys_to_virt(tbl[i] & PAGE_MASK);
 
 		free_gcr3_tbl_level1(ptr);
+		iommu_free_pages(ptr);
 	}
 }
 
-- 
2.43.7

