Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796172467;
	b=cO8HJzygp6+oNu/vAoOhB3UEaehYH2V4+17AesdGZUDETn51gXKaoP9DNFiglHIjvZjL
	 yFy+WEWw1Z4rIZOibAWvTrK38b3kI0uPVucdYhKu9UhOWpK9aBbg6neBQoKPpmjSwwl5i
	 mG89u4pGDI6+AGcG6Q55bporf4QMzKiNQuq8rMY44HuHBt8FUfyezYPzRx+PHY+QuPJnJ
	 BRg/LpIgAaWd6b8reNw/sNDQcb37VPeQ4kt0rxa/32hbVtvf376MIKvcuM0R5w3eEWgZq
	 pf6cUbVZFUgcnDX4mk3nRHt6OM7ocZ8/vgDZWMbEJpc4xTPvzNuAqTUYCK0MxmLRQng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
	b=nWlNOP5TUNRWRKGe7GL5UVoJ6IW4CRyA+3+JxaaL15aY43d3WqEqquE84uI2JEBCwyMr
	 arsF2Np89YHkggfnRyBiLdtKwXlgL6Hf1T4AkzGwb8Qlzsta2onuQgJmxI4E4c1vpX2IN
	 m38PGvRN4WZyW2SrybQBvKIp9OY5A0Wx1T5IsiXaT1IMTKV0JRdEpKAXhN7d8/QVcMoy+
	 fbnFrtKAsQ8WaYY2zOzg+WuYcx8rlSBz6FRNCBJIqX4bBnSGrTK+rsjTcl8+W7vVvXzD7
	 Yy3io4naGL9sPZV2l4uPhhJ73I7+TzQxuWp1tG+blolbfUPI9W7FvcbQuAFJl73J+YA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OzGDEnyE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192E6606A6B1
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 00:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 192E6606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OzGDEnyE
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-53664b4860bso133446111cf.1
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 16:47:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796172462; cv=none;
        d=google.com; s=arc-20260327;
        b=dmhMVq7iojFb/0hl1bGhbDTr3j/uKHETmKVkUKr8UqahfrVGmkoatgsSnDFTwnDVQS
         QrZPJIP9TJJ+lZZVrZO8za/gG9SEswUCFG19mS+tHaoHQn9mi38kUw8wHOTwyBz/5+Oe
         I0pZ2etlbopbi6u9OzrpDvMlhvx3h6ZAP2CGoEcQe/lULEF4FR1vepPWa5y5CONJG8Iu
         ECnMUVVMH++0yKsSOFfmduwc8Whjr9P8sjhaM0o+BAyRJCPmnLMLRrByGjTApcmbQ6wR
         klRm3vNF7CCwk2VFlwmc5OvEviqhCZ0MWYsPZAn90agTdLuys42rOCKfn+M9A004XNVS
         d0IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
        fh=1lwljIjzxvcADsypKgAnWN11zZ8FEwgk4PvDv6RpWYk=;
        b=c8GlLMrnKa6DATjlITymxXB9Xq4+VWRay103I5wv3Q7lgLHoF0pKmxQ1DAa6TUAsBX
         CLcDBEsxcmn8fFzbv88NKd4Z0XXlVs1xj6HpDqoB1rDp2XeUDYQpMqUhmHm3OXK7MISI
         Slr9f2v6M5p6satgUFg1utGPLON2JxK6eyVTCOltRL9d8XlwaBreDd8gHN3lxVibySuy
         fyno6+2rY5WNnrf9AJFt9PjM05G+aY+rfuMOo7Vb4i1zXphUcsuMoeeLg/Fskc55JsLK
         jcjXrBedRO53xSj9rquHeNw8wSJjRK2UAEMvO626GIRgS+fvfBVkZ54kBxU56C/dlZvX
         aZBw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796172462; x=1796777262; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
        b=OzGDEnyEppLLtOuixFkMl9oin+CMzdsBO4VwyA+n6CN8GDjpi80qCHgY6v+tp+41UO
         Xa8x1nKVM9bgBDvuDrhGLo9e2cKX9ygQYOawcwjbODhHcs5CFa81M1rkPfJG6kKfy11e
         I+LWlh3RnXRapziA7jZF2Rxb59UXIbcBpf+bDT5ZgX20GVub2MQK99guyCdSJwT9pwmC
         jMct5edikys2z3XlCpQjugKZF4TW4ENVvocvZxoY3dnJRCiCqvOO3kn9uTiEDixAuIOi
         vujAndWEGq1zUS1WAMJ9RkK3D3kI4js/7mbs/F/fDfvXy8ej4uxG7/Mf1nig7B/zzNds
         bOsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172462; x=1796777262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
        b=yMwW8o/6i94UhGcXznnSu+SM4Ryn4mVqAGKAJOOAn9W4m+G4HYjHJXOnnE3QqtsH2O
         RI5u9VheoGI3MH7O+Q1VbdX0eEiRn0m/lkpMYeMuNsb82Vl+vdfiGnfpbQbgQ6GDRZ4s
         iaKxl4p2nEakecUPj2fBoNevOU3V8xB1imDgNhiC3zcRoXh+xkhLb1DIDRIBoCEsm3Kp
         +JS3ryo/T04QPV4QiILFI118yQT2ASPrjLYjQqjG7fsMnlW2j54VvSQk3SjlzG34mpd1
         sNd8Ri/5yG9CjM8AOGxxx8iwflWlRcT8POkLyINads6UwXJE29ZJBRDnk6cYtnBy97Ql
         lZ8Q==
