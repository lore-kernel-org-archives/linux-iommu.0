Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219719;
	b=oMmcX5UagisKL8PL5ff1kHfbrrCV351dcZEOQP4W3mHQuI7ZlgMeILUT7Rgpm+9GeNIb
	 vpvGEK+Pq1DTs06cwhcaUAHyePc2Sfbc7r797NDO4wB7evele8ZDkrhOssFbodhJExY7A
	 Ismx1W3l4AL3PzMaFXN0NVaZYxIBQsBGUu5AyQ6Pek2UvpQskZrfhBtrF1Zv3QQ2YEAXP
	 MBoohdTNgWw0+PfTjn/A7GZ8T7hjj2EiI5Kp8ev57ERtccOtXgUi0MNptmZhv5lsPbM18
	 CnUyecyZ18z0TSUrdwz0jT16QK251LxQt7RLXnXeaGL60P7nELaQ7MV2ZTetUaNtkzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=pJeAp1VPeFadO8P6pmmzoViAn+qqZmuD47U4FofTomE=;
	b=tgp371eaR5Ctx8pSixKwHKC+Qo8qfssTrHFWuTQgs6LD/vGypkDqrc7KvSjp+Om5BbjJ
	 LqsIA/e+WoceTlRtOf/Hw7xI0XBFfeBUC3niBQdclgdb3F1pKmh1RzlCE+BtLoP0g7QmA
	 PMIU+NurrPXCuRiB/C+xtZGuFlOkA0t1jB9agyD+UoeGT0ngzxbag/4CPwxH/zdA+eV7I
	 mWR7E++imvqdDdWwzQvT0KB88hQbKj+srHd5dMcIpblWRw51xbgQWctQ5rMdwpB78WQNu
	 6X4UWDYRXoa4ZxcwL26uSaQioQAzUaVIm6AAJ2otW45S4OQ6bV1RLUbjHU7U2G54Deg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=EVh8yOBY;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E5ED606A329
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 13:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E5ED606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=EVh8yOBY
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55d360ca878so110637941cf.2
        for <iommu@lists.linux.dev>; Wed, 02 Dec 2026 05:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796219718; x=1796824518; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pJeAp1VPeFadO8P6pmmzoViAn+qqZmuD47U4FofTomE=;
        b=EVh8yOBYtGHIZEar85ONU7cipfEPuzdBKRe/x4NDvpxIh708D0XPuQyNKvd1sC5LnA
         C7X8chUQGAcFsdeD9ox7eQi8tYbcJEh+RtTIE7PK7MPCSSuRSTHdd9i3Fq9olqnU43qx
         z9X/SHzV6eFGi+EaFDvbTC6SF9JV4nJbBsW7ZBcbk4t9FlulL5gX7288qeFGkbWfDyg2
         csHKAptpYd59DV4VriSXXlO0GZxRcEyp/Hv086YHnYOh8C1spJPd3qtvV9fXKYG4c4hF
         zMF0u6qXrlZSMEbd4MYxiCKabHJc84qHmn0ZWvtNEooag7z8oWqo76dR1nyYiLryRXtn
         Z5IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219718; x=1796824518;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pJeAp1VPeFadO8P6pmmzoViAn+qqZmuD47U4FofTomE=;
        b=saxQiEaNllT5CYHtI9BMcnXWNG30v2mA8zVCtypcqgz9sDZqptyq//5Mtv1z+P1tH0
         83xg1SYRCH8tMWRA1qe8kSJZOtI2IcDR8DZocHLs6qaSl56hEYxITZJ6ALRh/3dikLcC
         q8RoP4jSAt98t1wGPgcrnPExMfFR7IfqH+s6zB3NV1HEziLTv4cNxHaZerPUHIy1846u
         W3LJ87yYXy113a1G8kZ0P3IlOfQPn0cn+aI3aw21R59nbzSyvbWls8DSXk2SDyLcf1yx
         r+PjDrDh7URb5ifA2wIZy0Za7td7ZuTsnwaIdNDwgaciCtjzBry++dX8qTqI1LG4Oood
         KN0Q==
X-Forwarded-Encrypted: i=1; AL+hErEPZsCdAtC0bdE9FR2NVjIEs/c/Zv4MEQH6XUNoDqCV/c37+wfs5HvTZdRNgOhVEPiIMZPMjA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+uGjtMgHy8964bt7emGLRaVFWyFh9m5tdSrjD+JWchUXANngub
	Q4cH9a1YjOJNUGZPEDfxlpLVDJozbslBt3LwnbbGcz9OqPNbheO9Pb8fVi8VRpdnV/E=
