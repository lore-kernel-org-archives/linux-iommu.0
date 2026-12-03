Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312208;
	b=EejcNBE2RQNvUT7a8fTptmRoKWh4f6jcJdN/okXKadE8pZEO7HpeSjxNP4gYtDpJ7mna
	 JNqatjy9CNQNMaMIPSIsNBJA3AXfKPqU307EJhUB5ItiyToeFdpzpkhAaBHRNuMYRg2F9
	 NzTBdiXqWjNuUWU79jGM744VWQXxXjbJdm/XRkY9VWvo8ULIQd/iwyBV6Cd0LdHDsyBUV
	 YLSxKiAoTYIfxwdvnYlTsF0Q0UVevG1pe8haViF6CwYoU7zSIbB0oEnRL+X2gtDjtzKQe
	 yat7k7JLkPLsaxnbopO6ums4qdcTKmZK7A1Mki+vWVdTlRQiMJij3ywxJJx/a8Ktugw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=wLVI4hf5FgiHx4bzwLZ+buN63C9tMYWk3cL5reqjcXw=;
	b=a0qaEsxRkPXOXx82PCRTxLITPnHohhj62O+MVT2TSA+BAJZA63hQWimeV2URYC8u0Vr+
	 6OpTdfeHmrHcH5LnwyNFbC0P4FC53P2qXKT8Ig0tDREYFUTJDhgq/zenY6EW+Z8k8RuNc
	 yAalnPfXziS/VIJlVO2al1eOe3f0XgAvIbUtz71RoOuU25pVke7cM1Z9uC9BefWipH8Gd
	 sfz6HXQtlX+cnS2Yl0CDEw7I7f7tWlX/i1xoFWqAc1tezkrChGR5J/d9k6RskQ1obO+2u
	 2mRtzB8PNZOszGCXM+RkVrQCrgFgoHSwR8ELHXctofGhxnQ0wB4ELUBeQlhrCTTzw9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=CaVHgZz0;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98191606A681
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 15:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98191606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=CaVHgZz0
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3869f03af6aso1291957eec.1
        for <iommu@lists.linux.dev>; Thu, 03 Dec 2026 07:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796312207; x=1796917007; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wLVI4hf5FgiHx4bzwLZ+buN63C9tMYWk3cL5reqjcXw=;
        b=CaVHgZz0Paw16GiAQVG5E293JvorCg7jyXp17KYLDsf/PrfrfMDLZwtLtG+TddDkiG
         G3DPObA0qKhJFpiGVC5MBJ10F2OykLTztYlJW5vKW74AfYpuzsLH3k3heAuVopzsN15r
         BClgaxGIK5PXy4kegz25cywNx7Pa1j5Et/Um0+U4RuAAZaA0G3u3srUqlKV6IMXOzH68
         pkj1GzntMyE6fuJTLQX4l+rwcyeyH+VRR3mbycpvlTPYCGpaoy59KtQSqVvGk74QR1ep
         8TBRkCDJd9OCbYONwKMb1LM03RoxAW9Mx4cZo+NRbMknjWK21AzuTUVxPMDvrM8BPkYZ
         XBLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312207; x=1796917007;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wLVI4hf5FgiHx4bzwLZ+buN63C9tMYWk3cL5reqjcXw=;
        b=pf2z5GWJKGSgk4Q00a0a+9zorpxEHEb+FYEXz5AiPXLxbhVRDXu3ImzNX99m7KgFN8
         qGMszvdxZM/LUUZAQEIkUi4sE02pOTYmBHob0oYG+YDaLJwCaaFJ4RlyLKGqeE2127BG
         P6dCbo7p0Tx2lg8zVEopzfBRk52EYSGt314H1JLZizGQQqNMeiGZUrVWAHiX8PtKWEXE
         IBO8WAGtFpRiJtfkpgD0ZkmFLwTHF3sd6tksVB+x34bvo2qmGdHwj2+j471bReT2QURQ
         q5d9AKCnmal2Hwoy+rrY8ESzihJkbCx7yeAR0COAfTxZiTb0PuEojvAOd3PqxbelGJzT
         EfFQ==
X-Forwarded-Encrypted: i=1; AL+hErGIUiaaZGirc9lWXH8525TL9pRK/w4Ki5W0xaHjjnpjr9ZucuVcMbVhjFZ+pkIiEfupWwSBWw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8OA60GlgJJqUSvk/2SPdORHglJqzC88WN8IaqW2rKtHjig+QWM
	tUfg91McclymdWId1phGoHpvvXrpU+ctQgQsIgENwog4DG8lBVG5BsdR0T5p+nwT+Yw=