X-Forwarded-Encrypted: i=1; AL+hErHo1Owz4ARvomeF1jjMSlPbDsTMN5Rbfa4KCe9Tg9mdL7NfExuF677RQvWsXFxMwxGahMapfQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/QFbcFo+T75izSqBOS+R+0XABnuAwRI0HLDBuqaJ9TmyijYSQ3
	oLqgesZLVX6dm7uu29lTQ4KsngqO/OV6lRxCr2CtnCsyKCBCJny5BBloiRfVwWNmPtDrrnd3nIS
	KqMw8WrqanwR8OGFfdfYaq8kopsp98ZI=
X-Gm-Gg: AZFdTZcC8oLtitbwjjymGXUGamVUFQf+B+odkf61I9D2hRrLLPbxPf8iypI537F48Nn
	jL5TcPkv48iAUJ9EByZQOockEQ0I6bsrdL+t1PCVT28Ys0VughgEzAbjt/l/NTbqp3jC0c6WbqT
	0T5pD0uN5hQOn0i10LykE2WQ+7MIHSDRxm+y83lTn66AjWHw3rcc2Vzgx4788gLTOL+PUINtd/G
	2clPFRqDiaqfm/lokGeCWoT2+D6jPbQbcn7SI+oglrKm0NMGu5KBH2AC7B+suYUZlIfZ3bhBum8
	IxIqfDijBwswKK1sWeGKnSPuNTPqbfF8lLUxVPPHk+v1f5QL5Qr2bmB92/TRCtkEJbZYNvCrjSU
	mDQ7VdrE4hPd4XOHwLaSf3a6v0bZMYcEWWV5RydJ2o3Zq7c9GlR5IQ3+mhfQRu4vEqSfjyVG738
	yN3JYoZTcI3ZqywoDluiy09w==
X-Received: by 2002:ac8:6906:0:b0:551:53f5:7e4f with SMTP id
 d75a77b69052e-55d76a269eamr645222151cf.22.1796172462067; Tue, 01 Dec 2026
 16:47:42 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <awT8prWsj11TBdmP@nvdebian.thelocal> <63eb7b6e-e0a8-4443-a434-0301ed59beae@amd.com>
 <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com> <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com> <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal> <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal> <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
In-Reply-To: <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
From: Dave Airlie <airlied@gmail.com>
Date: Wed, 2 Dec 2026 10:47:28 +1000
X-Gm-Features: Aa3M54qmUPEoBGH-IsZUx4oBESfv_rPJJ2QJl1jfdsOqORh1OzgdLVC_fx7cFcA
Message-ID: <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Alistair Popple <apopple@nvidia.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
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
Content-Transfer-Encoding: quoted-printable

