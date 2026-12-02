Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224584;
	b=FPtMtmVhpockRd+IYngfelL905CtOA+myCcmI6pDwC4LUtO+1xsE617/iWJWqCnlbYz1
	 24Q7RR0sS5/RguXWZ6qM45Z5LQp0wVy4Y3IT2ysrKW+dud4XIxjj/sR1sVbCkk2Yv4H69
	 8dPtuOqbWCMSnLgzhYTadebAPAAcnN5QmbClsuuudRJO0EFfs/QUAkkqzaO2ushka/MTn
	 0MiMW0aP2v7usm+1LVNGJVQva49dCxIygNmQ6yD66b3VNDHrWMYWMXrLMQGU9zPLGfjlN
	 be1PDi50BGQl+hAuhMf+XATVVegz9+zDs/tsYf5/5bcvMODuwnMJjFtnwiQk1W0SVig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224584;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=yBCtVYIJQISW7YhqGBT5swU4Wo/M5GVpktzOchstFC0=;
	b=3BjF4VE3Fo7QKy7m6PoqlcBkX1nqqsDIV5d5yRISyA1wG/gqLPgdVE94SkTNF+WZYebo
	 7tLrOR5wzSJWxx5L9VCDsLUSOGYNhKZ9Zs7xYIV0HGKeFt8mHm8YrFv7ybQtDHCKN1+yr
	 QtJz0j6f3ajuipqRSFrfIrhP2WKn9tmuPPTPKipyTFoulJldOXiopKmGTSDn6HvbAhuG3
	 EBIxKbEgKP2UoD6NimZ3F//Nt/XDywqcib3nL6bni5PPC8Kgcca3+oBU6Qyev7ohw6VPp
	 9JytceVvp+kOpShkbowNXyDbpK5bXObmyeV0SvtVX3yLfs7hv+9sYqM9sFutHGvhsMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="W+OzmS/C";
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B54606A325
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 15:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B54606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=W+OzmS/C
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261202151620euoutp01586bfd6a8ebde627e958577b13c4dc65~teL1HabBl3079030790euoutp01C
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 15:16:20 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261202151620euoutp01586bfd6a8ebde627e958577b13c4dc65~teL1HabBl3079030790euoutp01C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796224580;
	bh=yBCtVYIJQISW7YhqGBT5swU4Wo/M5GVpktzOchstFC0=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=W+OzmS/CZcVF0yQ1qsotaGMq0S5RRA9/fnzc1+picmC0qfpVcmpULdTDozOZrKQCC
	 iFiQ9ENsyjuXlbq9v5PA2Jm0T4vWh5/Qi6jwYymyzU+WmQSzJTntOwLKf1+AVXlQQG
	 9aASE312qfvSEk0g1e4ysnWnympV7Z310dMyrijM=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202151620eucas1p2f73d141154163ce115e0623c8e7c8b8a~teL0ubY5U1981919819eucas1p2t;
	Wed,  2 Dec 2026 15:16:20 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261202151619eusmtip175497445bdbc009fca91b15a7c877d8c~teLziXwHJ3171231712eusmtip1M;
	Wed,  2 Dec 2026 15:16:18 +0000 (GMT)
Message-ID: <e656d896-e59f-4f49-a7a7-91e702d77e88@samsung.com>
Date: Wed, 2 Dec 2026 16:16:18 +0100
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 1/4] media: venus: use dma_iova_size() to check the
 reserved IOVA size
