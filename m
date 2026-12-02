Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796175721;
	b=j7fCUcHDZrTSG7hfiKlCURLbPq8+G68EyuSRIaaf+hil+u0MFQSgppNGEq/qXDb84ov1
	 Q49/Bzlc5CcNwCab21tM9hNAHWRN7dJybx9c88/ycmaDVobxNoAOT/tcV7zYRBiZ5cete
	 bqd0pyisniH0/iOjJlK48oUnKAGmObdN1R/RCOxOJjEpUwWDyzNbHvVKqHHzn04Ismnp4
	 caeBBkF2styrS8/woiip2CaowmHKO6Y1NSSAx3Du7x6piMx952Aq3LjVDQ5SSzxbk+WuZ
	 5jzdIQWtxvdyGxvcQepNDMPsS20S7RjkW3Kf9MhCP3Sfk70FLF3Ong+eJR9EQ+H1bAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
	b=UQkRXsO/pHz9O4W0pE6vW4syTeGBVyC/W4XeCdInwXPGkT4tg76frR81CkC/0ULHW3sE
	 iyp+ub4pqRJgSZWFOhjKwr0G9RAFojNsZgb8n+csf62ZYKmtYorVYIVgEk9ySKk7w9YsX
	 yNXDB6aMi/RC1rHlHb9L4OsM3Pq/CTedbK8jHoMvaOYhlk081ndV93JjllFNENOhrXgI3
	 yrWjXu7U9bhgqtD9BkeNnsjdFi2egrSj3gUjUMy/bL8yo58tIF/xME6DbonNz8/oqIy2M
	 BA+NAT+yNAxYN7R5pP8qW9DU4f5Lpo0WUHYkAQkd+XTRrGW12P5sv4VUxZcUg+hnZKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xB3H+XtI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB48606A322
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 01:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCB48606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xB3H+XtI
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9213fddb596so95905416d6.2
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 17:42:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796175720; cv=none;
        d=google.com; s=arc-20260327;
        b=D/lGOgefGxON9jxlaTiZVlVfMZ8H3dCWG0T/+KwtLEDjuqfnd+DpsvTexLLu8+JDC3
         zn6Om2U3JoyfPQAbnAdtSuJ8NiRPi8gyA6/OmRT7HQhh+WMQHVDyYX0PqApo9khX5axc
         Mc3Z1H/g1p0tcpymDZ6D9SL4vq3kcuZghP3xpFXZC+G7HZZUeiIxAlUAEJi4slgJjg0z
         1dhUkkEh+K5kXX17HRq4uqvQWZrMIRIzs7ShWK2NKyTLKFy6AkTImXcWgYam22q5+6IC
         njYvVKk8OVa0KBSBfYBIiwHiA4U6smNg+4lqFEG/fa3U5FYbyAAb9MZKA/Ax1cq8aziD
         hOZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
        fh=yqJGmNXgNAr05gDomXqpQN0tUay0bT1JbFxGjfTVJEA=;
        b=FnleE7XcJcDYkSalWu81+vgRnEf4olwIF5KXuLAJOiRki8ehXRGjJzhP9d1tDMotg0
         TtOA3GAilNsrEu37vWObyP57FRB44d9f4/NktStCd4idrwl7ADXFEbh/uTqds+ckfJHr
         e8eZSXmgOKU7VHBQTPxGgID2bcz0CcjXPtBNlrfnXqCDvsnrQZGJy8CBhGe5l/jvTIxB
         smyOJQO+OjjlVkchPtc1wAzZyI8tKtulGY8eGWeyemrYeKqzNvGp55jGceaa/CFwUJds
         nnbDbifK6sDrnGcBE88GvoIituiMgcGi7iW4aZEc3RCVyvOWOhUPsZ1xLj69yJ2iC7EY
         K+vg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175720; x=1796780520; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
        b=xB3H+XtIvBMeYbOA2R3+7COIkxlFp2rwaeK2kD30H5S8Yt/HjsrIs1MPE768niHQFr
         7HxERSLbWOaHcBXcRvKWxLh2T/m8oZS+g1hxpPVnxUQOFLVnpEbFs+oHxTAjFrIMUekA
         xG4XaAlf2Pr5PlmZN2ZN8ZIEBQYSsj8MLBeXuwvVql3aJjTuha0YTyym7EznuKYP8FMj
         qjK2ARJG1YAtXqNqZBd8AtB+LPrj9+ZheD3qnXemF9aU4iu+wLzIVzEsc2l8rcZsldon
         23iqh2f/WWl/G93784AVHi3gkcErvSq2q0kR+k4z3lAmHuw0n3eh6Y5RYQ1WnB0DGlL7
         LBCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175720; x=1796780520;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
        b=bCtEcFg96gLXyJpxqRfzvWfosq0QOkOpelw66WmS1SSZjqMzaFMaBiTI1/O8RQDnqe
         Z63F9Yn1IIGteyC+v9AtPAtCCjqj1+k8bDynmFwFvutOgP0G60rlwqskSIwKJHRmaIuP
         vMOwakVTionZTvv5ifTQw/ecsLMkzN5VXM7I02hQKvbGcJ/5EiWLeneSRVT8eSDRxzac
         aTwo+w+9/J2ktJXoUQG8v7HviuwM2XlPBRHxVv2+1bvedPGWscPDyLU6TLRRt3LMdz7g
         dpUvXUZVZM+8pd/dGYeg4JWx7mh9PLWzaOsR1bhGi22YsOITUwf70OQSF98/7RMn2MxD
         I99g==
