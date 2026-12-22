Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929722;
	b=dpLYjokf7ezKHr4BEuPRaKXVDnewH4fdpxk/nZJmGnw0fverUKsNaGKkIS+O4jmwrQsu
	 6GLtfeVQ0S2JzMRobGNPIAyGkT6vZEhK4i7J5pWIG4Np7GeZCcKTCkhotaLJk9bgAgCJt
	 Q22hrDB7v0thF2jVXAF/hSLsy3S36aAQVjqUe/k3jHCEIxvDY31yPdEoEI7YMkoVZa7fZ
	 d5NY4Zrf3XfLCgI2C16yU35k1zYVvgB+PRHs4RXDfmfkTB0BvKObhWWA2KRBxwLzFnODp
	 fb4IqJnmDTLKXpfg0BdBNMbrFVakMs6M5vAUD5ndE9SowhSg3oYsHjfQ8bZGWzPrJPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929722;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ig5sEc0g0EhVgdV1d8TcN+igdhHHy8yslyBrhzSztbU=;
	b=TxrrLd6q0WGEVKkvQYG+6TONhfCxomUy/QLgQSojIbOZ+dgmp7CuF5Frt1Urpikkqplk
	 6fchthWwnw4K/bFxwYKm0eaGrK8YyERMgkbrOJyVy4W5IUPw88ruXnGNE6XQGxmUYR6mh
	 jt0yOcsvnX/5jqw1ll+enU3nOdLMGQ30AdQIRIYDtlGtG6O71FWFEDEjuqNoMX/bvdEEN
	 4mPYG6eT9WE+joasvEPl0sb6xO4BbVrt+8BODqWJP2i5zWNU8F2tv7/sxKvP3kcH4q0+K
	 1ji/xPVtTmeZy3HJOKKHDnMLMfkSmy0/9CqDCGLSTXt6gg1H+sJGPWEFYRmPfyGNXPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EDQiQTIJ;
	arc=none smtp.remote-ip=95.215.58.12
Received: from mta1.migadu.com (out-12.mta1.migadu.com [95.215.58.12])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF979606A333
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 08:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF979606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EDQiQTIJ
X-Envelope-To: iommu@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=+k2TeY09NGpuauTd3dDOj6SwHsj9qa6KFw6Qq5B8O6s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797929718; v=1; x=1798534518;
 b=EDQiQTIJcBpiRjWPeUilfje5kVvtDyxV/Buk4mQJKkThJiVkxvhO/s8JIxQurM8NIz151dTr
 rQZjmw4uPnOpf453jZgx66VoBF+RfP+hbnd3f8tNpV4MxJpfEtmwfgjeC810GsrvGGDCeOuwDMz
 yRh2bVMQjqeezLh2Dk9/mzTA=
X-Envelope-To: iommu@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id f40ea4b5b7cb7ed2;
	Tue, 22 Dec 2026 08:55:14 +0000
X-Mizu-Trace-ID: f40ea4b5b7cb7ed2
X-Migadu-Flow: FLOW_OUT
Message-ID: <49c32a27-5bc5-4ec3-af9e-3aaf9eb71f0b@linux.dev>
Date: Tue, 22 Dec 2026 16:55:02 +0800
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
Cc: hongfu.li@linux.dev, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
 Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>,
 "Gregory Price (Meta)" <gourry@gourry.net>, Dave Airlie
 <airlied@redhat.com>, dri-devel@lists.freedesktop.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 iommu@lists.linux.dev, linux-mm@kvack.org, kexec@lists.infradead.org,
 linux-kernel@vger.kernel.org, Hongfu Li <lihongfu@kylinos.cn>,
 Luca Boccassi <luca.boccassi@gmail.com>, jackyli@google.com
Subject: Re: [PATCH 0/3] iommufd: charge memfd folios to the mapping owner's
 cgroups
To: Ackerley Tng <ackerleytng@google.com>, Mike Rapoport <rppt@kernel.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <a970129a-57eb-4771-82d9-5089b0464b9a@kernel.org>
 <9c324260-0022-4d1a-9318-d430e118249d@linux.dev>
 <31673a10-a223-40c4-8800-fa4ffaca0741@kernel.org>
 <ayPy3eSzEWcAfZCw@kernel.org>
 <CAEvNRgF_rv2-bd2fQK7a+UP+fp60tqCOHFP=9E+KvkdKwD4wqQ@mail.gmail.com>
