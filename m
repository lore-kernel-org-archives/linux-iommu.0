Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235940;
	b=WJHKeFTzLvHzFsViaSvKEDCV+dGzoHzrm56KvEkI+LMIkhVPrdlYufa/FELHasmPo9EA
	 9C4zgkSyz0aNi6NgzvmBvOrtLzcoMWuZe3Oivd/QDzZUK5UZoC5q7sjdkP/MgvOr/PPa9
	 tdQ1dLbsPDBg56O8pw1rfxJRTQez05R1MuvqbdVWGsx2+YNJsVpOlOVmfRBTSwJEc/3T4
	 pJGE//Wtys9Ctnq7sqprw0YWWIOxNOBFX4dTQDfWJIPRbm2BVDqpjCxVcrYJj0Vlc3GWq
	 1JZc4TR900un55UcFb7ymva9l66MhJgXRhZRpUMcYb0aK6m/vbTcemCLXu77qsfNFUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HCZ1qLBd1pzfcq5TNY7FTg1+gEG9/3B3iNlSE6PVi5g=;
	b=nSEQBh46Nh4J0DheBlLw9MD4NQL/tKr1Cw+TMnpRv2t9PxF5PuiFNkDuw3rapcUUuGG9
	 ++Sfm91noV3cK69+bEgp+BHtSzMtxZ3Q3Pbuu6gmEtdSK1EEwhTocoRgx9mMzfh2fUZvu
	 usFjgE8mZBBHENRTvj/JDUaF83Whs5hHa0T8KC8D0Q01vkQ7G5QCBsPuV2+yiOKgTipTZ
	 iE9By66jUB4BeFUm6T7QuG/9TITafFNYlha+RVTMzlTi7ZbiJBZIHSL072Pv+AYvdksSn
	 ByFo2GfkPXHzri3vsNzMlKEqV0BUirZtbetvwPTkOyHCbDhbCX8sx1b3kiXb4YZZfuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gv632qki;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D433E606A336
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 18:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D433E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gv632qki
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so3625ad.1
        for <iommu@lists.linux.dev>; Wed, 02 Dec 2026 10:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796235939; x=1796840739; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HCZ1qLBd1pzfcq5TNY7FTg1+gEG9/3B3iNlSE6PVi5g=;
        b=Gv632qki04KSP9NFnqI10C0wnVC3iyckmL+GXRaC2pN9cIkFjVa9DWesW3hIH8rxLm
         /bmBCTGgM3nZYzDnp9fEokkZMPclT4HA+jUTXPJbXgeTDbQ039GJvdPNF16ZjtlR1ii4
         A4+Xc4VHa9J+90W7NdvLl78vzBPHfY7RKXR9eqSOHMniEcsY3Vvh0e6sM+7Hw4NaqR/1
         l47nSeFfrbo/M3T1lmMCmsOblrGuaPLj1Jho6zTCDwgssc02KiAn7y+mjjkvSCZCY7yE
         zfAxP+NoURy4F6VQ4CMMQ/i435n7wrMpWC/MGlWKtMtLGmCxzZlEOTuTEK6gV6xlK62h
         LWCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235939; x=1796840739;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HCZ1qLBd1pzfcq5TNY7FTg1+gEG9/3B3iNlSE6PVi5g=;
        b=KXZ3/NXySiaywSNvEFpzKQ8IdG3OVy++h41YvYZSkJvJp06eXvf0cGa9GWOGzm6/AL
         cvg3KiBqOYcpmgmqJ3z2QqopyexZXVyflZIdQ3tJ+6cem/DdxGr3QUjKQE3BRT3d38RC
         99Ok/3oso3gY4rkgfPSJa9npWOWFt0kROmUqzwZjUvCF0ZiMebwV34tsyhH4FDT+ItVb
         rg9f/K9QVNek/TazV6whtuJd8+7sSRah71sYm0mVq6Gw3HGu0zYs6nR0mb9nmJvmSdTS
         nlq2zYIgyZcujDo+1JBTyV20qxOkrYIYtvolpI0YfF5E87ZA+Bazjwb8Kj2spuJfOOCT
         CdcA==
X-Forwarded-Encrypted: i=1; AL+hErEo7SibnW5ftSJnuf1f5fxjt6Ofkmc6PTgbj9g9GzNJFl4TM+3FABKxyMV2Tli5nxMajb8zFw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9AuTt9CbdYfyylCjvRihnwRiEhR+13BpJuMXyZ0ZMb6MG0tVnb
	OXwV59lJBmq72HPU41OHGsZRevwVX6jQFUSohNK38T8xBGIsOgamfi0rfxXh9IrDkw==