X-Forwarded-Encrypted: i=1; AL+hErHXrc04c11mC77mIt1aH9EATtoDConpbK+v1Dzl6ZEEIYmaS4KW5IiL6fJnoRqrfhIct8T9yg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9uJ+QTNh8CGili4oydxcdWEwaq8kOQmnUgmmhQfTT7n4IUyXDt
	W2+gi1PoKng5j57aa/G1t2a5jSHpW9vuUCaubD12u3a5eXk4xq1++4/aahKdZReKnim3o+OOUL/
	1QdBbgfuQHMm7XgO0xrHwbyvZUjjmc+M=
X-Gm-Gg: AZFdTZcY0kcz+ybsOYmdmr6/iq7zTkg37HPNV5VAl3FFFo0KIDSO6j7Ec7mr2oS1lsL
	Hk6hsSfvEdqZQ5ChAgj3aqmIkOVHYoFI4zGqb1P445D5Ao0xBKKaZ9WxWNlravGS4PtsaYEf6fS
	v/JSfbF9N44z+f0q7w8H4PSm4bSeUOUc94rwAQttxIvOWTEkb3QMVo8E0hqmEIO8VwTQEoynudd
	kno+16Zxo9pmypUzKeVCMX//iRKEKT18D5Yb4Cj2aG4eHangmCblnpPIQq6aBzFPVVJVJTkOzdR
	f+ByXPr1Zby0ZtVjc+hgVWXuFzE/wZFzhNaH8zqfWq/cAOUE6ybmOeufF8KKAGUOjMfuLzLqZb6
	WvqhkM3AYnxpDXDOwWiMDQepN10iHywXhjb1z1hgc/Ur/7aZCJPae9PDn9SE5ae/tJJjDVveW6A
	HUEXElapaMDp9TFJ613wEjLA==
X-Received: by 2002:ad4:5949:0:b0:920:a7c3:669e with SMTP id
 6a1803df08f44-92134af7bdemr721104176d6.37.1796175719727; Tue, 01 Dec 2026
 17:41:59 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com> <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com> <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal> <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal> <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com> <20261202013043.GC351887@ziepe.ca>
In-Reply-To: <20261202013043.GC351887@ziepe.ca>
From: Dave Airlie <airlied@gmail.com>
Date: Wed, 2 Dec 2026 11:41:46 +1000
X-Gm-Features: Aa3M54odhkQNsBt0EDBRQFJ7hlBehml-tWvzhsMJ1epnsVBq1GlpzSa54ARCfe8
Message-ID: <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Alistair Popple <apopple@nvidia.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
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

