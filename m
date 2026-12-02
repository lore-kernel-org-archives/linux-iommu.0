Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796175046;
	b=UlWcMVEbzeemswvHLGct8MznkgkE+ra+5DGEvpDyISjXiRs/v4l3XJwECjWj7yRM9OU4
	 On22MGjBel0h1VJZXvWjbj7FFHfV641Mcj+tf+D1mdpihz2JRLRSqWE3awcM33f31G4bf
	 Dz5l9lapG9aMlAfMH4Cp07lUc9uP8bVzuEXz7spfBC3dFZmDG6unFx6Q5m/9ltFVsNXxU
	 5FpUZhMYJIMh4rkXmB5y1QFdA77zCMjJYY2YIFL/aR2ozNgWJGtAysaifpmEAPpxWkgoC
	 W5eBy4ouMaYSctvJ9+DHXoF8LwMR8vAPr8AtATh8YaTz1eW3LqOOIo656jnAN3fRrog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=VcUZtXBpZV3hq1xptmeqiTmPBPnOG37CB0gnMZjEpPQ=;
	b=Uio9GjNYn7qDvGIi2lprfuY6H5V/q21HtUXCwesCg5982/RJCnSWCqtFZE3TaqDGMdOG
	 BfGVCcKTBxnQO4dBvhUACW/dQgk/eSFLYKBm27P3MxQF7yOzazrFqKgZ9Um/gxvUHUl1/
	 xI0eCy4dYUCa3uq8eCgmwx+hk1z8ipSbnqgy68aAEzC5l4q2kRNv7AG6q88YhZ0wKhYb+
	 lG4mI7V9KuLis3aEvxkEakqJQjr3Jh2wEnbtMzg3RbhCH4IMQ3Pw/vb3qps7zyaKhqaNE
	 DwSODIYeN8NDwERmqxC709oOuwmFQHkiKS7MZWSz04RI6ZGnfwt3KUPFirTdvY2aPfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=gduVDlrj;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05CB606A325
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 01:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A05CB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=gduVDlrj
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5361e313e63so170637591cf.3
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 17:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796175044; x=1796779844; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VcUZtXBpZV3hq1xptmeqiTmPBPnOG37CB0gnMZjEpPQ=;
        b=gduVDlrjIwiPCIoQfaDT7QG62XyDsEoCH4T/HP/+6fb987V1LBLW7i03QF0f2AsUkc
         1GS2bM+8p7krdFoSZtFJLJ91rljXSinQ+NZzC22Hyp194/0HU1d0ZobIymFjm4gPjh34
         DZC1lJXEKL92EQ0uTwHPMB1B5aQUk7q0gyQ6tBEq3i4AvhJJ4fet/b53QZniQKIpxQKq
         DWb1fYVMILPDd0gdUyDUTV+AFvKGlbGSTW255zty51dP/Dy5qH4TkU24KUDf0WG7mX+m
         TpRUmX4rbHZTxkVdXgI6Bv9QW3Cykb7+wkuUz5WJlUEN9tsqvFzWiY1cI62KZf+h1NEL
         Bc0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175044; x=1796779844;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VcUZtXBpZV3hq1xptmeqiTmPBPnOG37CB0gnMZjEpPQ=;
        b=AEWl0wqeB7BHnIMcTXV1TAD8+nboAfnUm4XLw7vQixQMsLGPZj2GE7gqxbKaCE/Y5z
         K3gVgZpEflM0YwUM5Tb/fhUspY/Yy2po0y4a+Cn5hjQPCnYpnNLqK9sG1liZzKReTf+M
         9Fdfx23e0OFyCJRCyB5GMFGy2siHh78gsqtoi4H/9toVon8J9JvvzwChi8k4UMbSBvg5
         WzMVfz7owZ1Ah6JS14FMLZJVyqMaTX4G9z7H/PSC/VHxzARh2drPyxxt3dsuFamEgdIV
         mlEeQ+hJTsFoJozHlmqNcTLSNO3trQMPynMck1CC5UOh6X8u37AVZ4VlRePWwOU2m68k
         lgZQ==
X-Forwarded-Encrypted: i=1; AL+hErEGk5vlRw8UDQSziOAEohpj8MQR/UhPM9f8XZVD/i4R/5syxqg9HdFeKXY7zxQNdfD6wVQQNg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8nnE3IG+5261e9VSEa0VHHF7xmICD67bridkONg6InEDzJdJjh
	wVo6Z2i/+/io6OKS6dAUsD9+hS0H4Gdb8ylD5+KrOvknFoMQOg/E/dp0mZWh6jc81qg=
