Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796269470;
	b=rWstFwA0oUyxdWFW3ZhHfXjXZB5InR2U9Zits+wcJSMS2Eks+64400pF6v8/zF0iQEwo
	 t4KMcH52Xs14gXu8qsl1Ap0RP1DIkJwp2EbZk5Q3rVNJ7jA/TdsvhA4+UsdpGZ8uaiUyb
	 EYyrW9EN6FTkwNrXC20iuQdyd7XEjc40WBRbOtX61PxOYjrQN1lhJ5/3tAyDGs+ebT49L
	 Yx6wx3hhegrAYOULQk7BkaWG13iRAzEqkSS/MLqz0Z4iLFrlx8r0lYWu4N8qqXORSLrNv
	 qTz243fYv+FoYrOdOTDg10rz2L2il+KamDr5T8UaVptLVw7tn6RA6w3mmQMndvMDKVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=;
	b=NDseBrkqd/j+4s6HxB1i19aWxVodVarb8MTHzt00bjKB5rb2xMBkwKS1o2AnWEpSyETJ
	 P8kw5zvn8U2xocXJRZASq7lK6SFWp3F31ZNV3HHr3UmvWl/sCjEvUeJ+d/A6ThWDZ5LRz
	 Pi6a8H65CgGGud4MWz50vFqjCS0EOYPrGRaRLFlZRZKa9N9Wxa76mK8u27xT1dbMLerJT
	 9TOwCgb/ibMjUahylopjEPfs6dV8cJQjZyqXgaAJ+u88+RZfN3YQHAjDjUyuUlzk6OYJn
	 Oqk/wwGW87pFJBcEr7Jf9VMsR7iVL/dbv6dNabouXP6s/uTGWnkS5VDRMTFTz8DtEZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXpDPUaf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3FC606A334
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 03:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC3FC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXpDPUaf
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921d1820958so6366006d6.1
        for <iommu@lists.linux.dev>; Wed, 02 Dec 2026 19:44:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796269468; cv=none;
        d=google.com; s=arc-20260327;
        b=kstkLXT/Cbw7be7OR6KsLHYFKKMXSZfsG5wHAXUsKRXxR3loxHT68xTdXuB9P5DiDL
         3EU5NuEoxPMhHjp9iJlMr/9v+y5lAJ69ySx9vLOy7XghrWa2XC5DGzaFJudyDZ8z7CfB
         SexnBirlrDaPS5TpaJmo5EjK5YPLWo84AoaBdOvM9bOoEVTJ/WpPyPw0fVi5gGny4QGc
         LQFUN6VuMrxV96ElvBR8BqbS7OOwOviLVQczLC8tNhLsyCzzLfI65BH7cAGpefLbISlt
         Kg5ScuUP1juzwbalFRAoeLJFaOWUPzouQfIfXcmOAx9UBKKIN5hvfIvvi4lrOTzXzwa9
         TZHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=;
        fh=iblPF9NMFu/rjQC374UcNdsb4iDy2tgyf2KVO5KHgVI=;
        b=khoUex4s7HqfejStWffYjjPP++PtA3ZDVMiBg1iKkpHPKCFMx0jAkbmGag8CAVpsMW
         Ara5gzFhivxLYNzCZsiPOvgxUmEfrH8SsjdtHnWmwu+VUnGyZ770fXsdlQ/vVXXTYM/n
         zWp7JVkMM9jZy4p5JoAj+PoHZQxIhULztCUiE4b7Ox9px88zz7LHkZdkRyCPZ1FQiegY
         qgQgVnbf9bEhtRBBMVvyd1b81xRWRPd2r29d7bg1Rq3OocyCd7JsKGFBi5qRLunAKEMu
         lzoWwqUjO07R+PUib4OEgerTBQ9YI1imf/zvvS3UP2A9t06T/OoNos4aWjSg9f+4EwqT
         3xrA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269468; x=1796874268; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=;
        b=xXpDPUaf2XdD9uw4CQ8kPzagv2bZJYxkBKskYXzIIPXJy5UzMh6B2L8euvAaezX0y9
         HI1am0HDIYN2TAjdl4/QQpYhkvlHBZx4vSn/RSgEC/U3f8fz1n5EFnYBeP20pCAgzzhB
         HWmpOUnFM1QFLtcdJAQKIUoL4uX/+iOOJps56JKBR5RPZjMKRg/G78Sidh9PaujU0Qc7
         SdUPZaF0JhM17ubuazr0i6G32VtPYCGc9nAPhLaHSW5P3N2xrLz3QPO9jLz6SiSY2zIM
         eQkCpJYp/eBNy0azPcdpthc4q0GUNi29wx+U/9oKPflJQIbDnlxRP2LBm9rOac2BZ8Ca
         piyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269468; x=1796874268;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=;
        b=yDoAy7haGXuq5v1YzsHtWexRn4fAHhmobMgOrrUCsMnuuirijzVVB3cetEP7ehvTXv
         HMzYNruBY0V3PAKstKMxix8dFS3hwifTfjTxydklpbZQ0PN9qVACY/Yy1M/N/q28uiOJ
         fGaLgaFkYE1mJuMHvRoGqCEGghKVoODZSoF4ysn3vnWVXq15VPgNxZkU+8VYhFNs/isF
         oQua0x0hFPWyISERe7QUmv+V1HpHspcV9OBNCuFKXlz1as/BAM20WZ+8ZEmo2S61WJD+
         Wz1Ongm3G3ZoLiTMd1NWS/nJ/Z/FnYC+GpZ8fqN5ZFcH+jD+dipwSk0V5nvOLtoxfO9P
         uMfA==