On Tue, 1 Dec 2026 at 23:25, Christian K=C3=B6nig <christian.koenig@amd.com=
> wrote:
>
> On 12/1/26 10:33, Alistair Popple wrote:
> > On 2026-12-01 at 19:11 +1100, Christian K=C3=B6nig <christian.koenig@am=
d.com> wrote...
> >> On 12/1/26 08:13, Alistair Popple wrote:
> >>> On 2026-12-01 at 15:05 +1100, Dave Airlie <airlied@gmail.com> wrote..=
.
> >>>>> The problem is I can't figure out how to build that low level API.
> >>
> >> Seconded.
> >>
> >> I can give you quite a bunch of requirements based on what the high le=
vel DMA-buf API and uAPI has on functionality and based on what I have seen=
 on use cases in the wild.
> >
> > I think a bunch of requirements would be helpful, because they've kind =
of been
> > scattered across threads at this point and I concluded it was kind of i=
mpossible
> > to build given the constraints.
> >
> > In particular the one thing that PCIe P2P, IOMMUFD, KVM, etc. all need =
is the
> > physical address. That is the vendor agnostic thing below but providing=
 that has
> > been consistently NACKed and I can't see how you can make any low level=
 API work
> > without having the physical address.
>
> Yeah good point, let's start with that one. There are multiple problems w=
ith using physical addresses.
>
> First of all a physical address is only what the CPU can see, but there a=
re a lot of use cases where you need to access resources the CPU can't reac=
h. For example hidden device memory or even system memory where the CPU int=
entionally has no address for because of digital rights management reasons =
etc... Taking a look at all the use cases I have seen I would say that DMA-=
buf actually contains more non CPU accessible resources than CPU accessible=
 ones.
>
> Then especially for PCI a physical address is only halve the information =
you need. The importer can also need additional info to stitch together the=
 TLP, like SH, snooping bit, atomic access ops etc....
>
> Then there is the reason that we have seen a tremendous amount of cases w=
here importers abused the physical address and/or struct page pointer which=
 was unfortunately accessible through the SGT. To be honest I can't count t=
he number of CVE entries given to such bugs.
>
> There are some use cases for KVM for example which need physical addresse=
s, but to be honest they look like corner cases.
>
> Ideally even the exporter shouldn't work with physically addresses I thin=
k. For example even when you have a PCI P2P API which fills in your mapping=
 it should work with PCI BAR, offset and length and and not a physical addr=
ess into the BAR.
>
> > I know in the past you've suggested passing all the importer context th=
rough to
> > the exporter, but that is also a complete non-starter. It lets arbitrar=
y drivers
> > implement the mapping wrong and likely get all the life-times, which be=
long to
> > the importer, wrong. So until we can solve that I'm not really seeing m=
uch of
> > way forward here.
>
> WOW, wait a second. With the exception of the old interface which pins th=
ings down the lifetime of the mapping belongs to the exporter and not the i=
mporter!

I think this is clearly where the divide is. I'm with Christian here,
the exporter allocate the resource, then it owns the lifetime of the
resource. In order for it to have complete ownership of the lifetime
of the resource it needs the ability to remove the resource from other
users (i.e. importers). If the exporter wasn't to free some pages, it
should have all the information necessary to do so but traversing a
list of places the object has been imported and a method to forcible
unlink it from that side.

This directly conflicts with Jason's idea that I'm not giving
exporters the importers iommu_domain. I think we have to break this
deadlock to move forward.

I think I'm still with Christian though. I think you need to export a
"dma-buf" with a list of supported both platform and device specific
types that it can be imported into.

Then the importer has to give the exporter the "dma-buf", the type of
import and a set of meta-data about the type so the exporter can
create the mapping and track it, so it can clean it up later no matter
what the importer does. The exporter owns the lifetime of the object
and all things created from it. The exporter then gives back to the
importer a result of per-type meta-data.

for dma-buf the import meta-data is the struct device, the output
meta-data is a mapped sg for  that device.
for PCI P2P, import meta-data might be just the PCI address of the
importer, snooping, atomic access?, maybe we validate it can be
reached, but then we return PCI BAR + offset/length lists.
for iommufd, import meta-data is the iommu_domain, the exporter maps,
and hands back the correct table of addresses
for UALINK, import meta-data is some ualink handle, and the result is
some other ualink handle.

The common theme being the exporter has enough information to always
be able to clean up anything it exported.

If neither side gives on this I think it will continue to be stuck.

Dave.