X-Gm-Gg: AZFdTZcQVcgOR/lEwQ55qoEY0US/RWEcNhXV8RpyJy2cq6E/b6Z25rKml+3nql1tgQi
	mo/CeyPrWz0ljNiPE8eyDf5GawzwkaTNHv+t63n4Ea6PCXfJQQc/oycTkkll7L1Le+i6sW5e9gu
	fH8xqeFctP4Hw/tcOo/f2KA2lO66Um/mCdu9ESUtvl7kyCC8VMBEwo6mtqZf2+tSKiBKT1jRANM
	PdOfMxJyJtx3Ixqji6QTWMfqCIRu10beD4KDgQ3qprhv9CSzXrZm9yFMcmENi4WTVJWh8366QaR
	oUyWDRfJUGUZOrE15T0p0G2KTlJ/pm9R6n33S3eO56QX29Oh+RfA1LSEK76W5vXyUV8rppgW7/a
	WkRgj+E1mWku+sQ5fMDVBkobQzz/o0ws8GBbs2Q0mYDqsYjEAoFkLYTzYKf7vd5asD+CHJAxY9Y
	nsmq+yk3maWEhx+DP4hLekyM5DehoJp8rfrJHzcv2Gn1V8NLS2Cky8YEoCEDuI9gEsT+iT7/2HY
	/mBodjqcLvzYxNUZD1wbV2WF01So+5hgnGeBCTXISm6xVwL+xQHigdRa/KaowkkVOKGePJ8RQqx
	yv6vViq+YBzUDLudIm9isGCVow==
X-Received: by 2002:a05:622a:ab0a:10b0:55d:bd82:16b3 with SMTP id d75a77b69052e-55dbd821b79mr299151141cf.77.1796175044341;
        Tue, 01 Dec 2026 17:30:44 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217efd0637sm181779596d6.42.2026.12.01.17.30.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:30:43 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYZBD-00000002Dzt-0J13;
	Tue, 01 Dec 2026 21:30:43 -0400
Date: Tue, 1 Dec 2026 21:30:43 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Dave Airlie <airlied@gmail.com>
Cc: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Alistair Popple <apopple@nvidia.com>,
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
Message-ID: <20261202013043.GC351887@ziepe.ca>
References: <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com>
 <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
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
In-Reply-To: <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>

On Wed, Dec 02, 2026 at 10:47:28AM +1000, Dave Airlie wrote:

> I think this is clearly where the divide is. I'm with Christian here,
> the exporter allocate the resource, then it owns the lifetime of the
> resource. In order for it to have complete ownership of the lifetime
> of the resource it needs the ability to remove the resource from other
> users (i.e. importers). If the exporter wasn't to free some pages, it
> should have all the information necessary to do so but traversing a
> list of places the object has been imported and a method to forcible
> unlink it from that side.

If you change iommu mappings without telling the driver you will
create data corruption as new mappings can fall to places the device
is still doing DMA.

The driver MUST be involved in any reclaim/move/revoke process and
DMABUF already has APIs for that. Managing this lifetime is one of the
main things it does.

I don't like this notion we can trust one side more than the other, it
isn't like the exporter drivers are amazing clean things either. There
is a reasonable level of nannying..

Importers are expected to unmap. I think we have to consider any one
that doesn't to be broken. You can't fix broken with more broken
things like force DMA unmapping and hoping that there is an iommu,
then hoping no corruption happens to crash the system.

> This directly conflicts with Jason's idea that I'm not giving
> exporters the importers iommu_domain. I think we have to break this
> deadlock to move forward.

I just saw someone in drivers/media do the most insane thing with the
new DMA API, unbelievable. No matter what we build someone will find a
creative way to abuse it.

We need to have a 3rd party "Switzerland" if you want to keep this
direction that limits the exposure of either side to the details.

> I think I'm still with Christian though. I think you need to export a
> "dma-buf" with a list of supported both platform and device specific
> types that it can be imported into.

This was the entire idea behind the mapping type series, it came out
of Intel asking for support for ualink.
 
> for dma-buf the import meta-data is the struct device, the output
> meta-data is a mapped sg for  that device.
> for PCI P2P, import meta-data might be just the PCI address of the
> importer, snooping, atomic access?, maybe we validate it can be
> reached, but then we return PCI BAR + offset/length lists.

No, the output is always a dma_addr_t, the dma api natively supports
P2P. You have to decorate it in a special flow to make it work.

Also nothing uses PCI BAR + offset/length. If you want to make that
you can in your own "Switzerland" <shrug> but it is an unnatural
interface in practice.

Even the P2P permitted placement selection shouldn't be open coded in
drivers, this is a bit tricky to do well and none of the DRM drivers
get there.

> for iommufd, import meta-data is the iommu_domain, the exporter maps,
> and hands back the correct table of addresses

FWIW it is a huge pita to make things work like this inside iommufd
and if it gets messed up then iommufd will explode in a bad way.
It is so much easier to feed through phys_addr_t since we already have
this infrastructure.

But if that end up being the only thing that we disagree on then fine,
but no giving it directly to any DRM drivers.

Jason