On Wed, 2 Dec 2026 at 11:30, Jason Gunthorpe <jgg@ziepe.ca> wrote:
>
> On Wed, Dec 02, 2026 at 10:47:28AM +1000, Dave Airlie wrote:
>
> > I think this is clearly where the divide is. I'm with Christian here,
> > the exporter allocate the resource, then it owns the lifetime of the
> > resource. In order for it to have complete ownership of the lifetime
> > of the resource it needs the ability to remove the resource from other
> > users (i.e. importers). If the exporter wasn't to free some pages, it
> > should have all the information necessary to do so but traversing a
> > list of places the object has been imported and a method to forcible
> > unlink it from that side.
>
> If you change iommu mappings without telling the driver you will
> create data corruption as new mappings can fall to places the device
> is still doing DMA.
>
> The driver MUST be involved in any reclaim/move/revoke process and
> DMABUF already has APIs for that. Managing this lifetime is one of the
> main things it does.
>
> I don't like this notion we can trust one side more than the other, it
> isn't like the exporter drivers are amazing clean things either. There
> is a reasonable level of nannying..

This isn't just about trust, it's about lifetime and ownership. If the
exporter owns the resource, the exporter should have all necessary
information to invalidate the resource and give it back to the system.

> Importers are expected to unmap. I think we have to consider any one
> that doesn't to be broken. You can't fix broken with more broken
> things like force DMA unmapping and hoping that there is an iommu,
> then hoping no corruption happens to crash the system.

But we should allow the exporter to tell the imported to invalidate,
wait for a response and then have the exporter free it. What the
importer does in the invalidate is up to it, but the exporter controls
the resource lifetime and any things bound to it. If the importer
fails to invalidate the resource then that is a clear problem. But an
exporter can at least control all the mappings for the resource and
tear them down without leaking things.

>
> I just saw someone in drivers/media do the most insane thing with the
> new DMA API, unbelievable. No matter what we build someone will find a
> creative way to abuse it.
>
> We need to have a 3rd party "Switzerland" if you want to keep this
> direction that limits the exposure of either side to the details.

If I had rust for this I'd be happier, but we don't get a switzerland,
but we should at least be speaking in terms of ownership and lifetime
of resources and what can reasonable be defended against.

>
> > I think I'm still with Christian though. I think you need to export a
> > "dma-buf" with a list of supported both platform and device specific
> > types that it can be imported into.
>
> This was the entire idea behind the mapping type series, it came out
> of Intel asking for support for ualink.
>
> > for dma-buf the import meta-data is the struct device, the output
> > meta-data is a mapped sg for  that device.
> > for PCI P2P, import meta-data might be just the PCI address of the
> > importer, snooping, atomic access?, maybe we validate it can be
> > reached, but then we return PCI BAR + offset/length lists.
>
> No, the output is always a dma_addr_t, the dma api natively supports
> P2P. You have to decorate it in a special flow to make it work.
>
> Also nothing uses PCI BAR + offset/length. If you want to make that
> you can in your own "Switzerland" <shrug> but it is an unnatural
> interface in practice.

Okay maybe on that one we can give in, I do think path + offset/length
lists might make sense for things like NVLINK/UALINK though were there
is more arbitrary path to the resource than just what is CPU visible,
but maybe dma_addr_t can encapsulate that, but for some things it
might still make sense. A lot of this ends up being just "path cookie"
+ offset/length pairs of arbitary address that make sense for that
path.

> Even the P2P permitted placement selection shouldn't be open coded in
> drivers, this is a bit tricky to do well and none of the DRM drivers
> get there.

Because nobody has written the code to do it?

>
> > for iommufd, import meta-data is the iommu_domain, the exporter maps,
> > and hands back the correct table of addresses
>
> FWIW it is a huge pita to make things work like this inside iommufd
> and if it gets messed up then iommufd will explode in a bad way.
> It is so much easier to feed through phys_addr_t since we already have
> this infrastructure.

It's easier, but you don't respect lifetimes then.

> But if that end up being the only thing that we disagree on then fine,
> but no giving it directly to any DRM drivers.

Most likely DRM drivers or any exporter will just want to add it to
the mapping list and call a generic iommu interface to do the work.
The big thing being they can control undoing it later.

Dave.
