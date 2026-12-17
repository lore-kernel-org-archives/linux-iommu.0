Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496612;
	b=BXOxLcFBEk0xr04pZwOEqQgokwwKMfZczYpUZjVjKZ8Rlb1tA/dD5z7w5GSfTP0ZUUJY
	 WHYBYVH0o69PiuSdk4+3ZH5b8quu0v2LkBnIp51COnvPyd6We7fX5ec4ifByL1thp2VNd
	 wCkaAKosvgYnmi0uAVz+fRsMruw6nR3AgESxydXNWCdonYYx3rxfp64JKvBKaPOwLugFP
	 2/ScZzr1UIWKGJBhEpbRP5fD3s2ZikxCFoyRXpDJmhZvaSjBs/x25IjlafVg+veXtYxgj
	 vkTMGUvSe7q6g4Pf0cCxRBEVyBYbl6SqfivR3KeBGWYveBSP9/RoHJxWCeefeOaozRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496612;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1szom4HNSdyonqVgIEDLfbfge4cjB8kF6xrIBxEakLM=;
	b=eIIPqZla2D3VmMVXW4L0+A0t5HqRaxfLDQUC80Nm3lLtSaVCNsH4PaoLaUXIRSZcWcpd
	 RBAcEI+y9p5cahcr/siudgKpwevpVYhFhav+alQhVmSqRPivOljD46S0ieo/yqBox4BOc
	 Uh/KF20ufs1ePUQldliU3SLUcwbh93m/PFbEDJ7I8sG7x3OrUSP9e4akEIUx9vWxb8asC
	 qgQGpS/GA6hFfzoe+YEb5ljsuiLy29rnGP9aOyHtjJNdhNdbjQcMFpmFLg1HN1nKigRzJ
	 bTzZjzdGjDHN+XXjjdBcyYkXjlfXmXA7TkJDhYA64bVPqPOiw99zn6dKJNcHpN8rOLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Itm047+L;
	arc=none smtp.remote-ip=91.218.175.22
Received: from mta0.migadu.com (out-22.mta0.migadu.com [91.218.175.22])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8067A606A6B3
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 08:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8067A606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Itm047+L
X-Envelope-To: iommu@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=2RwVXaopR7/k8saT4jR3bgIycgfEo4c7OFGzdnzvRRg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797496603; v=1; x=1798101403;
 b=Itm047+LipPEmGmMO+pl9FXPz0OuRf016Lrr5C1u7TVPmTKpp4DleVu6daggRsUriDoQIsoQ
 Wpii4/2bVZlivfDG6jEs/ONnewv6LdxyDu8V66czkhOEFgNTWYugIeaypi/eOkwFG5b3ud+etIK
 lT1qTIc6JFGAF8HKlx9gYG/w=
X-Envelope-To: iommu@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id c80744b3b917c86b;
	Thu, 17 Dec 2026 08:36:42 +0000
X-Mizu-Trace-ID: c80744b3b917c86b
X-Migadu-Flow: FLOW_OUT
Message-ID: <9c324260-0022-4d1a-9318-d430e118249d@linux.dev>
Date: Thu, 17 Dec 2026 16:36:34 +0800
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: hongfu.li@linux.dev, dri-devel@lists.freedesktop.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 iommu@lists.linux.dev, linux-mm@kvack.org, kexec@lists.infradead.org,
 linux-kernel@vger.kernel.org, Hongfu Li <lihongfu@kylinos.cn>
Subject: Re: [PATCH 0/3] iommufd: charge memfd folios to the mapping owner's
 cgroups
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
 Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, Andrew Morton <akpm@linux-foundation.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>,
 "Gregory Price (Meta)" <gourry@gourry.net>, Dave Airlie <airlied@redhat.com>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <a970129a-57eb-4771-82d9-5089b0464b9a@kernel.org>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <a970129a-57eb-4771-82d9-5089b0464b9a@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 12/17/26 16:05, David Hildenbrand (Arm) 写道:
> On 12/15/26 11:29, Hongfu Li wrote:
>> A memfd mapped with IOMMU_IOAS_MAP_FILE remains unpopulated when its
>> IOAS has no iommu_domain attached. An IOAS that only serves emulated-IOMMU
>> devices, such as an mdev, has no such domain, so the first access can come
>> from a kernel thread instead, for example vfio_dma_rw() in the i915 GVT-g
>> worker.
>>
>> memfd_alloc_folio() then allocates the missing folios, and the hugetlb
>> reservation and folio charges resolve their target cgroups from
>> current->mm. For a kernel thread current->mm is NULL, so the memcg charge
>> lands in root_mem_cgroup and the hugetlb cgroup charge in the worker's own
>> hugetlb cgroup (usually root), instead of the mapping owner's cgroups. A
>> process confined to a hugetlb or memory cgroup can then bypass
>> hugetlb.<size>.rsvd.max, hugetlb.<size>.max and memory.max.
>>
>> The series makes the folio charges use the mm that owns the mapping:
> Is that only a hugetlb problem or also an ordinary memfd->shmem problem?

It is also an ordinary shmem memfd problem. Patch 1 handles the hugetlb
case, and patch 2 handles the shmem memfd case.

> Charging to the owner is just like what we do during ordinary GUP, right?

Yes, charging to the owner is what ordinary GUP/faults do: when a
fault or GUP faults in a page for an mm, the charge is resolved from that
mm (vma->vm_mm / mm->owner), not from the task that triggers it.

The memfd folios are populated without going through a VMA fault, so the
series uses the mapping owner's mm recorded in iopt_pages->source_mm:
patch 1 passes it down for the hugetlb charge, and patch 2 sets the active
memcg to the memcg of its owner for the shmem charge.

-- 
Best regards,
Hongfu

