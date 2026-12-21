Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882477;
	b=PgHZmGjGjYL/BB7Kij54Urz6AqvcgZwCm6kXVrqPVpVmqmes8oSls0xIJlk48FiZAqG3
	 9dG9ddEKlGPfFt3DZ7Jj0DgS4Tfm5m0whbZ+knkZvtirR3FqcdCIwzmq5Gwt5UR62GBDT
	 Gc/5U6lvD9VMO18BO2yVIXTfwN/PSCcQgzhvv3fICN+YmuCZssBL/8jEeqvUeTPOAMjpz
	 zQwE1Gkc5E0kCFvil8cg5tZR8L+ybs5rItyCzxMzDMOl1lvWT9DHHcKtpWBlXrP7oBQ02
	 pNXmD27eJzBKdi+w2OLUTuL+/vwxxlop9mxRYlpGWU3WHwCGwrk33peQLEZInpYgUuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
	b=Tkevagvz/nvS9jknqZTPiUd0VRHzhhLfd3MMpmSx+5IxAgSFzIH+S30bFW9T/8Bgn368
	 H25/D7A/jKZXI/MLfVNsJM5q3wOcXfTWJ7v2rw7BHgCVuredgFxgbSIJN4+kebKt6Xa05
	 raqsxle2m7fPLqQpkveC52IiJ0iZ4cX0lDMIHFR4o26mXlxtDsNIWag25Z/yLjadFNKit
	 ctZz8NvjZJkj+ZG4LDoxrwsIjsCYxLL1WW3d1spzAYhpLjtUaw8HOgzqIBvmtITaCJr3f
	 ccTSIHwTkcrqbDDHDrdHUHIxUuT8m8BLBu3DJ+i30Q3asN1RPMM9Czht6tEeoZ8GiQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nw+z3u2l;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83072606A334
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 19:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83072606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nw+z3u2l
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94f7bb4890dso594869285a.1
        for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 11:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797882476; x=1798487276; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
        b=nw+z3u2lRDa2O+SnVH09qq77cfVVPQN720874OSFJmTHdmtm15r8wGxSVdE+ZEB0XA
         eUuNZdCixqq74tSmwahRUgFNCKo8NxhAaLzIs3uAumtzwS/Pr4AIsntJ2LocbI3R6/dS
         MQ0mAOqpHhMFaOQOistihl0nZuJRV5KIfpyT6EncsH3U2oUOkvhNTAwm3CrlH9pBGTUi
         OsOG7wTqgN1nFyiN8C+vffK4gBN3iXNfrdZaQAMVRwV8+Vw7TdmsyOmBnBQPr1QR6h5c
         JL3dMV1zF8QcqfGInnwx86LBZQko0HNPiR8NnQQw7ZD0rAl+qBjOh/Q4ym3IO35uLULT
         OX7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882476; x=1798487276;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
        b=O+M5bo/zNGcMgjNTum8/x9FcEikoZ/z8pxv81GlBk0h1U19KK+qkwS/2Im9gzdrBDC
         PZHJ6g8LctBLiXTAOuVEXC+sfoJBUPlyXJz7aW8Iq2H7j2fVuNoApyqMPG4kl3XeTzCR
         xHCNnCvIoFH/jPlAMQu0vtXiktv9Pc7ARGUCl1UGwliEFFvf/IKBqv8m1HScAehxWbac
         6YTXmtCw3pXnxoHYcWFMEfskFkyc6ffWnp+aVdXlQH1I6XiGYtnIsUmrQg+UXZORu/9O
         Su65sDqILR13DRCLAGg18iuWg4CG2L/RieB2njgmAZSxlCzQa5ambd6Uq0JvCqchNctt
         5P2g==
X-Forwarded-Encrypted: i=1; AL+hErGX58LEfUakRo0lfL/+TbL1QAavGh4d6zATIHo7bjG5U1ruOWgQ1bk/060EJgIoXCHVh3FDgg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG3uD+YuV+v5RUpZ7gs3N8v1F9reiwBXwejR08FQBM+0FCrQdIo
	E6boigH5tUZlQXk2vHw9R9ry66K0kmo6MLyjLEFA74HXD+zrgecD4XKvtwnZ2jVqQx0=
