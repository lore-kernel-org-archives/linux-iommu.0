Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499159;
	b=gkCbKOoBSggNR0jcZO9sjdlRyChxVJwh2xTFJ2qXZAIuP7o83XNDfOQFnBtym4oAMv/w
	 SMQsCYlycKvGVWzjt6irPHD5AnlC5OyTihrV0U4gougzx8PVxzQaZ2Vd7pRvA7QKdSqqs
	 26ztNWWOoCBG7EHfuPoYxVZAZWFok4JQDBEYVm0p6fT/yHHmIKZnLrtTeuw3iH/+1g05N
	 1cCw08NBoO0PUh2cEVX7TnaE+RzYv3VS4jgbbXziDyMLgkUPzHTE+YAhqDgz1/RkqpjIS
	 H1RSHN2LFLfQZjozsgqiR8dp0L3L1wqR2mu5zZgAxraWIaeSgf57aGqPA+YjYygkRkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499159;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=BqmGpF+RvjyALykioNcrpAdq6su1lB6zSxPFRxwkTbw=;
	b=KTI9QFXl88pklGzf8eMscXAPNvrxbHmIPazG0jt7Z35G64STTvP4cE6FI6jmoGHNLCZP
	 KmVvAKGK5C33NQSgQGTTn+V26RSCFvQS2c5AsasKoQIX5mA/HMoOofTZQhk1anzDu972/
	 kfUwMuPSF3jPYh33c68nevct/1LrZbmGtKDqsC+36FlGGoI4M4fKLU1gjq+Lj9495YT6h
	 j5oOAA96wvxUYGcKHzs1QIp9xOtsHwxi9Nqyxx+UPJ1z47TpyR6Qyz6kPtVmnHvT1knlv
	 jpRary3GSYfhzoZ99AEM94xgHIk+P1QeCiQzrq5I+Hw02CtHby/NwIEW90ZXRRT7F3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=pWGOtRcP;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E599606A31D
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 09:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E599606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=pWGOtRcP
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261217091910euoutp023fd30f0a542e61eeb279f50118316a3b~x--QVG0TY2298522985euoutp024
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 09:19:10 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261217091910euoutp023fd30f0a542e61eeb279f50118316a3b~x--QVG0TY2298522985euoutp024
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797499150;
	bh=BqmGpF+RvjyALykioNcrpAdq6su1lB6zSxPFRxwkTbw=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=pWGOtRcPrXxu9VdAWrxEwoeE0magt4CErgV3jCYv1sxWoiQwfGiMdkaqusweErVPf
	 q/kUX1jN7yEy6Ai8RmSW1P5K1f4tD4qB8D4fLtmSNHjQQYqKIjgPr5bvxF3JvR3W7k
	 L6BpblBmY24fSlSZp45AQ/taalJ+V8TV3KeSjNmA=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261217091909eucas1p1e9e587097494d7db256ea2858e2cc675~x--P6OPzg2946929469eucas1p1J;
	Thu, 17 Dec 2026 09:19:09 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261217091908eusmtip2955732435a26a5cfb1f35bc957a33273~x--OupLAt1460414604eusmtip2c;
	Thu, 17 Dec 2026 09:19:08 +0000 (GMT)
Message-ID: <706a8e72-39cc-435d-a5a9-0a69e886ca48@samsung.com>
Date: Thu, 17 Dec 2026 10:19:08 +0100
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
Subject: Re: [RFC PATCH 0/2] s5p-mfc: Firmware IOVA window with IOMMU-DMA on
 arm64
To: Paul Menzel <pmenzel@molgen.mpg.de>, Robin Murphy
	<robin.murphy@arm.com>, Jason Gunthorpe <jgg@nvidia.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, Christoph
	Hellwig <hch@lst.de>, Krzysztof Kozlowski <krzk@kernel.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Hans
	Verkuil <hverkuil@kernel.org>, Thierry Reding <thierry.reding@kernel.org>,
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Ajay
	Kumar <ajaykumar.rs1989@gmail.com>, iommu@lists.linux.dev,
	linux-media@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <cover.1797370235.git.pmenzel@molgen.mpg.de>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217091909eucas1p1e9e587097494d7db256ea2858e2cc675
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261215224227eucas1p1b6aeffe2de3ec393d574923db2246bfe
X-EPHeader: CA
X-CMS-RootMailID: 20261215224227eucas1p1b6aeffe2de3ec393d574923db2246bfe
References: <CGME20261215224227eucas1p1b6aeffe2de3ec393d574923db2246bfe@eucas1p1.samsung.com>
	<cover.1797370235.git.pmenzel@molgen.mpg.de>

