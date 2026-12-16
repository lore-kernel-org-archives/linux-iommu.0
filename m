Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450504;
	b=NP7yPtrFwLhZFAh/Rg/F5P1j6S/MNQwzB0v21G2CgJ6bs5KbMKKRLXUHg3I/pWIVPxDF
	 ZRifB/ostO3Gmwd8dMdavICQZHRaFPh3gVJ8ZI4LQailVFMr9+aiEosHyhHvo/upC8eR6
	 kfG8QPQdPdbgB9jrM06wi0qxc9t8FUREi5Xho9CIhcJ2Ed+Pxibxj9Y7qX+EjF+XDJd+A
	 r3cMuCOri6ShQi+tBisMCZvLX43eBRTIsH9FASKITr2YYM5NV7qx/HsSgLgL/eF1S+DRW
	 UFqP9vVWGof9UhIyOr9EmcDhMR42C9r1j3KJ8dgkCiHVc4B8XoKYnr7o1EzHBEYXgQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ErKe0OLMt2vbyr1lqqa9myZQp+bUyVHIyT8R2iIldtk=;
	b=wBUXYLPBg0AZE9CGJ/YPx5qbhAzzhuxXkc8B60mvdXvlnkn35kGN41DOYiifbgbBWhgK
	 D+JD6TTRfOY97PPX93Snw/xJnz6Ni//8dcFemK7NYr6JsTgPUMOpgL7t6WDMo7INa/pIw
	 qgvtryky2VA3MaS4vgadmOClXcSUheVreFSayr02RXSvzT3uJVkxziAEEU3M8eUztPuQV
	 59G/WRji0+ASW4WSUoLeWKQImksOME1cWZd5+zEUtd8LmiKsrwexZBVimw2BCmlrimb70
	 byFiLKFxKplgtuKSbjIjXKpeB2pr69HaFH+JQaCVRKXopkayEQfnGmx/qgyglPtePfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VuYwAmCo;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0723D606A31D
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 19:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0723D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VuYwAmCo
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd7ee932ffso14115e9.0
        for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 11:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797450502; x=1798055302; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ErKe0OLMt2vbyr1lqqa9myZQp+bUyVHIyT8R2iIldtk=;
        b=VuYwAmCoxUYPVnpxp4k97KVr8HaaCBYfWbsdFqbUgkLkCKHjJszV0wzdMZbLhBk2bU
         LCyUDjI56ZOkBM4Eo1IDoz5JR3BRU/0E3AiMn8zwMr6E564G6FvHggTq86Bc1WzrwFyB
         w6eoq7c2gpLPqrTEWUrMNddvOxEQZes6ORLvHOnAHZi2BYP3fldRaFkrofpcA9670naP
         lCURa7EcmV7g0D7KvsbU7QXNZrNH+f1MSNxtXfS5zcxCHuPTEcA5DNt7xJDzqTxV2PqW
         6oYD1Tv9SxbpLmHGv9lCPqKsvFFoPY2+wKM0b+xE5xk0kWNCav8uOCXm4K3j2Mzofv19
         ZJqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450502; x=1798055302;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ErKe0OLMt2vbyr1lqqa9myZQp+bUyVHIyT8R2iIldtk=;
        b=A/GtvKz9sUET3g8+y5B55kD3vV56j0ccOu/jOgk9SehM5NgyNKvmmhZnTS2mojdHkg
         c+PQyJWSltIl/UEX3vi0fVk5QYO0Lgny9g80d1QIphKzsLNzlCsYi51Ncp9osbYBJjRr
         VanlfBsqVc686mmYj9oAvhqejm6Thqv/P5r9dleHfLaff2qeGrLvpHvVLKgPEj8R5htl
         1v5QYdrrXgEu0nhRNKYNJpLH+Q4icEN98wvFMsjOSXZheDDHb7EAUXB6MUs6CW0hgt49
         XBACwJo5k9N/gAO7oyAEPpLD/RC3LoHgHU+HWBx8IhQFnJvoCKgbORTtHk1rWMHGlPTV
         yGZw==
X-Forwarded-Encrypted: i=1; AL+hErFeJ/J3g6uqhsI4OTUSHJXO6yThLwfW39NsTG7gxQAjDzZEQYoUe2WLOwGuU1poWNHCa8GDtA==@lists.linux.dev
X-Gm-Message-State: AB4q+uECPR6va14t7BixMA485h18st9378NE7po1HSrWJAXFV+mtCWyk
	ghwBixNWsI7XHMNm/IJGLk1e5HJ79kjBCB7Zb+FLZKTwrgoyvGAV3DzEwogIPyFKSQ==