X-Gm-Gg: AZFdTZcZ2MD9BwPTDArVUqbnxpNpcsmuaQiZyInW74LS+vgOdb8WvP6fttHrg62vXoN
	zUs57ryJRUPZtL0PnB+NpnV0YV15ABHPPLAj2S1dLiglNxiVDsHWFnZepDSdlEaSjdkg27mJnjs
	twPPNhmpX51mpaVP8qhsK7Y961vnCkACpvTzSPWDN0kTpDalbWnpHLB/+QGFDymhR3oSlYSsL5R
	Nl7b4lj85mOKZNIZRSS0Y4RAlpBWPy9QjZuUedSKLVrzrDddEo5xl69kJ0LFSl9R1QjJGQBVsYF
	VXX8ocrDG+PiplyQOliqnQH+FfSZsSIXIEUycALUmpcHzF78P7kEDt5O+4n7exA6z8XclRaTCVp
	bd1+WfTnYmQGUObr/IoZ7F2GK56d1Tp77opoRIT0uS8BFcHoiI7mb2awQMd/F3CmdCJVPuaMQA0
	X2kh6MgMtqgW8wj5IWz2/8dr/LfYMDFunoc4gbh7NFsLGRZRyOAP5NES8g0OiJzYyn4VDGNYo4f
	FnkFuHk2ZqeS/VSD6z7e5lnQr/aPXyVw1z6514/9cszG/NB4yhXSo9kEpFKnwsLdJ7WOUU3PUA6
	O5Ze
X-Received: by 2002:a05:622a:2609:b0:55a:df3b:38d4 with SMTP id d75a77b69052e-55d76b5b9b8mr723301701cf.75.1796219718275;
        Wed, 02 Dec 2026 05:55:18 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889f8b6sm342462761cf.28.2026.12.02.05.55.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:55:17 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYknl-00000003faS-0UWv;
	Wed, 02 Dec 2026 09:55:17 -0400
Date: Wed, 2 Dec 2026 09:55:17 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Cc: Alistair Popple <apopple@nvidia.com>, Dave Airlie <airlied@gmail.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
	Matthew Brost <matthew.brost@intel.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Dongwon Kim <dongwon.kim@intel.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Baolu Lu <baolu.lu@linux.intel.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
	linux-rdma@vger.kernel.org, iommu@lists.linux.dev,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	linux-nvme@lists.infradead.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org,
	Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com,
	treding@nvidia.com, jhubbard@nvidia.com, chaitanyak@nvidia.com,
	Leon Romanovsky <leon@kernel.org>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
Message-ID: <20261202135517.GF351887@ziepe.ca>
References: <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <20261202132810.GE351887@ziepe.ca>
 <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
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
In-Reply-To: <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>

On Wed, Dec 02, 2026 at 02:47:54PM +0100, Christian König wrote:
> On 12/2/26 14:28, Jason Gunthorpe wrote:
> > On Wed, Dec 02, 2026 at 02:54:07PM +1100, Alistair Popple wrote:
> > 
> >> So what I'm hearing is that the exporter should be unmapping as a defense
> >> against bad importers. I can definitely understand why that might be useful,
> >> especially as some kind of debug thing, but I don't think we should be basing
> >> the whole API design around the concept we can't trust importer to implement the
> >> contract correctly. Especially as that defense might not actually exist in a lot
> >> of cases anyway (eg. IOMMU disabled), in which case you have no choice but to
> >> trust the importer got things right.
> > 
> > +1
> > 
> >> I also sense there might be a deeper belief that the mapping of a resource
> >> (ie. the IOVA) is something owned by the resource rather than the user of that
> >> resource. 
> > 
> > Well, this would be wrong. The IOVA is owned by the DMA API, the DMA
> > API is owned by its bound driver. In the kernel it is *never* owned by
> > the memory object being mapped by it.
> 
> Yeah I think that pretty much nailed the disagreement.
> 
> IOMMU was invented in the first place because both HW as well as
> it's SW driver is not trustworthy.
> 
> So for system memory the IOVA should be owned by the core memory
> management and not the SW driver who wants to use it.
>
> The same is true for P2P mappings where the exporter who provides
> the backing store should handle the lifetime of the IOVA for an
> importer.
>
> Letting the importer manage the lifetime is like putting the fox in
> charge of the henhouse and IOMMU pretty much looses its purpose.

It is a valid perspective.

Obviously it is not what Linux implements, how the iommu subsystem is
designed, or how the DMA API works.

Nor do I think the difference in a monolithic kernel is as large and
important as you are making it out to be.

Jason
