Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.90.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409370;
	b=IHJo4tALms11B0FICjJA1AAhe4/jJtRekKlt9Q//pMJDZzM/PHTM57mDOd9L0PmS3fHb
	 dIbCfF3RsbneDkUbsaU3FbvWHfRPhC7BERfQe2t9yEkenayjknddo08eABqn9NWBGxHiZ
	 yDy60LrKmY3G06skKJexta7tPN3a3KsRenjZyffSJnbHvaPP8WXRUzMftURDlqsgQz3PO
	 qJJkNhqv2AQvUtmCKrj63AgiPHbJXY07lEBHMbekOImcGt9HQjUZHTkxWwSObBjNcCsQG
	 2D82ykp3BXN2Lze/5wCrJfh9/RVRH3Zq3kTbtoRLhawz+U/oPtD2m/So4OVO02mMG2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409370;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=9jphEumrSi8X9lMAs/Sr/aC2il9DTi2Ls3Q6NBRjnGk=;
	b=xN9sGqAazUR9rW5zbUckP9I7eH0wp9qBC+wCLLQyI6O+mTsZKqQs20JCZenS+sWgLMGE
	 jC0T1Ph6yOnJJ/tURBuoFsG8YHbQ8eTkjkjgyEbQSWde+XxL08DeH3e0Qv+2U+va40tYU
	 K8PmsEtq042q3SvR2luYq4e6xeBKZtsv2yC8aE1q38KpVKhN/nw9DyXGSSOeVffsmLi6s
	 /29QuTUbND/264gsD2OYU9UYTxcpFYYb1dXReLROpH6Xvy46EN+Pg9bijGpkGXbokGkdZ
	 VDnaUcTpDAiL6GJWWyUoumK0gR7NB9JapZhPcFjlhI6ja1hLfy3TLHlGkvSlpzCFLBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=CT1Y3D37;
	arc=none smtp.remote-ip=207.54.90.49
Received: from esa3.hc1455-7.c3s2.iphmx.com (esa3.hc1455-7.c3s2.iphmx.com [207.54.90.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04D1606A31F
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 08:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B04D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=CT1Y3D37
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797409370; x=1828945370;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=SgDjcIUkXqhCjZdOJhKBfIGMdjpQGFYpRWzmLba/j2k=;
  b=CT1Y3D37uoYAHdB25mYqRKQ+7qrcB4WbbEVHXbfM5JL3+Gl31VSyMT8q
   ZW1gUmDSRXHvdWj7Eu+uQiv83omIo6SgD3mFybEgD1n+BBHsobjh1Hpm8
   37gAU+A2pqAea7P8OQC08vj40XI8SgcypxPaX+HEd3BHksOxdHVSgMAUS
   5v69iwwfJZSBQybRv+u8KXDj3GeoItInakxMOUutlvmOBndvHQPXfJ6qf
   5QD4MYKDCDkKrnMQPcFXMG2Wb5SyjVgiZEDbs5RTJAdCQ9JT1rS4CUbKl
   GPnY/xcLJpZ/att00H6Vi0sEMlyriL2MMztvQQQf241ObBe4KcWCG878x
   w==;
X-CSE-ConnectionGUID: 4q6eIM+KSWyu7An6E2bH2g==
X-CSE-MsgGUID: LKtcHe7mSLqFtyAUuRRD7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="265576005"
X-IronPort-AV: E=Sophos;i="6.29,106,1794841200"; 
   d="scan'208";a="265576005"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa3.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 17:22:42 +0900
Received: from az2nlsmgm3.fujitsu.com (unknown [10.150.26.205])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id A81AF1C000F3
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 08:22:41 +0000 (UTC)
Received: from az2uksmom3.o.css.fujitsu.com (unknown [10.151.22.205])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm3.fujitsu.com (Postfix) with ESMTPS id 624CC1802AC9
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 08:22:41 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.9.238.150])
	by az2uksmom3.o.css.fujitsu.com (Postfix) with SMTP id 98879100036B;
	Wed, 16 Dec 2026 08:22:37 +0000 (UTC)
Date: Wed, 16 Dec 2026 17:22:35 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Atish Patra <atish.patra@linux.dev>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Robin Murphy <robin.murphy@arm.com>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Will Deacon <will@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Petr =?utf-8?B?VGVzYcWZw61r?= <ptesarik@suse.com>
Subject: Re: [PATCH v6 6/8] dma: swiotlb: Centralize memory-encryption pool
 sizing
