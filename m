Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330596;
	b=S97VePhWoP8Ef8v1siv5MOEMUhuS1I4ha5PH/wp8NPqTu1twIy5hzlG4dQomZUaqZhuY
	 hAk0iFw5o88DAlxmQAGjlB6ChqXyHVFYQpRwofEVzIyghfkH8iOtUj/KQU1mpcVYF+/V8
	 bSQSncXfGrTo05gD+kYkobD/myYA2dtC7cvmjst1Rsbt+VfSvsa5wK9+vJnNT/UEqH05c
	 shjDC2dNgPFLeHHo3WAr2Q/hlq5hy0dNKygBg5UHVuEl4YyYVoC+HqodeICMRR7Xq/YTj
	 ReActA/eKeFD6pTORe4fhkOj9sq/4VE9mmZNHzfgrhWl7k/ZVC92iZ3lAXVOUolUPLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330596;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=x2M5so6ARk+cLejZdceMfIS6WiElUHKwKKBO+5EFZaQ=;
	b=RV9uhy77bfRB8m9VbB+VPMoG7TFDxn/34O055eJUSrAjHQIxjugdGkcvZQ7eflnRIpN7
	 dIOsljjYd0CAmxCXJcJ5gefKS4R6LdNZIvNRAuSKhxGLcLKQS4jxiybZifkQQOaTzMfwM
	 8fu4YwNIPOEaE5tNMVwJAOUFPqt7/UqgVOxm5fimXHri5CqzdvZYL+CU4tlnAIhQa7He/
	 szMGN3toMoTykmr2QjWaRng2etvOGUQzqQ50XdTFzfIJxxxxvjwBKMyaxsw6/nFUodAQd
	 T5syZ8xwe4+dci/IpxMNeSJX0AHkX9sh8SpME9YK8keL220ZTWlpnAG7K1yvoN4TUqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iCTRGHTi;
	arc=none smtp.remote-ip=91.218.175.199
Received: from mta0.migadu.com (out-199.mta0.migadu.com [91.218.175.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C454C606A322
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 10:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C454C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iCTRGHTi
X-Envelope-To: iommu@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=svldUaFL1/ZAuZXbgz99vfdemgOYBfKBFGFjOpDBJpc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330593; v=1; x=1797935393;
 b=iCTRGHTiF8WpZdXWeJmRLehKrfiU002/f8rjH6I0dYNzKBL5ZcI0Fq+Iso9fPbmbjZtonXsm
 rFVlwmDeHl2qs3CyeJ6mnkR/ep/o0Imbn6E8rbUVTkJLO1vFoCOsQB0KIPlh+wZL4qk7vy6c7BB
 PjiXSdw4inwUWfEnqZ2HbKOY=
X-Envelope-To: iommu@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 699eea163bfa01d6;
	Tue, 15 Dec 2026 10:29:53 +0000
X-Mizu-Trace-ID: 699eea163bfa01d6
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Subject: [PATCH 0/3] iommufd: charge memfd folios to the mapping owner's
 cgroups
Date: Tue, 15 Dec 2026 18:29:36 +0800
Message-Id: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqEMAxA4atI1gZs5wf1KuLC1NTJgFZSHQTx7
 nZ0+S3e2yGyCkeosx2UfxIlTAkmz8B9umlglD4ZbGHfxhYV0hN9UBx59D26QcM6Y0nEj1dJnSE
 HqZyVvWzXtWlvx5W+7Jb/Co7jBDUaOSJ3AAAA
X-Change-ID: 20261209-b4-for-memfd-cgroup-8bbe358ba1bc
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797330584; l=2415;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=svldUaFL1/ZAuZXbgz99vfdemgOYBfKBFGFjOpDBJpc=;
 b=LvP7K/OubV3Apvxxob84afotU1yIScO4PaDW5FzHV4krCZDHNDdu43HlGy/2xKHqWOo15/7Sa
 nSCWh6nkZA7DDfuLvAMkjBBBPs3NBUvOeS0Bktfe8iVjjBvdzdhszGK
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=

A memfd mapped with IOMMU_IOAS_MAP_FILE remains unpopulated when its
IOAS has no iommu_domain attached. An IOAS that only serves emulated-IOMMU
devices, such as an mdev, has no such domain, so the first access can come
from a kernel thread instead, for example vfio_dma_rw() in the i915 GVT-g
worker.

memfd_alloc_folio() then allocates the missing folios, and the hugetlb
reservation and folio charges resolve their target cgroups from
current->mm. For a kernel thread current->mm is NULL, so the memcg charge
lands in root_mem_cgroup and the hugetlb cgroup charge in the worker's own
hugetlb cgroup (usually root), instead of the mapping owner's cgroups. A
process confined to a hugetlb or memory cgroup can then bypass
hugetlb.<size>.rsvd.max, hugetlb.<size>.max and memory.max.

The series makes the folio charges use the mm that owns the mapping:

Patch 1: passes iopt_pages->source_mm down to the hugetlb reservation
and folio charges.

Patch 2: charges shmem-backed memfd folios to the memcg of the mapping
owner's mm, using a set_active_memcg() scope.

Patch 3: falls back to the root hugetlb cgroup when the mm has no owner,
like get_mem_cgroup_from_mm().

The problem was reproduced with a hugetlb memfd that is sized by
ftruncate() but left unpopulated, mapped with IOMMU_IOAS_MAP_FILE into an
IOAS with no iommu_domain. A small test module attached an iommufd access
and called iommufd_access_rw() from a kernel thread.

---
Hongfu Li (3):
      iommufd: charge memfd folios to the mapping owner's cgroups
      mm/memfd: charge shmem memfd folios to the mapping owner
      mm/hugetlb_cgroup: fall back to root when the mm has no owner

 drivers/dma-buf/udmabuf.c     |  3 ++-
 drivers/iommu/iommufd/pages.c |  9 +++++----
 fs/hugetlbfs/inode.c          |  4 ++--
 include/linux/hugetlb.h       |  9 ++++++---
 include/linux/memfd.h         |  9 +++++++--
 include/linux/mm.h            |  4 ++--
 mm/gup.c                      |  7 ++++---
 mm/hugetlb.c                  |  9 +++++----
 mm/hugetlb_cgroup.c           |  7 +------
 mm/memfd.c                    | 22 +++++++++++++++++-----
 mm/memfd_luo.c                |  4 ++--
 11 files changed, 53 insertions(+), 34 deletions(-)
---
base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
change-id: 20261209-b4-for-memfd-cgroup-8bbe358ba1bc

Best regards,
--  
Hongfu Li <lihongfu@kylinos.cn>

