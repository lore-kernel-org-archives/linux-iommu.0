Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217906;
	b=gBeeFXV9y7H+qCAVfb6skeR4r055PcfmG0883tMUlBtyMeY9wI6pVykcFb/2ga4LLRUO
	 KM0rfr9zdF3/I0uIIeXz+zfow7KqtwJ9BYinXdPm/SCqKNItLnZiAeQI60DiCHWYRRzdF
	 RW8dqefcF46VRsKz6eqNqJjQGQekU2wCZJPcpdH35vqkysl8ycWtaIsoW4XHCTetNGkwV
	 /cjctanvr533TyZ1DrDufts4AMNRDLb+Gd/KiWCoktaIw86VPImPSF49on/P+uoV2Rsvb
	 9CBYK/7xtFhUtKirayHrKaYlBNCLnc/f791qB91A10XdGmRe1DSPMlhAFpQ2VnFey0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JYQVqavuCfL5wFvo47NMU+wKB2fF1B1zjOz6Zqblh2o=;
	b=TrHzsfUDspE+t6zAwKw0lBMerFR+PNmKJftXfMcYF4XngQ+uUrAMcGALNmr4jlUAnHFs
	 bwRyuwULy4Q1Lvsj1TcWkeJJjgG3mh7ayKGNMPIqXmST9lV5xZVlRa3RaeUpLK+msng2v
	 jwCq9BafT7M2B0HVJ1PFV4R1/psVDR/ofKy4v+RXqR8NMWhqr40Jw8rq93bAB6v+wIrZQ
	 Pxf+SvctIoyXiorJDoJqddNlLn2PhdWJg0U1tGIobonuVVf3PuwUGu5yumQUrA0ClW9BV
	 01Fuv+JOMJi0a6niy2DUzKOJjpnD4HCdOGxHT8WAsckeNnEEWaL2SEzSuT0fbLVw9yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=G4RLuk0O;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BF3606A31A
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 13:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65BF3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=G4RLuk0O
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-536c8f958d7so99088621cf.1
        for <iommu@lists.linux.dev>; Wed, 02 Dec 2026 05:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796217905; x=1796822705; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JYQVqavuCfL5wFvo47NMU+wKB2fF1B1zjOz6Zqblh2o=;
        b=G4RLuk0OxOTozDyjLmoCrARMdsnT6qWo0X0AlUy4rpapiaDk8b3l3tti9d8XfOqZBu
         Aa0z1KLbHU1O91SYJB6RyTualj2WwpLEI2TuWLIeZYNzxAYaUpS3vou5nalu8SKqTiPv
         B8Fy1ROWZ8WrHIyWXIelGqac0jcVKEkJOfZh5jnFdSxEm0kYmPgWWvZwrSKJryTi2wuR
         a4AD9+ip+7xr3zDVHYG7XeAv/xPqEXUJb19PxstdYaJcF0qefVnHndroGFLa/J+RN7vD
         qBcOQe/xkkbD0BnteEt+9EUaLXf2QmSqPESiTlwlyYFB2xbFuU7we9Xjv8oCDJAIBGad
         aTXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217905; x=1796822705;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JYQVqavuCfL5wFvo47NMU+wKB2fF1B1zjOz6Zqblh2o=;
        b=XylEGDBIf2cAo0hxmPsHW6jMUM3ehNhNXv6rGWa2X/6QIp+1RUy2/upVS3cic+k6V/
         Nh53e8PuKR5KH2eXiwmQNv7aQhbzSAvFaHzalPZcnpdMLfY8kVfZgNDmuFu/wrtfiBq/
         Tsa3YZbKhXNPHgIxtkeTgtp/YUADpG9d73wuayB6A+aKfKxRqyshllkekIodg3qSRD4k
         7G2wSZuJWcMYDxW39sW05dLTXRSvEiW5MrvJerhc7oDztEN48lmfjjASHBLG6JoYqH3z
         jct7Y2w5rVwvcHeZbMQRx/Ih9wjEsyN2+MEpRrVKeELE8UhQMWSaSXbS2A4pjzzgZ5O1
         t3kQ==
