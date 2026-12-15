Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330625;
	b=E9Q5wVBX04tC0c1mAJmeFl4Aq/+8LRs/kEIVEDEdJkvSN84uPQ/iiKx6xL8YULtfDTZB
	 jM1Ok1lEwg/h4rQQVAYh1MHbSUB3bjxPXEKq7/BnirZoS3UIcDOR7F20F+TnaaryEHkJs
	 AwFmuiElLkt+UlucvbQjL4I26HrVW0fLjWhqVxGls76DZuvURG9AkOvCg2gUaSfQv5qOf
	 c+q9yaV8ycLxOcUJ2YLIpCBwB6oWAgNgf//aMeY8QGvmkeBWlrISNX1dgvAicgYS1TplG
	 OSThsvKAK0hTNAVO3S7gLXO8LrRy0aL++8HKtVwyYTitrA345rMidQ+9kwLBhvbUOIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330625;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AM5PlVkKsFcFQnsVhu0z9IHvYI8ckyCEBm1x6Szhkd8=;
	b=dqX1SySMXNzwwFK0Ouhbbh5oS4i7LLApjX0lcOgmKibGc0eJMjeWZtNEWlZPVqym0urm
	 R32Qh4pd8juKkBMiMd8hVYdE95+HKh8by0rFA6hqb+uQSkpli0R9mdi5UgaL8j+z4Z3iM
	 BQBjTWBBVbBWwJSiS6tQXYIHCovwlN/5O+QJ+XcD9TcMrz3VmzZrh0XCuCQOlU+yIhgkk
	 KiIvOteTmo+G+aMN0e8dS3iNpEiZxsLxloDi97xioJzX3yFtoNJb49g+XHM6nIcY5IWWr
	 pg8N6AMhJ9la1vNaDVov1C9ri3ebv8y5Avh7NJDJw82WXzUkDIFjmvpBvBNL6lPm2Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GlaR0sGG;
	arc=none smtp.remote-ip=95.215.58.204
Received: from mta1.migadu.com (out-204.mta1.migadu.com [95.215.58.204])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE32606A322
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 10:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE32606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GlaR0sGG
X-Envelope-To: iommu@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=7a5qtq/t5fT9Okx+5DvnMyjjcX1ztOA+Zni/ZjSWVzg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330622; v=1; x=1797935422;
 b=GlaR0sGG/DCBy/dNdFftbOmteAt0ahtl56Kwmm7fliq5JqdfwbVQ3KBp/Gvoo65nZLlQn7TK
 9tlZm4YNZ8xalgeAWgykV38eoD8erE8MHyJcUkxdIHYhV9O0GNryuAP06iZ2KmhhNKZlQrc9jci
 lPXqLVgac1AM/IDvsyBTG7ng=
X-Envelope-To: iommu@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 085cfa0aa7be9232;
	Tue, 15 Dec 2026 10:30:20 +0000
X-Mizu-Trace-ID: 085cfa0aa7be9232
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Tue, 15 Dec 2026 18:29:38 +0800
Subject: [PATCH 2/3] mm/memfd: charge shmem memfd folios to the mapping
 owner
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-for-memfd-cgroup-v1-2-124d43ed4e63@kylinos.cn>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
In-Reply-To: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
To: Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, 
 Dave Airlie <airlied@redhat.com>
Cc: hongfu.li@linux.dev, dri-devel@lists.freedesktop.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 iommu@lists.linux.dev, linux-mm@kvack.org, kexec@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797330584; l=2049;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=giifb1TriHn5EI2s/tVS3MopBAp4CQalA/HkgipsoaU=;
 b=MT5KzHwpaVvbA2mE1IseTFw7EQOj3fAplAvj1jcyOyvrXv1AszvLNqPvF3U2b37WkwleKgG4u
 sdPXGJCeEMxBKBD9EZ87AUexSNrH6bggSS/1lmwwoIModm2ro9+z81e
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=

From: Hongfu Li <lihongfu@kylinos.cn>

When a shmem-backed memfd is mapped with IOMMU_IOAS_MAP_FILE and
populated on first access, memfd_alloc_folio() calls shmem_read_folio().
That path has no vma and no faulting task, so shmem_get_folio_gfp()
derives fault_mm as NULL and the newly allocated folio is charged with
mem_cgroup_charge(folio, NULL, gfp), which falls back to current->mm.
For a kernel thread, current->mm is NULL, so the charge lands in
root_mem_cgroup and the owner's memory.max is bypassed.

memfd_alloc_folio() already receives the mm that owns the mapping from
memfd_pin_folios(). Derive its memcg and run shmem_read_folio() inside a
set_active_memcg() scope, so the charge no longer depends on current->mm.

Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 mm/memfd.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/mm/memfd.c b/mm/memfd.c
index 5247001cd301..a151699cbdc5 100644
--- a/mm/memfd.c
+++ b/mm/memfd.c
@@ -18,6 +18,8 @@
 #include <linux/shmem_fs.h>
 #include <linux/memfd.h>
 #include <linux/pid_namespace.h>
+#include <linux/memcontrol.h>
+#include <linux/sched/mm.h>
 #include <uapi/linux/memfd.h>
 #include "internal.h"
 #include "swap.h"
@@ -75,8 +77,9 @@ static void memfd_tag_pins(struct xa_state *xas)
 struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx,
 				struct mm_struct *mm)
 {
-#ifdef CONFIG_HUGETLB_PAGE
+	struct mem_cgroup *memcg, *old_memcg;
 	struct folio *folio;
+#ifdef CONFIG_HUGETLB_PAGE
 	gfp_t gfp_mask;
 
 	if (is_file_hugepages(memfd)) {
@@ -170,7 +173,13 @@ struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx,
 		return ERR_PTR(err);
 	}
 #endif
-	return shmem_read_folio(memfd->f_mapping, idx);
+
+	memcg = get_mem_cgroup_from_mm(mm);
+	old_memcg = set_active_memcg(memcg);
+	folio = shmem_read_folio(memfd->f_mapping, idx);
+	set_active_memcg(old_memcg);
+	mem_cgroup_put(memcg);
+	return folio;
 }
 
 /*

-- 
2.54.0

