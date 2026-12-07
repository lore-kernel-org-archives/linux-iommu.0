Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650219;
	b=ZHy+1Lio2rWz84CaV7KWzzE9JMqwDKGw3PWLJqkYwTsMs1SkTISyMhv2bRnSBjajOahi
	 2OjZjje9CYWMxHLUj0HJJ28ot8Uw+sdDowUUq8VsClkl+Lns80w6IK3mXRXJR6IiWC8b3
	 wXLaxHUlfprxf6nUC1eC1XUAxkAPA/GtzUlILMIIsVoJNKnV+koV1EJ+TguUE49pFw8Tr
	 YrYW6SChRNU2OD6OTizeSwz2jGyN5v2XZmEszthAiZ2dazqzCv5C/zQ+G6F5l2jzgSx1o
	 T0yoH+2FPaRC6Jj4cuQNvdqtafdpeaKB1/ElADbgyHiNDTshxZcqPGT/8OfMdwaK+dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=M/hlJiJ91XSG1aWQOmtkSTYQ+bFHtcotCAWPnuD6mv8=;
	b=J5GawNYfHlIdXwD7MeIHk3Ylg/nXK3ZKB/d+Rac8dvF+pbxzlqj4htJFp5mVcjog42vo
	 SwTCG+I3dsvoBF50zktpA0e894i5eMR9Yxn9UUh2O5uL7ebkzdmfGjnaI2IngtZH5bB3I
	 4ASiTWpRvzYjGCgnqnL7qspF7BNPx4SXP01UiP1L4+zK2cOJnkDHWC9U2xX3fbMK/fkzy
	 VOdXcOJdBhIwyFU3S6moODg6pYwdzTdvmlBYpz4K5mgMbhlFDl669bJlpthuBsAP3npoR
	 dNc0BRwNGqzLVkwigH9ix8xl8zInPzio2gGK8DfLfdbRynIuPfk21/r4NPcCxfMuLWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=WeoIMCNt;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B61606A32D
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 13:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83B61606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=WeoIMCNt
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92123971d1bso31603556d6.1
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 05:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796650217; x=1797255017; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M/hlJiJ91XSG1aWQOmtkSTYQ+bFHtcotCAWPnuD6mv8=;
        b=WeoIMCNtrXGdSp0BINYf2XD1+6a132wMs8OZ5GnlVruc4Fal+lzqMQq8GihQogpme+
         VmWyHPXjE07u/ygplYZILz+VMpyUBcf1LkNIHuQjBL9i/PO9+rhgIfVvD6gZRVUYkU+t
         lFJsiJFaVJ+R3OzrlOfVAmNSy1lrwXvX2ZfbCAykOXP63kFApm42NQNh0zMHiVxnbMz+
         xj8jdYvU8sPGDlhg2fdMTOuQIkx8uyBFDYAcB8QFFLlBjEn25/LPJtEkJ0CUvhloHy8M
         b/6eW9nz5ad33PjPV0mG2HWwQ5oKecaTF3qFGl5yYa6pmwBawsNLWZE2H3N1f2wTdaB4
         +Xew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650217; x=1797255017;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/hlJiJ91XSG1aWQOmtkSTYQ+bFHtcotCAWPnuD6mv8=;
        b=K4Od7BtRFKrZ+BVQ6RwpVH7QB53bQfRMFdLYbSXbG9bYzNASl52dtcZVBYbB7Z9JUT
         qk+IjZfY3oY58wZdeTy+aOHANMPTFVPaBYhbOg9US7/ZtxtbYfdgDY8XNWn23CWza/61
         ZtpeIXbtX3FYi3b/Hvr1QKS4bRkCFmeMtAh6SLbGYNN5XK9v93mtANjig+X6muXB0VMh
         sxhGWPzlaBcOQQKc05KTy/gOZ6DpFiYzTeSM3Et0yNtBQkCpztDunK9/Ke8DhhuBVZCh
         lmPz7C8sbzp+e+rXcxT+GIjk9V5ocw8WneyA8RukZd0lRIdgbTdSPa7iVs/iUhiA4/7Y
         v9dQ==
