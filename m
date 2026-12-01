Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796097955;
	b=BR76xozLo3YjBhda2KLoJMCoOAS5XXo30ye8oDUMDDw+o1gKK5eay7a7JLHIGjDV0yXT
	 jecxocuKp9rdzIyrzLFTSnQipsY8p9YHjKqgRE1Cj2pSAhUMpuUe2faZjbyAgmKm/RG6D
	 l3ku1l4Vi5Z4lgJqcVlF5qjQnFThi1Viv0Ik4qWs1Z6caVqotK5hLGfRqT14uvHzkD9xM
	 mfTQVHsqrQ8fzYT4tMqY/SgNSLlNy9VShVYa7tFxkQ9lXN9380YR80UwsOBcDopDSK7Uz
	 Mk3P7DxWmZ917F/5F+/snSIHicdlTFqeckNU93TugCGeREOb1s4ulWgL9YmAMK0Jvqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796097955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
	b=YqxiQ74RPvLIEwmOnK6dmzq6SHxuvvOO7TTozR6A68ACWjPKLlFwzqC9kPU2AJZmkw9R
	 9FIXlS0f0oZvhagamUNmh3uZzWlP4dEnRxABi0LFu9B7fN5d1TXmjCF/rwyQ1waYdvmC9
	 4Mf3fY7fdceq63MRPGeiiG2lzlzgi8N/eRjimAKkLPSifOcNtesJMcfaK8JCDwBHt0orU
	 OJsIPqDGVnieem9sLZ065YCGRz0R6cjznfnwWWOEiYKasdKovzZtA4q2KboJTnHyyp1Ke
	 fGCu7mH3yDTT3iwumirNZLOYNqBdg7XBhcrk0p7iZ6oiXBQEffufqrisv9t8gaJy6rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7W8+fk3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95A8606A31A
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 04:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B95A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7W8+fk3
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5361e313e63so157554171cf.3
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 20:05:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796097954; cv=none;
        d=google.com; s=arc-20260327;
        b=V07TVir4msH0r0pqzZ1bxd4TOZiJLm21+KS6fj5NAoceBUTmjcEgxEebECm4TKTsa/
         euQeRF6laPPvbJihn/PpXv1/K7K+0zEEUQ/sUcd9NbKAQK66nQ95hX2zS2KsqKsYhZO5
         UznK9Q+Xv/beIVjwZznBK2MwNVEj3HwTlFAQp0/iNfjtS9QC6tnj+Yf9jxdk3dWE8Bnu
         /jLQG/Gh7whkmDeRZVo39veaPggEE70K1yYYOs6JPwhC15XISyynPADbarAgWkyuQ/SZ
         sEtIC7g6/8xTf2R+NvJm08gOyVksx7yVXGS1BNoz5Hd2o99zwC/nsLsMea2egP/XZMzO
         UKrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
        fh=IqeMTBm7mSf7YEmVImlWKL/6L+5GNzuMtbaPU+iVCh0=;
        b=XrI3EPE9QMgRdglaKSggVOMKw2d/idkrt2vBbp+2tN/8GPxycV3jBMw88xSLv8qMaB
         v3pGtrJ9yR/iECHaAYVobYx5Q3pulU7VSvM8BkVyWbgbMtIcprTZSjdi7EYcwNah7WAU
         cCLu0y3NmtohUr4wPcEPOf+8rTj+hUsASBIaXQ1i8nW/SOzuMP3hMQ6ftvMNltRnVRyK
         RgGMqP1COb2gWtCFSU+pKz9O2xW/jzKzx42ehULVV2HYdZ6PmBAgKm6EH57hnJjX40OJ
         MDVzBuLpeJNzsEmcobEmspDh6hWOCGmMWGYkb1dMJwyHNhHA6bCXmfALkwL4cuwzUzuf
         Hq6Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097954; x=1796702754; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
        b=x7W8+fk3ReXVamxQF03jPdgLzOd+AY0iqe1YIcKxb5Cb5LLe7RQHRBA35yOE5LYipC
         PN3ImD2Bw4hipFZz1C1v5YUD5NaNTusTdoHPabG0CLxGPoh03vi2XMBJQUYxKbDvqZuP
         T2JvUvEIlVZt/2jFUYVLX6WQT6GzY63AwFhWg3JCxHvlHVaieuOronlJmb3HMU2iK2BQ
         Kfs6CbHIo2ihTOklYj50KUAI4Vunkuucw8GFFSc7/AaXQM+wGW9up/wk62qRZniMTf2A
         DaQFMHsksmIxRpeZiiIFyR2Hr5nETXmsektiLMy2aTtsYECSwXbKNYV98tZJl85izJCV
         yO4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097954; x=1796702754;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
        b=fX/aCY1x2iii6j5/oAJobfElxDaccci6Bdl+f3ZcrOBLSJ0M4kIDFhgxdj1SoaPTNB
         zNJIHx7tgK0sgAtGp+pwwmA+67aC1LyYgXKsSUj/lShNcZUCMlhNbwRGl+g/Nb/lCJcN
         5qiLegdghHDrYT2qBK7VPzbfIDa0lQdkfgGLLuLb6M/ZTvLIwTXzR9cRQaA3F/B43/qF
         AiHWjMrGQwIkFS0xS9ng9T3Y7yQbEw5yUW0kOL67tZD74uebDuE9vXT3dtEHL5SIUD4e
         z6pGdI9tr+9xhHs4qkLBgG0TbK7q0WoHBeg3yNoqeZlg7tJjj4lAdCTSNpeCvUidR2T7
         tmZQ==
