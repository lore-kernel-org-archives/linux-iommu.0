Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688091;
	b=Pz1wUY3akvj+TdZwnvFVTWX3igdwm7OL/dEzZ2FCxG0CzNnex6C8DERwaXZlH3awid5B
	 tZuHvCBUz9wazHQWieNBzrFTX9NB3LKW9IpZpdvQD68iOlBiT6cH2MRUU7eR9JdwxT5Eo
	 5s0GRYEqRsGzqUd239ydSzMy8OZQf+yCacE+S+w4RJKX9RKvTo09MYXqYI19mz8TEPRvF
	 PIlbTIOLE5cAicRi3MxC7ztgGWq5f1LOZobrXavrfWgLwSnkssbeXGAgN8ZNz/BLvFM2w
	 L/3s264VGOnBrfsa4ouifIgnvq9uB1Ixe7hqAj4ZJU97sadn8JHaA3xv3vuNNYKTv8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=q5yfUPJji28KQEGe+0d6yjRRMXNCsBw9zBxGKOqr3YU=;
	b=0iVezgy+hkZKP60M24/qLxNXTaizvAyekbQUeKMZaZak2D4t140UJ2yf0TtFhNfjigLP
	 XiBtWNpt4jq/8lwSS3gtYV4sbCSpRcMDiM8gif1HxNjuKtWErVoqUNqZtKsXlJRgO9sqh
	 71JIC+lKM3zeEe1cyq/DRgyY3J28i9M8nAWBXca04LanA8MQSwniUhLJhvKnXuSxaGOGW
	 FPBBc4+3ikJHgLpxmZjQqGkSDqV28p9eASMW79KRQMODgButA4iBrNZXSRBw3RDcAARjd
	 oblWuSsoFmwu4/RcG68uCGuiEn98aj6Vgg6prJcpsOpHnCSYbzflQwWNvE8t6yheGFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=O2HBINNt;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B66606A32F
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 00:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48B66606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=O2HBINNt
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-53664b4860bso42257641cf.1
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 16:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796688090; x=1797292890; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q5yfUPJji28KQEGe+0d6yjRRMXNCsBw9zBxGKOqr3YU=;
        b=O2HBINNtmEaYC5qKWvW01kEK5uZMwCHLR12TscqHwNbLz6ohpsUjIS62c8uwt5xJkV
         72+4u4MBdbKi5STygWaeZutdMRxbRFKbeqYruZkUt+6sux1Cbvr1iTsvRprD0i8TL2jt
         k9XJj/01Lz4wRpvEGP1FWAm9XixUddP3vGfkeg3hVoyYlhG+MtowNQIJbZpxcUV3kJEr
         hIHq+7mhwbLMTHcKurdtuA6loubSwbARFEntOcFz0OPe438ANQHSZtyu7ELVemRS2i4F
         G2QXPw4NJ9rG8u0ChBy8XQRjGwtnGjcsBXIpMoLzONa9/UCSB6oVsMuny/tZVDejx1h3
         VTjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688090; x=1797292890;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q5yfUPJji28KQEGe+0d6yjRRMXNCsBw9zBxGKOqr3YU=;
        b=Q133+I7iR0ym7D17xQ6wQyfh2Y8sKmmnx2hRXBRGAKM6Vnc1oMnWgtXaBs21tSSP38
         RRRQ6GCaW0v7iPFMtz2sLKBPSv6vdAaMk7+2UQRk6qHlQTCCGZhF9KCiR5qtI8jSKjCn
         6mcCKdi/ZaSfdC/ao06BcLrntVllG2wvLsovLCrQhyhMMi/Ml+5EveVfKL743L//Xsrn
         5e/MiBIKAc+vhuRCCpOJsN0mmzsn6C/GEkmUZcPb68p/eXk/G2KPrkbFaHddcoGgM94A
         YYtoX/ttwq1XAtx9FesK4QRwagy8vE17+ojInGipNBntjAQiTYTjLHC5PhVakAkIbu69
         TYew==
X-Forwarded-Encrypted: i=1; AL+hErFK+vv13ppR5fzammAxbWaO8Bt4y6j30BgbIHMl5ejZZKJf5aXeb4AmKbNC5MmbDxU8UQSaUg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+XJEytMLyWN5dy4GeKPUcXF5fqmJUuNtAFJxU1g2hzCDq7gRmT
	SWM/dfMIbVXzfGqYZ2kpnk57JyCUVJanFwS6jNp97ca8zKhatGkqIpo0sJTFeKgaC/w=