On 15.12.2026 23:41, Paul Menzel wrote:
> Dear Robin, dear Marek,
>
>
> In 2022 the DMA_ATTR_LOW_ADDRESS series for s5p-mfc ended with Robin’s
> point that a driver with such constraints should not rely on the order
> of a generic allocator, and Marek’s question whether drivers could mark
> parts of their IOVA space as reserved [1]. I ran into the same
> constraint while porting the MFC v11 of the Exynos7885 (Samsung Galaxy
> Tab A 10.1, SM-T510) to mainline. This RFC proposes using the
> iommu-addresses property of reserved-memory nodes for it, and I would
> like to know whether you would accept this direction.
>
> What I measured with the vendor firmware (MFC v11.2, 2019-02-08):
>
> 1.  The firmware rejects buffers below its base address. With IOMMU-DMA
>     the firmware block, the first allocation of the device, gets the
>     highest IOVA, and parsing the first header fails with error 0x37
>     (the firmware image contains the string "Illegal address").
>
> 2.  Allocating the firmware block with a small coherent DMA mask puts it
>     at the bottom, but the allocator continues downwards from there, so
>     the next buffer lands right below it (block at 0x04000000, buffer at
>     0x03e00000, error 0x37 again).
>
> 3.  The firmware also rejects buffers far above its base (block at
>     0x00800000, buffer at 0xffe00000). The vendor kernel gives the MFC
>     the window 0x10000000-0x7fffffff (dma-window = <0x10000000
>     0x70000000>) with the firmware at its bottom.
>
> The two patches:
>
> -   Patch 1: s5p-mfc looks up its reserved regions with
>     iommu_get_resv_regions(), takes the end of the reservation starting
>     at IOVA 0, and allocates the firmware block with the coherent DMA
>     mask set to base + size - 1 for that one allocation, so it can only
>     land at the base. Without such a reservation nothing changes.
>
> -   Patch 2: exynos7885.dtsi reserves the IOVAs outside the window for
>     the MFC:
>
>         mfc_iova: mfc-iova {
>                 iommu-addresses = <&mfc 0x0 0x10000000>,
>                                   <&mfc 0x80000000 0x80000000>;
>         };
>
> With both, the firmware block is at 0x10000000, all buffers are below
> 0x80000000, and H.264, HEVC, VP8 and VP9 decode bit-exact with ffmpeg’s
> software decoders.
>
> So nothing depends on the allocation order any more, only on the
> reservation and on the mask being honoured. Questions:
>
> 1.  Is describing the window in the device tree like this acceptable,
>     or is it policy rather than hardware description? The limits come
>     from the firmware, not from the bus.
>
> 2.  Is lowering the coherent DMA mask for one allocation acceptable, or
>     would you prefer another way to get the firmware block to a given
>     IOVA, for example an IOMMU_RESV_DIRECT region with reg and
>     iommu-addresses, which costs a fixed carve-out of physical memory?
This is exactly the issue I've pointed in this thread:
https://lore.kernel.org/all/874f643c-7958-4685-9b27-f185e976bc13@samsung.com/

IMHO this is a driver/firmware design detail, not a strict hardware limitation,
thus I'm not really keen on exposing those arbitrary IOVA values in device-tree
and, like Robin already pointed long time ago, hacking the DMA mask to force
allocations in given IOVA range. It would be much clearer if DMA-IOMMU would
provide an API to mark some DMA ranges as reserved (for whatever reasons) to
let driver shape the IOVA layout according to its preference.

I've already tried other workarounds while trying to get ARM 32bit and legacy
Exynos multimedia drivers working with generic DMA-IOMMU glue long time ago:
https://lore.kernel.org/all/20200925141218.13550-1-m.szyprowski@samsung.com/


> 3.  Marek, the Exynos5433 (MFC v8) also runs with IOMMU-DMA on arm64.
>     Does s5p-mfc work there today? If not, the same reservation in
>     exynos5433.dtsi might be needed.
Fortunately the MFC v8 uses absolute addressing and works fine with any ordering
of firmware and video buffers in the IOVA space, but older MFC variants required
the firmware to be allocated below the video buffers (like v11 according to Your
research).


> The patches apply on top of the Exynos7885 MFC support (clocks, power
> domain, MFC v11 variant, device tree node), which I have not posted
> yet; I will post everything as one series after your feedback.
>
> Tool use: I used an LLM, Claude Code (claude-opus-5-5), in a long
> interactive session asking it to port the MFC to the SM-T510. It
> compared the vendor driver, wrote the code and the commit messages, ran
> the test kernels on the device and analysed the logs. I reviewed the
> result.
>
> [1]: https://lore.kernel.org/all/27b927de-4523-1327-b850-aa389c8c8638@samsung.com/
>
>
> Kind regards,
>
> Paul
>
> Paul Menzel (2):
>   media: s5p-mfc: Put the firmware right above the reserved IOVAs
>   arm64: dts: exynos: exynos7885: Reserve the IOVAs outside the MFC
>     window
>
>  arch/arm64/boot/dts/exynos/exynos7885.dtsi    | 17 ++++++++
>  .../media/platform/samsung/s5p-mfc/s5p_mfc.c  | 39 +++++++++++++++++++
>  2 files changed, 56 insertions(+)
>
Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