X-Forwarded-Encrypted: i=1; AL+hErFonH0frLbORbWsCi3bbx3KtXxFDx0JsvbWX1PihsqMS3YgVSnnBCvi8D1mZttlYidpWtqkYA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9qH23vVvckXQVuJSNLGlePm7552LTrwgd0SprYqsxud1Mhynz9
	KyHYXcm5P5X1vFkhUpE7yVMyTKIfVyQhPj0tORA4MRSw4T1Dib4cxXq/qhOueUnqEti9Xu/XpgC
	pdDdu8AA122nkrN/FzKsIe209euisysc=
X-Gm-Gg: AZFdTZeuwcEE6MAMJKhwHVoETn5jDpWiFCPpGBGgZzbUkuoJ8v3VfV/XAOdzxEwllSM
	Pn0AM7FaiPnmttmDwPVqUz8ihFU5nAgEVfh0mceG1edzxF09GjgGFrcPsdWxs7fH+tEJa7e6rEL
	PF2DSXXh1d/gZcysVoCqU36ni7HqOfebAlwy4L7Wx5vTDohL2vxpU64QJzhGH5AsUFDK4xdJk6W
	9M34es9mmtatmkpavVpOh+c9jr2ZwwFecsv66Ks1cPE9JdhKOATMXZvp1U4vnC6x7bO4T9MkZHR
	z9iUQk3Dm2uObNmZbgOm+RQAVZnMKXVWwHIrG7XuVnq4ggjIBi4stZ0gV6Qsh8xbTyLXoWgig5G
	xKjKaP0wHBgae2HRzxrb6J3W+18GYpixSatSiumxtDsFpRd5gm8sykIiHze1ffVucApsuP13x7n
	x8UZ3HERIfLGQ64UtD5EaBNMOioeYN78ifoW+DuGI7WJk=
X-Received: by 2002:ac8:5d09:0:b0:536:8f5a:64a with SMTP id
 d75a77b69052e-55d76a75b90mr682137301cf.63.1796097953659; Mon, 30 Nov 2026
 20:05:53 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261120-dma_mapping_type_v4-v3-3-c0183a409bdf@nvidia.com>
 <ad46d60a-189d-4dd5-9ad8-ecfd3c90f9d9@amd.com> <20261123165716.GM179082@ziepe.ca>
 <7ac7edd0-5c38-440a-b26a-21bcbb6f4702@amd.com> <awT8prWsj11TBdmP@nvdebian.thelocal>
 <63eb7b6e-e0a8-4443-a434-0301ed59beae@amd.com> <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com> <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com> <aw1S9_aGYflXPzjU@nvdebian.thelocal>
In-Reply-To: <aw1S9_aGYflXPzjU@nvdebian.thelocal>
From: Dave Airlie <airlied@gmail.com>
Date: Tue, 1 Dec 2026 14:05:40 +1000
X-Gm-Features: Aa3M54o-bpGWoABen3axD2pNW-sj4XReU30jcIVFfDxKi4ZFUmwsn4f55BVrQiM
Message-ID: <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Alistair Popple <apopple@nvidia.com>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Simona Vetter <simona.vetter@ffwll.ch>, Matthew Brost <matthew.brost@intel.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Dongwon Kim <dongwon.kim@intel.com>, 
	Kevin Tian <kevin.tian@intel.com>, Xu Yilun <yilun.xu@linux.intel.com>, 
	Karl Mehltretter <kmehltretter@gmail.com>, Baolu Lu <baolu.lu@linux.intel.com>, 
	Felix Kuehling <felix.kuehling@amd.com>, Alex Deucher <alexander.deucher@amd.com>, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-rdma@vger.kernel.org, iommu@lists.linux.dev, 
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, 
	Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org, 
	Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com, treding@nvidia.com, jhubbard@nvidia.com, 
	chaitanyak@nvidia.com, Leon Romanovsky <leon@kernel.org>
Content-Type: text/plain; charset="UTF-8"

> The problem is I can't figure out how to build that low level API.
>
> The current low level DMA API can't correctly handle PCIe P2P, or IOMMUFD, or
> the KVM/confidential compute use-cases (I'm less familiar with those). It can
> only handle creating a DMA mapping for system memory for a specific importing
> device.
>
> So I assume you are talking about some new API. Following Dave's lead lets call
> that shared_buf_map(). That would need to take some importing device context
> so that it could dispatch to the correct mapping code and a list of physical
> locations the exporter needs mapped.
>
> At a high level something like:
>
> struct dma_addr_list *shared_buf_map(import_context, location_list);
>
> Where the import_context is some importer specific struct opaque to the exporter
> and the location list is a list of either PCIe MMIO or system RAM physical
> addresses.
>
> Every exporter ->map_dma_buf() should call shared_buf_map() instead of
> open-coding their own mapping code, as I think we all agree we don't want that
> open-coded.
>
> Placement selection can be dealt with as a separate topic, so setting that
> aside means passing in the same location list regardless of importing device.
> shared_buf_map() then has to dispatch to the correct mapping generation code -
> either DMA API, PCIe peer-to-peer API, IOMMUFD API, KVM API or maybe some other
> importing device/driver specific API.
>
> I could see how that could be made to work, but it seems more complex than
> a dma_buf exporter op that returns a list of physical locations and a helper
> library that importers call to do the mapping into whatever importer specific
> context is needed. Instead you would have to add importer specific callbacks
> that the shared_buf_map code could call along with plumbing the importer context
> through.

This is where I got to thinking it might end up, not that we have an
export function that actually exports anything, but merely advertises
this provider has an object with this fd and it can export it in these
ways.

Then on import we'd have to go into the exporter and setup the object
that gets shared between that specific importer/exporter combination
and not always have a singular export, but one per import, that I
suppose could be refcounted per export if lots of importers wanted the
same thing.

Now maybe we can't call this dma-buf, but I think dma-buf is a subset of this.

Dave.