To: Jason Gunthorpe <jgg@nvidia.com>, Bryan O'Donoghue <bod@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, iommu@lists.linux.dev,
	linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org, Robin Murphy
	<robin.murphy@arm.com>, Joerg Roedel <joro@8bytes.org>, Will Deacon
	<will@kernel.org>, Leon Romanovsky <leon@kernel.org>, Sibi Sankar
	<sibi.sankar@oss.qualcomm.com>, Honglei Huang <honghuan@amd.com>,
	prakash.gupta@oss.qualcomm.com, Alex Williamson <alex@shazbot.org>, Dikshita
	Agarwal <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar
	<abhinav.kumar@linux.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, Hans
	Verkuil <hverkuil+cisco@kernel.org>, stable@vger.kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261130195457.GW114472@nvidia.com>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261202151620eucas1p2f73d141154163ce115e0623c8e7c8b8a
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261127115859eucas1p1ae20b01eec39080daf19dbd71aba10e9
X-EPHeader: CA
X-CMS-RootMailID: 20261127115859eucas1p1ae20b01eec39080daf19dbd71aba10e9
References: <20261127115849.2780625-1-m.szyprowski@samsung.com>
	<CGME20261127115859eucas1p1ae20b01eec39080daf19dbd71aba10e9@eucas1p1.samsung.com>
	<20261127115849.2780625-2-m.szyprowski@samsung.com>
	<nohVXMHveO5nQuD8sOn0QoENkIUC-GQzMCh8HTX6v2eezbtW6OM5gX5JwJ7_MSwfWj3bC4Zmfz1CrxTDKJeFGg==@protonmail.internalid>
	<20261127142912.GK114472@nvidia.com>
	<dcc8689e-41bc-4a18-87fc-2fa76e11eab1@kernel.org>
	<20261127172626.GQ114472@nvidia.com>
	<jk8KC4TbYLfUJ3WnOhkB8TdJYegz6BL9hXHNDJ-BDxox8Z7CgeESIHpc_5o0pQXOtc1k7LyPXk0xM2kNM9YcrA==@protonmail.internalid>
	<0b76ccad-877d-41b9-a7a6-02266a7bfd56@oss.qualcomm.com>
	<21a54a2a-9df8-49c7-a7a2-e0cadd075270@kernel.org>
	<20261130195457.GW114472@nvidia.com>

On 30.11.2026 20:54, Jason Gunthorpe wrote:
> On Mon, Nov 30, 2026 at 01:10:03AM +0000, Bryan O'Donoghue wrote:
>
>> The other direction is to have venus and iris register their own IOMMU
>> domain and then the address allocator they will provide places the floor at
>> 600MB for the SID.
>>
>> Jason, do you think this is the right approach ?
> There is yet another thread about this too, and you shouldn't this
> because you loose the DMA API and all the cache flushing it gives.
>
> I suggested that people who want this should follow the old design of
> PASID to get a dummy struct device just for the DMA API to use with
> its own private iommu domain.
>
> However, that still leaves us with the issue here that the DMA API is
> not aware of the weird HW limitation.
>
>> drivers/media/platform/nvidia/tegra-vde/
>>
>>         vde->domain = iommu_paging_domain_alloc(dev);
>>         if (IS_ERR(vde->domain)) {
>>                 err = PTR_ERR(vde->domain);
>>                 vde->domain = NULL;
>>                 goto put_group;
>>         }
>>
>>         err = iova_cache_get();
>>         if (err)
>>                 goto free_domain;
>>
>>         order = __ffs(vde->domain->pgsize_bitmap);
>>         init_iova_domain(&vde->iova, 1UL << order, 0);
>>
>>         err = iommu_attach_group(vde->domain, vde->group);
>>         if (err)
>>                 goto put_iova;
>>
>>         /*
>>          * We're using some static addresses that are not accessible by VDE
>>          * to trap invalid memory accesses.
>>          */
>>         shift = iova_shift(&vde->iova);
>>         iova = reserve_iova(&vde->iova, 0x60000000 >> shift,
>>                             0x70000000 >> shift);
> Is this HW or software that is motivating this carve out? I was never
> clear on that..
If I got it right, the addresses below 600M have special meaning for the hw,
so it is the driver role to avoid putting generic buffers there. IMHO it is
not strictly a HW limitation and I'm not sure if the early mentioned
device-tree based approach is the right way of solving this.


Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