X-Forwarded-Encrypted: i=1; AL+hErHH/Lt8TvXiI1xtTIVM+KFsKUY/LPHAicLe/pPsrCsdzR72h40k/a2mjkmMzIoSdJXwYGfb8Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z8mQYZADBcav/gsD/UynfhUAwM2QV1cWaa8h/A7bgWDw1UE4TDU
	Wq/7ilokhZHWoiZm6UF9OVhNSagKDtmVNt5tjvc8jjAaxgHMICRKZtVYTl7tYYdwmeyB2U3iBQh
	i/ZxFX4Nn3yhNM0hsLNpmDD0OPuuGR5s=
X-Gm-Gg: AZFdTZfM2UOzuOG8m/CZqm302sUQLkN/lyq2HP632E/6/cJB4Yet3p0JMikWe6KDgXa
	08w0KdHg1gfIggL49kFKfo1xKhreVEbInre8+RQoBYSweu4dPNdsn4dZ6/9JlOhc4lwRuwYKWnR
	SQqhLkkmfc5wFN8qEcr66ByI1sj6jfkgKoOpSc4swj71k7S92AJhbHQbxAkmmEMGwXkoxX9svkz
	PbVVEJdmepQJ/gE3NyAJA+LNqO6TRza+RcEgcDuWFk1bklSd/2PILxz/3sbbwvX7PyVhSiTWGAD
	QL7mz734gHe2Olw1F8MJ/VY/mpnSM+9A2ZutRYkNsZqUAz/zjWeVYrWC0aYrxFBY7mq9hnzRJki
	QeL7OZn5BaTq3QREjk31Ie1l81WZuEDHkZFzxlERV+FakbfO57548ferYHsY1fUBb9JzoWjNbK/
	UhTzKKdhCNYEwmvmah9IhMY9ByA77uQDauiYlofJBniDU=
X-Received: by 2002:a05:6214:5094:b0:921:d0e:3980 with SMTP id
 6a1803df08f44-921d4eb0151mr14429346d6.13.1796269468439; Wed, 02 Dec 2026
 19:44:28 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com> <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal> <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal> <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca> <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
In-Reply-To: <aw-FM7FiJvl3R0El@nvdebian.thelocal>
From: Dave Airlie <airlied@gmail.com>
Date: Thu, 3 Dec 2026 13:44:16 +1000
X-Gm-Features: Aa3M54pUYf08fQcYa_D-J-OlVrO0FtdSRPbl9GiGWA6EOIuUbu92-VG2u9Mq6z0
Message-ID: <CAPM=9tx41X+t4u1xPM6Z_EYg0DBRYXLB0Z5sZdi0LRPx1HMTCQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Alistair Popple <apopple@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, 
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