X-Forwarded-Encrypted: i=1; AL+hErGMtjeLMskrR5SA0COmXbkd6WoOHvK9vHE8bpHVWiTz4KBt2aS3kkjil0mN8+s6NfefdFdVQw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8k6OhnfLuC98nnv5WLpQDGUn19WooqvXEoRo42oq9jLEH4MTxH
	zx3RLRw1Y/ttVo/TqXIk5AIWADEl5XhjzMGzTR99yS2H2n1CsCQO1cK1Y+V8lNwIIBo=
X-Gm-Gg: AZFdTZenyiUwsrgqy+g2IP9nCegsfnpvFlbKHbljKciE+VWAUUQMYPfct0v2RAvFLg9
	Lwt4pBydymvvGleZOUxGklMdUkeao/UiG7L9vpG/7xvAgF7uX5tbvGJfO8AjvPcIMfjSBrAPGpx
	e2psrmvlz47fuV5RprGWF3P23j9IbxTVqiPFQPM0/5517Acs9g99V1rmRsORDRKJ6uDDKTN1wPa
	lVYszgSReCBY6byn4h5OpqPm2G2M3OjyQWx+dBZVNANcicx4PUKwf1510bQysVbZ0Rf4bhAz4UI
	Ztyl10FDs87kltf9xTliSSKu9tqT6ixZIEW8NH9XjeUsBjrpB6XKZY+OHMUEYm22BFlECIllB4X
	hqc0cqNVCws9FZaDTJmy8fTEcTyUjavF73JO1BJ/z7BLTO+O3BledXKFyfwtAqYA46MjPDOrkNS
	O6guWWWHY04ooriZHz7axD4fTC0Ms+duxp2lXPCrGloo8FxgdkmYkOVrKpdM3oi1I70KqV4QYvn
	HwxQN1wcxdp8S2g9RkJgkzK96Tv3EcPh22e1oxwrOsKHHl85Y7nFk7v5NWKJsrvZa2RVBfM6nqa
	O1PPYw==
X-Received: by 2002:a05:622a:428d:b0:55c:54f1:a9fa with SMTP id d75a77b69052e-55d769e7ea5mr761514001cf.30.1796217905063;
        Wed, 02 Dec 2026 05:25:05 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55da87b3ba8sm237044791cf.1.2026.12.02.05.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:25:04 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYkKV-00000003bBw-1j1e;
	Wed, 02 Dec 2026 09:25:03 -0400
Date: Wed, 2 Dec 2026 09:25:03 -0400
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
Message-ID: <20261202132503.GD351887@ziepe.ca>
References: <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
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
In-Reply-To: <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>

On Wed, Dec 02, 2026 at 11:41:46AM +1000, Dave Airlie wrote:
> On Wed, 2 Dec 2026 at 11:30, Jason Gunthorpe <jgg@ziepe.ca> wrote:
> >
> > On Wed, Dec 02, 2026 at 10:47:28AM +1000, Dave Airlie wrote:
> >
> > > I think this is clearly where the divide is. I'm with Christian here,
> > > the exporter allocate the resource, then it owns the lifetime of the
> > > resource. In order for it to have complete ownership of the lifetime
> > > of the resource it needs the ability to remove the resource from other
> > > users (i.e. importers). If the exporter wasn't to free some pages, it
> > > should have all the information necessary to do so but traversing a
> > > list of places the object has been imported and a method to forcible
> > > unlink it from that side.
> >
> > If you change iommu mappings without telling the driver you will
> > create data corruption as new mappings can fall to places the device
> > is still doing DMA.
> >
> > The driver MUST be involved in any reclaim/move/revoke process and
> > DMABUF already has APIs for that. Managing this lifetime is one of the
> > main things it does.
> >
> > I don't like this notion we can trust one side more than the other, it
> > isn't like the exporter drivers are amazing clean things either. There
> > is a reasonable level of nannying..
> 
> This isn't just about trust, it's about lifetime and ownership. If the
> exporter owns the resource, the exporter should have all necessary
> information to invalidate the resource and give it back to the system.