X-Gm-Gg: AZFdTZen5pqyXSiqeplql2WjqwFi2uTV12dGuZAWwSFEpPjDeGcaBlB/nkxyDmoUofc
	8VwNgWwIcLZH6V+M+tb6GnfZTYwk+u/gcMwffXK04A3oz5+lce1ErfdAglfYVLRlh6p4k6QWCH1
	v2vJbUA+foSF8c/ih9HUVKVW3H9IERSV878aKi3VyA9gvC1rr+VArC4+UlSvh1K/Wrnpdu+z1hm
	TSpcHeXFqgJAIQ2UPkTp3cfZ1qTea/2pEWG1ndS0dn4NJRpwP8YTsejaiZ+hvsEBYHYp1bSG4C/
	lOb22XhahK4vaN4d/Cj0T7+4DYBaWwMTbvGqhj3LxHwATeavwPXaINvpbN0Qr6h1MVY5VFwroen
	qqyEOB/xdV5t9zBQ3m89nZqv9JRtnhDsrKyjza2Pz+HVtrYq53JIwvcVtNLXv2+cXS8GVCGHZB+
	yCw8BmnsscZ6rKQQ38xj/wLKAX6A/xAz1tIV1uo11XoNd3oQdiST2a9aL5hW82xCI5ZkXU+Umxl
	d6thW2fpfcZ48vJPr56AyPU4n22U8BRzgaIvccQkGBDQDuKv+VSnI8+kZE5rWajIFPH4PTw+7Sw
	3sAlgIdnDuijYN5zIbdJXeY/R08ghAkp+fzARhoGZy7e8gzkacABN4+UqndrFaYB2x3Mo8sM/34
	T//s3z84Ee17lB658
X-Received: by 2002:a05:600c:3e15:b0:4bd:7fd6:e242 with SMTP id 5b1f17b1804b1-4bd9a1ffa37mr39735e9.13.1797450501826;
        Wed, 16 Dec 2026 11:48:21 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd934852a2sm37222885e9.2.2026.12.16.11.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:48:21 -0800 (PST)
Date: Wed, 16 Dec 2026 19:48:16 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Pranjal Shrivastava <praan@google.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Daniel Mentz <danielmentz@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Logan Odell <loganodell@google.com>, iommu@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/5] iommupt: Introduce IO page table shrinker
Message-ID: <ayLrAJhj2ox9qvj3@google.com>
References: <20261001230219.818128-1-praan@google.com>
 <20261002150844.GC3481470@ziepe.ca>
 <asMuigioXmHZmjO2@google.com>
 <avG97sxE2NFZFtvE@google.com>
 <20261109145250.GO663069@ziepe.ca>
 <aw2Xw-YHULUaP3Iy@google.com>
 <20261209144939.GD1074888@ziepe.ca>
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
In-Reply-To: <20261209144939.GD1074888@ziepe.ca>

On Wed, Dec 09, 2026 at 10:49:39AM -0400, Jason Gunthorpe wrote:
> On Mon, Nov 30, 2026 at 03:35:31PM +0000, Pranjal Shrivastava wrote:
> > On Mon, Nov 09, 2026 at 10:52:50AM -0400, Jason Gunthorpe wrote:
> > > On Mon, Nov 09, 2026 at 12:34:54PM +0000, Mostafa Saleh wrote:
> > > 
> > > > I believe there is a value in supporting other users beyond IOMMUFD/VFIO
> > > > (eg. DMA domains) or even outside of iommupt, I haven't investigated this,
> > > > but it's worth looking into either integrating the "iommupt clean(gap)"
> > > > idea in the IOVA allocator or more generally rely on refcounting +
> > > > shrinker (or other method).
> > > 
> > > The main point is to avoid the refcounting because that is going to be a
> > > perf negative for everyone..
> > > 
> > 
> > IIUC, we are also wanting to avoid refcounting for observability, right?
> 
> Yes, I think we can lock and count just fine for that purpose. A new
> iommufd ioctl to query what is under an IOVA range would be
> appropriate.
> 
> We don't need to maintain live counters, IMHO.
> 

I have been thinking about the way forward for the reclaim part for the
DMA(or IOMMU) API case as it is important for mobile, and locking +
IOCTLs wouldn't be re-used easily in that case.

So the path forward can be either:
1) Add a generic iommu_clean() helper, that can be called from the
   IOVA allocator (while trying to avoid the fast path free_iova_fast()) or
   unmanaged domains can do it themselves handling the locking.

2) Look more into refcounting, that can be gated by config/cmdline
   and/or certain DOMAIN types?

Jason, does any of those approaches make sense to start digging into?

And do we want to tie those together in one series or split them to
not block the IOMMUFD work, (maybe we need to make one depend on the
other)?

And who would look into the initial design for the DMA part?

I believe Daniel (in CC) also is looking into this at the moment.

Thanks,
Mostafa

> Jason