X-Gm-Gg: AZFdTZfxkaflghqctQp1u7bKrCc5beFk2Zo9/qYFrql4+f70AvWLmy/Awytv7987HBK
	lPN1E13BzUeDcJaPXBNcrMK9anovmQiKZEHNnG5TVNGt3jq/rFJ69ZnHaWRmi9rHwsGSAdLtMUi
	nblAjlLL3ALJoAaP3QNTpJZqYB+VqHXMR+buiCPDV9XpaHPAapJ9fs3KSe3/mZPxMGKTFJY7guV
	NhZz3jiUMQ4BYGaAX1sVAJ+efwXEkKuJ+BNCArOjQ+1XofS8gtSKrHivwD6/+FktmpPyK1ymtJq
	L9dxEiWFQ4DiSZJzeZfu4ntnaNS1XZfWovV17tDT3BicGXzleW39n9o2ebTuWxEUPdIvXrrsVkz
	rlkFGxoey0M585P29HLWPhGyc8M6NIPZ8tBY1jWp9PS4676FVao9TbK7fxlgIz98pNz3SfJD7Wb
	Dh6mpYs2zDLl8Z4WjJHPcPzVH8wMc8BgI/2pyE4gaq86dubQtjXqlLoOMMdNc+0q4skZ9YbLV3s
	Lu/FBDSEIiSZ6UAI6D6r/zZYj/9aPa2LYVOZpM4/TivyxZ9J9s267gdAwIBx7rEjrY7CcdyqaDD
	CptuBQp12IhV6MOrBlA7DIQrL3OmCHOcqwfXUnSNGkTebjy9ESW1UIiyxzHVeCdFJssIeaid2sP
	GW6I40eYieKd87D8Gp2+o8rq7B4lhtgc=
X-Received: by 2002:a05:620a:44cc:b0:955:7112:6f8 with SMTP id af79cd13be357-95571121151mr329571385a.71.1797882476362;
        Mon, 21 Dec 2026 11:47:56 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm626413585a.13.2026.12.21.11.47.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:47:55 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfjMR-00000001OJT-1BBs;
	Mon, 21 Dec 2026 15:47:55 -0400
Date: Mon, 21 Dec 2026 15:47:55 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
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
Subject: Re: [PATCH v12 00/37] coco: guest: Add a shared-granule allocator
 for host-shared memory
Message-ID: <20261221194755.GF134039@ziepe.ca>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <00e6c54c-3529-426d-9b1e-e122a8a6de20@kernel.org>
 <yq5av74rj4gm.fsf@kernel.org>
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
In-Reply-To: <yq5av74rj4gm.fsf@kernel.org>

On Thu, Dec 17, 2026 at 09:15:45PM +0530, Aneesh Kumar K.V wrote:
> "David Hildenbrand (Arm)" <david@kernel.org> writes:
> 
> > On 12/16/26 06:37, Aneesh Kumar K.V (Arm) wrote:
> >> 
> 
>  [ ... 300 lines skipped ... ] 
> 
> >>  mm/Makefile                                   |   1 +
> >>  mm/cc_shared.c                                | 245 ++++++++++++++++++
> >
> > Looking at the diff ... this feels misplaced in core-mm.
> >
> > As discussed off-list, it's just a coco-specific wrapper around the basic page
> > allocator interface.
> >
> > Is there maybe some place in drivers/virt/coco ? Or if that's for some reason
> > not doable, something new in virt/coco ?
> >
> > Long story short: I don't think core-mm should be involved in this :)
> 
> How about moving the allocator code to drivers/virt/coco/page_alloc.c?

It seems weird to put an allocator that alot of built in code will use in a
drivers/ directory..

So I'd go to virt/lib/ probably

Jason