X-Gm-Gg: AZFdTZfyPyg10ESlStc4ZG+EyE0/xrUR/c5OzE7rC7Bj2/bVDFSrgrxVV8FtQDG+bvT
	FjoKMdWVu5inrHvjKzuB6AD8MzjizKyzXg0Y0ELvn7SYWgJkyBSwRQMhvPHZfL4e+1RqQ5PEyFc
	JjhUtU5gYvV7vhZ+mvfgYHD/13MAOJCjM/wpRJhm9AP4BDcVCA1im7c7SIa3SKfJ3BM+pq2d1qK
	0hRlENtvjOyJ/rNlC0+x6lpKbpVb2pqvEuoJs0utJXwISYKs5bZY8bgLLnidEVi1psMo8xiGWCJ
	oFMV1U/3BGiCFsntSu8zLv5SuUXB22XW53w7pTAE6vBJB3NSUAgaOQ2gWK2BOd7Lbjs2ffkuJpk
	6C7V7PRhV4iyJxLzUl/UxV0J9rVCj4uOI76tDlRR7llujgSruOU3nGCGhvht/+Q8vZ4GDVO8V2n
	TxyTq0v4fJfD3g6naMKjdYj/qODEJsWdaEo38m2j5qwkn1qNNiTBVhfhSTXCwedEA2gdQnB7fE3
	i2dYASMhUOhFWqSTCFsFHA7sR3EnEqEM12zF8XOeSJVUuSdee7IENMe35LVzvGz/gZ2oN0CxNMt
	VpEh8tw/hjr5hLXbZXxy5XMPALlT7vpcHfGl9+Au7gLTcuzEd7aHzf04jlvKJv14boDCm6+56oG
	XU/8lPcXE
X-Received: by 2002:a05:622a:a19:b0:55d:846f:ca79 with SMTP id d75a77b69052e-55e38d73324mr190205291cf.55.1796688089859;
        Mon, 07 Dec 2026 16:01:29 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b6264sm101372636d6.43.2026.12.07.16.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:01:28 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaie7-00000001Zcv-3Q8H;
	Mon, 07 Dec 2026 20:01:27 -0400
Date: Mon, 7 Dec 2026 20:01:27 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Guanghui Feng <guanghuifeng@linux.alibaba.com>,
	adrian.larumbe@collabora.com, airlied@gmail.com, alex@shazbot.org,
	alikernel-developer@linux.alibaba.com, baolu.lu@linux.intel.com,
	boris.brezillon@collabora.com, dri-devel@lists.freedesktop.org,
	dwmw2@infradead.org, iommu@lists.linux.dev, joro@8bytes.org,
	kevin.tian@intel.com, kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	liviu.dudau@arm.com, maarten.lankhorst@linux.intel.com,
	mripard@kernel.org, oliver.yang@linux.alibaba.com, robh@kernel.org,
	shiyu.zsq@linux.alibaba.com, steven.price@arm.com,
	suravee.suthikulpanit@amd.com, tzimmermann@suse.de,
	wei.guo.simon@linux.alibaba.com, will@kernel.org,
	xlpang@linux.alibaba.com
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient
 contiguous range queries
Message-ID: <20261208000127.GQ1074888@ziepe.ca>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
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
In-Reply-To: <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>

On Mon, Dec 07, 2026 at 06:27:52PM +0000, Robin Murphy wrote:
> On 07/12/2026 11:56 am, Guanghui Feng wrote:
> > This series adds a new iommu_domain_ops callback, iova_to_phys_length(),
> > that returns both the physical address and the length of the maximal
> > physically contiguous mapping starting at a given IOVA, bounded by a
> > caller-supplied endpoint. This allows VFIO and iommufd to efficiently
> > traverse large IOVA ranges by actual mapping granularity instead of
> > fixed PAGE_SIZE steps.
> > 
> > The core IOMMU layer accumulates across entries for drivers that only
> > report single-entry lengths, so callers always get the maximal
> > contiguous range from a single call.
> 
> I can't say I'm much of a fan of churning all the drivers with a fiddly
> interface which only helps one very specific usage, which most of those
> drivers will never do anyway...

IIRC the DMA API had one of these loops too, so I think is it more
broad that just vfio.

> We already have the pgtable_walk interface in io-pgtable, so why not just
> generalise that up to the IOMMU API level, and have VFIO accumulate physical
> ranges with its own callback?

I wanted to do this additionally.

> reducing the number of IOMMU API calls, then surely having the ability to
> accumulate multiple physical ranges within a single walk call, without
> having to restart walking each time, and then make just one combined unmap
> at the end, is the ultimate?

It is, but it is more tricky since you have to journal the ranges and
then be able to restart your walk. Or maybe unmap can be done inside
the walk without disturbing it, or something.

Not sure how much benefit it brings, many vfio cases are large page
and just being able to read the large page alone is already a huge
optimization.

Even if we had a walker I'd still want to offer a better interface for
getting back the iova with a size since that seems to be a common ask
and is easy to use.

> obviously be trivial), so initially you'd only need to bother with the
> VFIO-relevant drivers, but I could see a complete conversion of all the
> other "embedded" drivers being of some potential benefit to iommu-dma too.

You see a use case there for walking?

That said, I'm also not keen on seeing all the drivers converted like
this. It is interesting to look at, and maybe fine, but we should
start out smaller by adding the new API and then implementing in on
top of the existing ops, and then optimizing it, possibly only in
iommupt..

Then if we add the walk op the call just becomes implemented that way.

Jason
