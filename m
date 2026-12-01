Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131319;
	b=Mxl5/i5OLfLqiuciXpIABItBbI7nfWokv7C/EfHwWWHAjXvqPlvROnJBOEvr4i9R1HrG
	 UhNoTnlHeexuXnnIp7oMBN8E6KB4V2kFZtwEXTaA2Rf1+0NeFL/189YVGGmyN9G+eZZ1K
	 50ilxtxiqxstcuJyv5kOwY7nz4n+Y+oOyERP6YzP/y6TsLsNkLUadzzKeTq7+DLn/RIK5
	 kaPTJsg4x/HSbxTH5qBs4g6TzxR46dxSoV6MOp9+B0txF5FvyN902O2ZxFRyCUW/ufipM
	 hnkK0CeCPZ95FLnMeiTuN1lG4+bS3XrmmPSB6f3ETE5iiZ6t5J9UI9/zs3sFaYHv92w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WZ1mGEbMc/O1mLUq5FLQjGvnyRDcqjliNg3cIZlNtGI=;
	b=CqJtO4kds9EJNDvmxJmhzp3j6nlBBXidh4vZE0E41nvi+lY3TunWdQNE4QbmYQhEtnG/
	 /U7kSjBWzoNHoef4c0JcH9/705MH+j8+T8xYfoy5J3vEJfjbIrrOVyf9DqUIjmsJw0OTu
	 15iNajLUxBH8uSZwEjTZqEnjNXnQputn+qFeKi9Pqd3kRPjuzTjqa1SdblV3uG5lrhU3S
	 qbgPvqJkn2ImvaMA+UndRkBWnQOq7GsZ9WttJNJ0G6CbPEExabCHoUQC8KD41iHH7+lYd
	 TnK6hKuqXZ6cFRYDbiKOeYzQnapCfUEmNsEW4GixR5/1MkASupxyW4V4PvyDtOpmkfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=eKLt5fMd;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74A9606A325
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 13:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A74A9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=eKLt5fMd
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92157f2e8c1so109709976d6.1
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 05:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796131317; x=1796736117; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WZ1mGEbMc/O1mLUq5FLQjGvnyRDcqjliNg3cIZlNtGI=;
        b=eKLt5fMd4Lus1a2vPytNU3mneYB+EyvsLAlEEp+nT073LfZq2/7V5l0rwWkDcvbsv9
         MMY9G5eEHTx8OcS3/7mkMmFAWCPtMn9HJHYPKPDJRCC5Q5R6f/Rb8gaJ6/UiPPKiP3md
         8QqkarPMNvdbq9xmrSjMK2D+POCF+QCIng+c9ytmOUKR9YX7R66JNsu+QIRQ3Yjos665
         dN1EgXfG3QKBEPJZbFzj3UQYC3Xe/CoZwAe2fbkosV2yYs2sWOoQA6Ig3sFIJ9VAVw8B
         lyzZuxgRK3U/cB/B5YzNw2wqBSIprHI7gssEfIyBxVwMeJvzCwW9+lDojXywmNSwHTyQ
         8ErQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131317; x=1796736117;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WZ1mGEbMc/O1mLUq5FLQjGvnyRDcqjliNg3cIZlNtGI=;
        b=qe1AvGgfJvPZKGMjiv5cAw9ts97q6F96U+0wstdOFQBoow0EUqLhcJyEElzUtZCYnz
         7itYWsDQlLvsWn5YMe/kbToIWapDNgXCtxKc/KY300mSwa1ooHc+oqRZB+wPhlQZRupe
         K3wGZ5Woir1aKqz2pTk9NcsyAsC7A4rUvxQ0pE39khyz+Bv7LODOr1Nyw007fzpXS+Xe
         MrmCjflMPl8S7CU91Nv6YW8KDm4aZzbeSVC32sShehvF5ZUI3V95BHGNkAEONu4Tp4g0
         UkvfxvDaMUMwyekDYv9dsi+dFXaUU5JeJtziWTP9p9usFXtsoeM4t4qVeRf3grxhXb3t
         ICPA==
X-Forwarded-Encrypted: i=1; AL+hErGhpcF9Su5tUd4+by6g1l8slHLF9JJLWiTyvaTN+BtJYHXPOiGjHqWga8oBmFdbza4rQNPXyg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8TeLUe3Gws8km5zilQpey2bsCSM66ni8iDVbrCTgmrcAP1cJhR
	Tlr1KeScn9TgJgWfqi8iszYzba5zKy5R7C8+EXU/pV4dv4J1FpUVVO6mH73fi4I6bFk=