X-Forwarded-Encrypted: i=1; AL+hErEbqEp1p7Pd+IsdeaSjJ5ezITGThOdbWkeSwcGk+No77Mk5q3P7e2SmGTq+CDEXLwbpAn8MoQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGtSGE5/3TQNChXmllFrUxJDjbFjSk7eF74Xp3gI1CJMM4wL3w5
	tmb2t8ekJPNZbL7K95o+tf3L/vehBSEGzXkxouNpli5qLFZVnn3guC9SkoyMHmswBrLq2yAvkfC
	hq90z
X-Gm-Gg: AZFdTZeeVATUqgAU0zdOR9l4uR8U36JRVijuQwgYTHUiaDpF+SMOHqR1yoXowmOBz4S
	EGKXuJbOP0YwR3i/IEi43TpLjEd16V64dk9FpqD+8mysxAGeaW2d8pd/B3UqeaqOdWhF1XjXPRX
	XnnWlIEsyG8m/h9d6//Y953BHV03y5Qa7eWiOs8ReNjAcnlwH48cB1OwvCzKHRu7RJqyN1Qax+W
	jl4N0hUMmyrOyzVyDgkAD5KgFIrUAXUErHj7Dr5ytweJgfmmI83PDb34M1yh+ikzKDKb/P+tQ3g
	qPwkpvLpak2tBUCtrCrG5jqZx3wqX+nanXtyTFFPk4CSiTqgusjoHsD7JX4Xo9uthAUnfPF4MGv
	joUG4TJBeh2i4F39HMgcm41Zy8Q8BE3drJqoAgHQf9wYXJh403zElG6mh7JEAAybE8XKCO53bLn
	5hONJuU3+kG4kwnOGUXk5GvldrYsNl8W9ivbQSt0uKHubu26JZv9dPeQfs3+NFBZKtrK6alYI7N
	kEIVO773FKCILyJKeNagsNX67z3B4YLOhrsru/oliS9XyxakU3/CsnYcMYGt4Lm+T7bQyB89l5L
	mN5UrU0S9T4qkBMde1249WHsKw9T/R+t8P89X8T6Pmcrx9+okbRnl+4ZtGC3E9OSoeSfzMsX7rY
	DfA/8KVTz
X-Received: by 2002:a05:6214:2507:b0:921:2e36:b781 with SMTP id 6a1803df08f44-921e244fc90mr159079856d6.16.1796650217258;
        Mon, 07 Dec 2026 05:30:17 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b8282sm90185036d6.45.2026.12.07.05.30.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:30:16 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaYnH-0000000HYyF-3VCd;
	Mon, 07 Dec 2026 09:30:15 -0400
Date: Mon, 7 Dec 2026 09:30:15 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, linux-coco@lists.linux.dev,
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
Message-ID: <20261207133015.GL1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <20261203153644.GA1074888@ziepe.ca>
 <yq5aa4mhterq.fsf@kernel.org>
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
In-Reply-To: <yq5aa4mhterq.fsf@kernel.org>

On Mon, Dec 07, 2026 at 06:43:29PM +0530, Aneesh Kumar K.V wrote:
> > This helper is quite close to what __dma_direct_alloc_pages() does, so
> > perhaps there is some room for further sharing in this twisty maze of
> > allocator paths we have :\
> 
> I can make that switch for the atomic pools. Backing memory successfully
> added to a pool is never released, so we only need to remember whether
> it came from CMA or alloc_cc_shared() locally, for pool expansion failure
> cleanup.
> 
> For dma_direct_alloc(), the allocations are freed later. On release, CMA
> backing needs its size rounded to the sharing granule, restored to
> private state, and released to CMA. Buddy backing from alloc_cc_shared()
> needs free_cc_shared(), which restores and releases the entire
> allocation.
> 
> Even if we open-code free_cc_shared(), the backing sizes can differ. CMA
> rounds to the sharing granule, while alloc_cc_shared() rounds further to
> a power-of-two number of pages for the compound allocation.

Just like the normal allocator this should all be hidden inside CMA's
API and not leak out.

Since the CMA free takes a size it should also be able to compute the
matching rounding that the alloc did.

> To use the same size when making either allocation private, we would
> also need to round CMA allocations to that power-of-two size. Otherwise,
> we still need to distinguish CMA from buddy backing before freeing it.

? We already have dedicated free paths from CMA, you need just to
trigger a CC free in all these case.

Jason