X-Gm-Gg: AZFdTZfWYnvjaORRHJkQj8c8R1eOliiRXPPYqIb2z6lcxNqTWrmIWI2qAOKpFTNkHTZ
	F3NqT23mTtQd4ZNlMV1xsXbse16wHtRs6h/QGhHepca2uqxAbfZljt4OQ1KpaadBHM2DbFKzWRU
	FEBJweTW7l3KqJ60QZSDr3eiCThEflviXiilApqykX3Qx92Q6N4rKBKZqPQ9+BVIa6I3Z2PG2F4
	zX/5TgZhHecML2qJEyhmx83HocAIr06/hxlx0tnW0nx6yGn8TukvEg/ukDok1gs63w63niImTBy
	7HHBrDnlNpBYWvwqHbmlu5unAy8FESXU3V+NgXT2LZMwON2z9fvjWlqWPdHcntvAQNaf2yxPUXs
	KMB8H+hcnv7lEUsI/scfQQnOhZz++CP+Zl05zXqyZAVTRd5SANASc1jf5y3sg5UUYMDtPNkLHc+
	j5Yhucp/Ct3O3/Yg4wFMnkV51/b3LYkKhK8oFFwC9k6BEFJQdaqUtPgJywg/9B47mLp18SpaYdm
	7OiR8yx1O0x2dJkqpy6Mbpx+i3vmIAN3qEb8V2BoGkT78IAglnt+QpaWKoakvExnzDSf/7Gwin0
	Ko10wQgTxlCdOSuLTPAH7kaMB4KlxM21+3y0OMV758S+5LoQ78ZpinfWtaBV6JMqZjofXqmd0Zt
	zyNta973ewsMtwT5rvK0k
X-Received: by 2002:a17:902:ef06:b0:2f0:94a7:7538 with SMTP id d9443c01a7336-2f192c029bcmr304555ad.2.1796235938531;
        Wed, 02 Dec 2026 10:25:38 -0800 (PST)
Received: from google.com (25.75.145.34.bc.googleusercontent.com. [34.145.75.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0d537a522sm135519185ad.47.2026.12.02.10.25.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:25:37 -0800 (PST)
Date: Wed, 2 Dec 2026 18:25:34 +0000
From: Samiullah Khawaja <skhawaja@google.com>
To: James Widner <jameswidner2@gmail.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Kevin Tian <kevin.tian@intel.com>, 
	Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, iommu@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH] iommufd: avoid unsigned wrap at the top of the address
 space
Message-ID: <axBcRoKGAAGt0HVl@google.com>
References: <aw-G094ik8fz3XSO@google.com>
 <20261202131400.2295591-1-jameswidner2@gmail.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261202131400.2295591-1-jameswidner2@gmail.com>

On Wed, Dec 02, 2026 at 01:14:00PM +0000, James Widner wrote:
>batch_to_domain() computes a PFN run's exclusive IOVA end using
>last_iova + 1 even though last_iova is the inclusive area end. When an
>area ends at ULONG_MAX this wraps to zero. The first PFN run can then be
>extended over the remaining area while later runs are submitted with a
>zero length. On paths that accept the zero-length continuation, the map
>succeeds with translations that do not match the pinned PFN runs.
>
>Teardown reads PFNs back from the domain. It may consequently put the
>unintended page installed by the extended first run while retaining the
>pin on the intended later page.
>
>Compute each run size from the remaining inclusive distance instead. Stop
>after mapping the terminal byte so the IOVA cursor is never advanced past
>ULONG_MAX.
>
>The final change passed an instrumented current-source mock-domain A/B. A
>semantically equivalent Linux 6.12 backport passed a separate emulated
>device-DMA A/B. One million randomized arithmetic-model cases also passed.
>
>This finding, its tests, this fix, and this changelog were prepared with
>substantial assistance from language-model-based coding tools.
>
>Fixes: f394576eb11d ("iommufd: PFN handling for iopt_pages")
>Cc: stable@vger.kernel.org
>Signed-off-by: James Widner <jameswidner2@gmail.com>
>---
> drivers/iommu/iommufd/pages.c | 20 +++++++++++---------
> 1 file changed, 11 insertions(+), 9 deletions(-)
>

Reviewed-by: Samiullah Khawaja <skhawaja@google.com>
Tested-by: Samiullah Khawaja <skhawaja@google.com>

Thanks,
Sami