X-Gm-Gg: AZFdTZeyQgB4gZTE2mFhEfysn5oZnPy9lEApgbTIBQK9RW31EM20wdRj0p/J3M3NtjM
	8q26IDdnYqHTJUZ6/omwk+MBIA2t7k+wjrgEo3UEz75ONLsysQfUM0Hx8QXC0ULrkv9MRls0Fvb
	g9H4Rz2rGzrAvJuTfFtk2MdMv7Dx4581kb2jap1yHN827BEn0I/TxE4lkqlBDtNhoZCcQH9151r
	Pf8tmD4XjRMqkW71otfedjELK9A6lPLhInXeBBInXvQSeR2RzDrNp7b49TGqRFJPyy8kM6lwzBZ
	UAct0hV9HhyHEZ5xx77N8D+mLitzLHuT4gwB9hQbove9UK78coWFHCnDC6TrDDGSsrTaRv4fxVn
	c3fkMantnYqrGHfqxXtJKNPejY7MFmVc3/Kzcf+bo++g9K8edgmLD+1uKGULm+ksZG7IWY8faFH
	HPSLIK+gt3ArO/N1OwWUMRh4eTSSxnVmztVCOalTOkZvAWxProt01+jUkxfVrgva3m+Bc3fjPhl
	NG6TMU7XQaQuDjdlNQic16BwpbMw06ZU2B7Km990DLtLJecPdH5YMS9IyrJxbzgNwdziJGnMtX9
	Nxrf
X-Received: by 2002:a05:6214:2682:b0:91c:67a7:1373 with SMTP id 6a1803df08f44-92134b89818mr707056536d6.54.1796131317481;
        Tue, 01 Dec 2026 05:21:57 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d0e35sm323498396d6.20.2026.12.01.05.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:21:56 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYNnw-00000000mzp-0ke5;
	Tue, 01 Dec 2026 09:21:56 -0400
Date: Tue, 1 Dec 2026 09:21:56 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Christian K?nig <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thomas Gleixner <tglx@kernel.org>, Will Deacon <will@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Brian Starkey <Brian.Starkey@arm.com>,
	John Stultz <jstultz@google.com>,
	Mark Rutland <mark.rutland@arm.com>, Radu Rendec <radu@rendec.net>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>, Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	"K . Y . Srinivasan" <kys@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Long Li <longli@microsoft.com>, Paolo Bonzini <pbonzini@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v10 04/13] irqchip/gic-v3-its: Allocate shared tables
 using CoCo shared memory allocator
Message-ID: <20261201132156.GC1856591@ziepe.ca>
References: <20261116091137.94252-1-aneesh.kumar@kernel.org>
 <20261116091137.94252-5-aneesh.kumar@kernel.org>
 <awQd81MwZqi55gf8@arm.com>
 <yq5aa4mybbmv.fsf@kernel.org>
 <20261124134621.GI9566@ziepe.ca>
 <awhVoDXluqpncgcd@arm.com>
 <yq5ao6b83o6y.fsf@kernel.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5ao6b83o6y.fsf@kernel.org>

On Sat, Nov 28, 2026 at 10:09:33PM +0530, Aneesh Kumar K.V wrote:
> Catalin Marinas <catalin.marinas@arm.com> writes:
> 
> > On Tue, Nov 24, 2026 at 09:46:21AM -0400, Jason Gunthorpe wrote:
> >> On Tue, Nov 24, 2026 at 07:00:00PM +0530, Aneesh Kumar K.V wrote:
> >> 
> >> > Taking Jason's feedback into account, we could have the allocator
> >> > request compound pages and recover the actual allocation order with
> >> > compound_order(). That would avoid passing an order to free:
> >> > 
> >> > void *alloc_cc_shared_node(int nid, gfp_t gfp, unsigned int order);
> >> > void *alloc_cc_shared(gfp_t gfp, unsigned int order);
> >> > void free_cc_shared(void *addr);
> >> 
> >> It probably shouldn't be order here, that is hard to use. Just size_t
> >> len
> >> 
> >> And round up internally
> >
> > Minor point in favour of keeping the '_pages' naming and order is that
> > it makes it more obvious what alignment is returned for code that needs
> > it like the ITS. Otherwise we can just document it, I don't have a
> > strong opinion either way (only that it's simpler than what was proposed
> > earlier).
> >
> 
> Thanks. I'll keep the byte-based interface for now and document the
> returned alignment:
> 
> void *alloc_cc_shared_node(int nid, gfp_t gfp, size_t len);
> void *alloc_cc_shared(gfp_t gfp, size_t len);
> void free_cc_shared(void *addr);
> 
> This leaves room for a kmalloc-style shared buffer cache in the future,
> where allocations could come from already-shared backing memory. Callers
> would request a byte count without needing to know the underlying
> allocation order.
> 
> For now, the implementation will round up the size internally, allocate
> compound pages, and share the entire allocation. Will add this to the
> kernel doc?
> 
>  * Allocate a physically contiguous block of at least @len bytes, rounded
>  * up to the sharing granule and then to a power-of-two number of pages.
>  * The physical base address is aligned to the full allocation size.
>  * The entire allocation is shared and zeroed.

It is "power-of-two sharing granule" right?

And when doing the ITS conversions you'll need to min() to the
required alignments that Mark explained.

Jason