On Wed, 2 Dec 2026 at 13:54, Alistair Popple <apopple@nvidia.com> wrote:
>
> On 2026-12-02 at 12:41 +1100, Dave Airlie <airlied@gmail.com> wrote...
> > On Wed, 2 Dec 2026 at 11:30, Jason Gunthorpe <jgg@ziepe.ca> wrote:
> > >
> > > On Wed, Dec 02, 2026 at 10:47:28AM +1000, Dave Airlie wrote:
> > >
> > > > I think this is clearly where the divide is. I'm with Christian here,
> > > > the exporter allocate the resource, then it owns the lifetime of the
> > > > resource. In order for it to have complete ownership of the lifetime
> > > > of the resource it needs the ability to remove the resource from other
> > > > users (i.e. importers). If the exporter wasn't to free some pages, it
> > > > should have all the information necessary to do so but traversing a
> > > > list of places the object has been imported and a method to forcible
> > > > unlink it from that side.
> > >
> > > If you change iommu mappings without telling the driver you will
> > > create data corruption as new mappings can fall to places the device
> > > is still doing DMA.
> > >
> > > The driver MUST be involved in any reclaim/move/revoke process and
> > > DMABUF already has APIs for that. Managing this lifetime is one of the
> > > main things it does.
> > >
> > > I don't like this notion we can trust one side more than the other, it
> > > isn't like the exporter drivers are amazing clean things either. There
> > > is a reasonable level of nannying..
> >
> > This isn't just about trust, it's about lifetime and ownership. If the
> > exporter owns the resource, the exporter should have all necessary
> > information to invalidate the resource and give it back to the system.
>
> It does - that is what the reclaim/move/revoke callbacks are for - to tell the
> importer to stop using the resource and invalidate any mappings it holds to the
> resource because it's about to give it back to the system.
>
> That necessarily has to live in the importer. Take for example PCIe P2P - there
> might not be any IOMMU involved, so the only way to tear down the mapping is to
> program some importing devices specific MMU (or stop work or whatever importer
> specific thing needs doing).
>
> > > Importers are expected to unmap. I think we have to consider any one
> > > that doesn't to be broken. You can't fix broken with more broken
> > > things like force DMA unmapping and hoping that there is an iommu,
> > > then hoping no corruption happens to crash the system.
> >
> > But we should allow the exporter to tell the imported to invalidate,
> > wait for a response and then have the exporter free it. What the
> > importer does in the invalidate is up to it, but the exporter controls
> > the resource lifetime and any things bound to it. If the importer
> > fails to invalidate the resource then that is a clear problem. But an
> > exporter can at least control all the mappings for the resource and
> > tear them down without leaking things.
>
> I think we may be conflating two things here - the importer contract and a
> method of enforcing it.

Actually I'd forgotten one more point, we are just talking about the
closing down end of the bargain.

We also don't want to trust importers at the setup phase, giving
importers the physical addresses had led to problems in the past,
hence we why make sure we remap the pages through their struct device
before giving them the dma_addr_t pages back, it means the importer
can't just go remapping the physical addresses and bypass any iommu
etc.

In the past these have been buggy importers but they have happened,
they weren't caught in review, who even is on the hook to review a
dma-buf importer in another subsystem, like I get Jason isn't going to
write a bad importer on purpose, but the number of groups that can
write a good importer on purpose is small, it's more likely we get a
bad importer by accident. The resource belongs to the exporter, bugs
stop at it and anything we can do to make importers not open-code a
phys->ANYTHING else is worth doing, because it's clearly been broken
before so we are just opening up bugs that we spend years squishing.

We don't worry about bad exporters because bad exporters will get the
bug reports for bad exports since the pages were allocated by it.

In that sense I do get the "Switzerland" idea. But I still think we
should lean into the exporter controlling what imports receive.

Like we have a flow of
Exporter - advertises a shared-buf available as dma pages or iommufd or whatever
Importer asks for the buf under one of those categories, hands the
metadata to the exporter (could be completely opaque), exporter hands
all the info to the swiss border patrol, it returns the necessary info
for the importer and it gets sent back.

I can see this working for the common cross-device ones, but I'm not
really sure what to do about transport specific things like ualink or
protected VRAM. Since who would write/control the swiss piece of the
library in those cases?

Dave.