From: Hongfu Li <hongfu.li@linux.dev>
In-Reply-To: <CAEvNRgF_rv2-bd2fQK7a+UP+fp60tqCOHFP=9E+KvkdKwD4wqQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 12/18/26 00:12, Ackerley Tng 写道:
> Mike Rapoport <rppt@kernel.org> writes:
>
>> On Thu, Dec 17, 2026 at 10:33:28AM +0100, David Hildenbrand (Arm) wrote:
>>> On 12/17/26 09:36, Hongfu Li wrote:
>>>> 在 12/17/26 16:05, David Hildenbrand (Arm) 写道:
>>>>> On 12/15/26 11:29, Hongfu Li wrote:
>>>>>> A memfd mapped with IOMMU_IOAS_MAP_FILE remains unpopulated when its
>>>>>> IOAS has no iommu_domain attached. An IOAS that only serves emulated-IOMMU
>>>>>> devices, such as an mdev, has no such domain, so the first access can come
>>>>>> from a kernel thread instead, for example vfio_dma_rw() in the i915 GVT-g
>>>>>> worker.
>>>>>>
>>>>>> memfd_alloc_folio() then allocates the missing folios, and the hugetlb
>>>>>> reservation and folio charges resolve their target cgroups from
>>>>>> current->mm. For a kernel thread current->mm is NULL, so the memcg charge
>>>>>> lands in root_mem_cgroup and the hugetlb cgroup charge in the worker's own
>>>>>> hugetlb cgroup (usually root), instead of the mapping owner's cgroups. A
>>>>>> process confined to a hugetlb or memory cgroup can then bypass
>>>>>> hugetlb.<size>.rsvd.max, hugetlb.<size>.max and memory.max.
>>>>>>
>>>>>> The series makes the folio charges use the mm that owns the mapping:
>>>>> Is that only a hugetlb problem or also an ordinary memfd->shmem problem?
>>>> It is also an ordinary shmem memfd problem. Patch 1 handles the hugetlb
>>>> case, and patch 2 handles the shmem memfd case.
>>> Ah, I missed that piece, thanks.
>>>
>>>>> Charging to the owner is just like what we do during ordinary GUP, right?
>>>> Yes, charging to the owner is what ordinary GUP/faults do: when a
>>>> fault or GUP faults in a page for an mm, the charge is resolved from that
>>>> mm (vma->vm_mm / mm->owner), not from the task that triggers it.
>>>>
>>>> The memfd folios are populated without going through a VMA fault, so the
>>>> series uses the mapping owner's mm recorded in iopt_pages->source_mm:
>>>> patch 1 passes it down for the hugetlb charge, and patch 2 sets the active
>>>> memcg to the memcg of its owner for the shmem charge.
>>> Ok, so the general idea of not charging the caller makes sense to me.
>>>
>>> ... but passing in an MM to memfd_pin_folios for charging purposes? That looks a
>>> bit odd to me. Why not pass in a memcg?
>>>
>>> But I also wonder: shouldn't we have a different mechanism to set/remember who
>>> the memcg of a memfd is?
>> It gets even more interested if memfd is sent with SCM_RIGHTS. The memcg
>> charge remains behind which is an issue for systemd's fdstore AFAIU.
>> Adding Luca as well.
>>
> +1 Google does have this issue too, in the context of guest_memfd (or
> guest memory in general).
>
>>> I have the faint recollection that this was raised before by Ackerley regarding
>>> guest_memfd. Let me CC him if he remembers what I have in mind.
>>>
> Yes, thanks for reaching out! Jacky and I raised a subset of this
> issue.
>
> == How we had this issue with guest_memfd
>
> * guest_memfd is used for guest (VM) memory
> * We want allocations to be charged to the guest's memcg instead of the
>    VMM's memcg
> * We initially did the allocations in thread configured with the guest
>    memcg, only to find that it still gets charged to the thread group
>    leader's memcg (in our case the VMM's memcg)
> * Why: all threads share the same mm, filemap_get_folio() charges
>    current->mm's memcg, which is the VMM's memcg
>
> == Why I think this issue exists
>
> I agree with David, I think memfd_pin_folios()'s oddness begins with
> mem_cgroup_charge(), which accepts mm instead of the memcg directly.
>
> This nudges callers to make allocations in the entire thread group to go
> to the thread leader's memcg. filemap_get_folio() also got nudged to do
> charge to the thread leader's memcg. guest_memfd uses
> filemap_get_folio() so gmem also charges the thread leader's memcg.
>
> set_active_memcg() could be a workaround but that seems awkward.
> (Looking at get_mem_cgroup_from_mm(), maybe the part that considers the
> active memcg should be refactored out of get_mem_cgroup_from_mm().)
>
> For shmem, is charging the thread leader and ignoring the configured
> memcg a bug or feature? Now that shmem has already been charging the
> thread leader, is changing that okay or is it a userspace breaking
> change?
>
> == Sending fds is a problem for us too
>
> We have exactly the issue wrt sent fds that Mike raised. Continuing the
> scenario from above, we always want the guest to be charged for the
> allocations even if the other process (a little like virtio-vsock),
> touches the memory first.
>
> I think for IOMMU_IOAS_MAP_FILE it is a bit more obvious that the file
> being mapped by IOMMU_IOAS_MAP_FILE doesn't really belong to the
> mapper. When the fd is sent, it isn't that clear to the kernel who the
> owner is.
>
> == Fixing this...
>
> I would prefer all fds (memfd, tmpfs, HugeTLB, guest_memfd, etc), to
> have the same way to handle this charging.
>
> Jacky (IIRC) had the idea of storing the memcg at fd creation time.
>
> When this was discussed at the guest_memfd biweekly, David raised the
> issue that if we were to track the memcg, there will be extra complexity
> since coming from memcg offlining.

Hi Ackerley,

Thanks for the detailed explanation.

Are you, or Jacky, already working on a fix for this issue? Or perhaps
you already have a better approach in mind. If so, I'd be happy to drop
my patch series and let you take this forward, so we don't duplicate
effort.

>>> --
>>> Cheers,
>>>
>>> David
>> --
>> Sincerely yours,
>> Mike.

-- 
Best regards,
Hongfu