Importers own their DMA mappings and are the only things that should
ever be touching them. That is the way we expect DMA APIU to be used,
it is why Rust has the DMA API wrapped with the bound driver concept.

It is an extremely abnormal lifetime to suggest that some driver
should be operating the DMA API of someone elses device.

I don't agree at all that having exporters operating the DMA API of
importer devices makes any sense from a kernel lifetime perspective.

> > Importers are expected to unmap. I think we have to consider any one
> > that doesn't to be broken. You can't fix broken with more broken
> > things like force DMA unmapping and hoping that there is an iommu,
> > then hoping no corruption happens to crash the system.
> 
> But we should allow the exporter to tell the imported to invalidate,
> wait for a response and then have the exporter free it.

We have that already.

> What the importer does in the invalidate is up to it, but the
> exporter controls the resource lifetime and any things bound to
> it. 

Once the exporter asks for it to be invalidated it gets to assume
nothing is touching it anymore.

There is no reason for it to operate the DMA API of another driver,
and doing so doesn't give more protections or a better life time
design.

> If the importer fails to invalidate the resource then that is a
> clear problem. But an exporter can at least control all the mappings
> for the resource and tear them down without leaking things.

It really can't. Without an iommu the dma unmap does nothing. If you
unmap while DMA is still running you risk random corruption from
future maps.

Choosing to unmap without synchronizing in the HW is an extreme
dangerous action, and IMHO, accepting this buggy choice should be in
side the driver that is doing it, not hidden in layers of software.

> > I just saw someone in drivers/media do the most insane thing with the
> > new DMA API, unbelievable. No matter what we build someone will find a
> > creative way to abuse it.
> >
> > We need to have a 3rd party "Switzerland" if you want to keep this
> > direction that limits the exposure of either side to the details.
> 
> If I had rust for this I'd be happier, but we don't get a
> switzerland,

Why not? This thread had several offers of some kind of dmabuf related
mapping library whatever you want to call it.

That's a fine Switzerland.

> but we should at least be speaking in terms of ownership and lifetime
> of resources and what can reasonable be defended against.

IMHO most of the problem here is the push to make unreasonable and
difficult design choices because we have to defend against other
drivers in the kernel. While somehow, against all reason, insisting
that the exporting DRM drivers should be given the most sensitive
access of everything.

> Okay maybe on that one we can give in, I do think path + offset/length
> lists might make sense for things like NVLINK/UALINK though were there
> is more arbitrary path to the resource than just what is CPU
> visible,

I think UALINK type devices you want a VRAM offset relative to the end
point. That gets converted into a fabric address through the fabric
mapping hardware.

> but maybe dma_addr_t can encapsulate that, but for some things it

No. Do not abuse dma_addr_t for things that do not come from the DMA
API, I think this has been said many times over the years. :(

> > Even the P2P permitted placement selection shouldn't be open coded in
> > drivers, this is a bit tricky to do well and none of the DRM drivers
> > get there.
> 
> Because nobody has written the code to do it?

Lack of abstractions in dmabuf to help manage all of this, IMHO.

> > FWIW it is a huge pita to make things work like this inside iommufd
> > and if it gets messed up then iommufd will explode in a bad way.
> > It is so much easier to feed through phys_addr_t since we already have
> > this infrastructure.
> 
> It's easier, but you don't respect lifetimes then.

Ridiculous. iommufd can be trusted to honor the existing invalidate
callback. Far more than we can trust a random DRM driver to operate
the iommu API correctly.

It is completely lifetime inappropriate for any other drivers to be
reaching into the iommu_domain object entirely and fully controlled by
iommufd. It breaks the encapsulation, complicates the code, and
invites creative abuses from the GPU drivers.

Do not use lifetimes as a justification for this backwards design.

Jason