Message-ID: <ayJE9z7gxOF4fI6Q@FCCLS0092175.localdomain>
References: <yq5awlrt3dwo.fsf@kernel.org>
 <yq5av77c92oo.fsf@kernel.org>
 <aseRzPshcoys7AJS@arm.com>
 <yq5ao6d48dqr.fsf@kernel.org>
 <auR0fT1yrKQ9wbm8@FCCLS0092175.localdomain>
 <yq5a8q3d9oe6.fsf@kernel.org>
 <avRKiCBs81XSYMqW@FCCLS0092175.localdomain>
 <yq5a33t6qrvc.fsf@kernel.org>
 <awk97nvn_HKgONmF@FCCLS0092175.localdomain>
 <fa75580b-c1f3-4d12-baa0-0b2e602c8af1@linux.dev>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <fa75580b-c1f3-4d12-baa0-0b2e602c8af1@linux.dev>

On 12/14 12:19, Atish Patra wrote:
> 
> On 11/27/26 12:32 AM, Kohei Enju wrote:
> > On 11/12 15:43, Aneesh Kumar K.V wrote:
> > > Kohei Enju <enju.kohei@fujitsu.com> writes:
> > > 
> > > > Hi Aneesh,
> > > > 
> > > > On 11/01 09:47, Aneesh Kumar K.V wrote:
> > > > [...]
> > > > > > Hi Aneesh,
> > > > > > 
> > >   [ ... 35 lines skipped ... ]
> > > 
> > > > Overall, I would prefer the dynamic sizing approach. However, I believe
> > > > the initial pool size still matters.
> > > > 
> > > > Also, as Catalin pointed out earlier in the following message:
> > > > 
> > > >      https://lore.kernel.org/all/ann6noRzoPLL9kDY@arm.com/
> > > > 
> > > > the arm64 adjustment also reduces the target size used for dynamic
> > > > pool allocation, since both the initial pool and dynamic allocation
> > > > currently use default_nslabs.
> > > > 
> > > > I am testing the patch below to decouple the initial pool size from the
> > > > dynamic allocation target. It adds swiotlb_adjust_initial_size() for
> > > > callers that only want to reduce the initial allocation, while keeping
> > > > the existing swiotlb_adjust_size() semantics for callers that want to
> > > > adjust both sizes.
> > > > 
> > > Should we instead update the logic so that reducing the swiotlb size
> > > leaves the dynamic allocation size unchanged, while increasing it also
> > > bumps the dynamic allocation size?
> > Sorry for the late response.
> > 
> > That makes sense for the arm64 and RISC-V cases. However, for
> > plat_swiotlb_setup() in arch/mips/cavium-octeon/dma-octeon.c, I'm not
> > sure whether we also want to preserve the dynamic allocation target when
> > reducing the initial pool size.
> > 
> > Do we want that change on Octeon too? If not, I'd prefer a separate API
> > so that we can preserve the existing behavior and explicitly update only
> > the callers that need to reduce the initial pool size independently of
> > the dynamic allocation target.
> 
> I tested both approaches on Nvidia Grace hardware for pKVM guests with 1G/2G
> with ACPI.

Hi Atish,

Thanks for testing both approaches.

> It seems to solve the boot problem with SWIOTLB_DYNAMIC=y. However, the
> below warning still appears 3-4 times as the virtio-block keeps using the
> default
> pool (sized by default_nslabs) until swiotlb_dyn_alloc is done in the
> workqueue.
> 
> virtio-pci 0000:00:01.0: swiotlb buffer is full (sz: 65536 bytes), total 512
> (slots), used 481 (slots)
> virtio-pci 0000:00:01.0: swiotlb buffer is full (sz: 262144 bytes), total
> 1024 (slots), used 929 (slots)

When the existing pools cannot satisfy a mapping, SWIOTLB queues the
worker and also tries to allocate a transient pool for that request.
The warning means that the DMA mapping failed on that attempt, but it
doesn't tell us whether the block I/O ultimately failed. Were the
warnings the only symptom, or did you also see I/O errors or noticeable
boot delays?

> 
> Can we invoke swiotlb_dyn_alloc() earlier (e.g., in a postcore_initcall or
> subsys_initcall) just for confidential guests (mem->cc_shared)
> to avoid these spurious warnings ? Any other mechanism would do as well.

I think the initial pool size is still an open question. My earlier
proposal was to let arm64 reduce the initial allocation without also
reducing the target size for dynamic allocations. That lets us tune the
two independently, but it doesn't tell us how much space we need for
early boot I/O.

I'd be reluctant to trigger an early allocation based on mem->cc_shared
alone. As Will pointed out in the earlier sizing discussion [1], some
guests may never use the default pool. If the warnings were the only
symptom, I'd prefer to keep the on-demand behavior.

[1] https://lore.kernel.org/all/asYiOgskwi8JYLe_@willie-the-truck/

Thanks,
Kohei

> 
> Happy to test it in our setup whatever approach is agreed upon.
> 
> > Thanks,
> > Kohei