X-Gm-Gg: AZFdTZe5MfqOLaW4cyuoDqQ5A0HL9rlZfGwRtum3iBl//oJi1yHsA1Eg85BcgnDllmD
	Ps4dTUL9Ba41uMWg4fyRseEcIEwBlPTzRiTVY9fD9W2KCW/qvHqyeGYhk8H/VFyeIsIS8H74oOQ
	vbexEInfz8j21/f2RP/1Co8sC6i1GqWsRwm3rMam6Uwh6dtszQeqfws+0Suk6JOBc9mf01FCEXY
	lORKD+u102gugdujSMzHoHvQc6vkImXQECDlkxe+IQPEXFBu4H5iYg2mdT8Vrm/xi2OIqmLhhGJ
	hG8862s4h6Fwk8jvrPuSlSDqAZ4iU6ihd1IZE+eST593loFKg7z7YDRsjK7HzWVTWP8P92X8Q6i
	8doFCSgILjh5H/yaBgPahTNlfxLRSDokZ6WdqF0UzsavvGbDGoxssNUawQFt0+nxRKS1LLQFojn
	lkN1sFIFnFCul7Tw/sz3fknynAdSuwlKVjzpiLjc7WnkF77U5i+sEEW5o5NBr7hn0UWXxN4tAAc
	OFmRiummZEesPs+W3NvFDy3XmgemEgdD8yeD+P3nn8ZEvsUGns78nqKq2yWA4hV8muHHXgeB8q+
	2vk=
X-Received: by 2002:a05:7301:4d02:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-38742cf7cfdmr2341854eec.5.1796312206401;
        Thu, 03 Dec 2026 07:36:46 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm130328725eec.23.2026.12.03.07.36.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:36:45 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZ8rU-00000006lIB-2LN9;
	Thu, 03 Dec 2026 11:36:44 -0400
Date: Thu, 3 Dec 2026 11:36:44 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 15/23] dma-contiguous: Derive shared alignment from
 DMA attributes
Message-ID: <20261203153644.GA1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>

On Thu, Dec 03, 2026 at 02:13:21PM +0100, Marek Szyprowski wrote:
> On 02.12.2026 10:54, Aneesh Kumar K.V (Arm) wrote:
> > Confidential-computing shared DMA allocations require CMA backing memory
> > to be aligned to the architecture shared-memory granule. Passing explicit
> > alignment orders through the DMA allocation stack exposes this derived
> > constraint to callers and requires separate preferred and mandatory values.
> >
> > The DMA core already records whether an allocation needs shared backing in
> > __DMA_ATTR_ALLOC_CC_SHARED. Pass allocation attributes to the DMA-contiguous
> > entry points and derive the mandatory alignment there before calling CMA.
> > Preserve the existing alignment clamping for ordinary allocations, while
> > rejecting shared allocations whose granule exceeds CONFIG_CMA_ALIGNMENT so
> > callers can fall back to the page allocator.
> 
> Do we really need to pass the information about required alignment to every
> low-level allocator? I think that all low-level allocator obey the common rule
> that the buffer is aligned to the nearest power-of-2 larger/equal to the
> requested size.

The CMA API is a little weird and doesn't do that..

dma_alloc_from_contiguous() is probably the wrong API for the users,
all of them are doing like this:

			page = dma_alloc_from_contiguous(NULL, 1 << order,
							 order,
							 false);

Which effectively makes everything aligned to the size in the first
place. 

I don't really understand why we have both

static inline struct page *dma_alloc_contiguous(struct device *dev, size_t size,
		gfp_t gfp, unsigned long attrs)

And

static inline struct page *dma_alloc_from_contiguous(struct device *dev,
		size_t count, unsigned int order, unsigned long attrs,
		bool no_warn)

Can't the atomic pool just use dma_alloc_contiguous with a size
instead of the other API?

I say this because:

> IMHO it would be much easier to ensure that the caller simply aligns the
> requested buffer size to the shared-memory granule size?

The overal design of this series is to hide the set_memory_decrypted()
inside the allocators.

So, IMHO, it is a mistake that cma_alloc() or related isn't calling
the set_memory_decrypted, and all the remaing calls to
cc_make_shared() look misplaced to me because they are not immediately
linked to a low level allocator.

dma_alloc_contiguous() has attrs in this series, and it can be updated
to call shared versions of both the plain and CMA allocators and just
return already shared memory directly.

This would eliminate the rest of the open coding of cc_make_shared(),
I think.

With another little fix to allow the NULL dev we can just use it in
the atomic pools directly. For example a little helper like this:

static struct page *atomic_pool_alloc_single(struct dma_gen_pool *dma_pool,
					     unsigned int order, gfp_t gfp)
{
	unsigned long attrs = dma_pool->cc_shared ? __DMA_ATTR_ALLOC_CC_SHARED : 0;
	struct page *page;
	void *addr;

	if (cma_in_zone(gfp)) {
		page = dma_alloc_contiguous(NULL, PAGE_SIZE << order, gfp, attrs);
		if (page)
			return page;
	}

	if (dma_pool->cc_shared) {
		addr = alloc_cc_shared(gfp | __GFP_NOWARN, PAGE_SIZE << order);
		return addr ? virt_to_page(addr) : NULL;
	}

	return alloc_pages(gfp | __GFP_NOWARN, order);
}

Shows how it would be organized.

This helper is quite close to what __dma_direct_alloc_pages() does, so
perhaps there is some room for further sharing in this twisty maze of
allocator paths we have :\

Jason
