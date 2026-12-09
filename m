Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806587;
	b=1sckfIkzQNpD1KAJaYK2AXb07g8U48aHxA1nfAkOyr+JVKeb8sAt4sL4zy6tDz7eM0rK
	 4hf7lb2jCAwFHuV96+wTsQYQy/STcW4mjKiGrgDqM96A4wcw2l4Jy+V4Qq3NygKX0/Qmc
	 aPq1r9DM30FJCmaS0aDsFmUc11GftptwS4bHMWlbN6Jtp5535uJDby49pHqSQtGsDjjXC
	 HLLiyFnVG7ozEyQaHtL8h1fb7vRibYdsWjPT2EqnDfbn8xM+TqN11CKo95tLmwnpDmhXY
	 dc2hrX+6WcMpxPBZGnhaV0+aUJVuYv/Z6gCJdFghQmXwFNRnkgYmokt6U72LZD92mLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806587;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=E2MFn4TzrQuxzWQzlO0/77U7XvPR0mCxv0VMLvSZFmI=;
	b=dQ5FhOHSDn1UvSENnbHPYWpkdAVx/Z8duG1j906e28YA0NIb8e8gN8LuHzl/BYFmxBzu
	 6eCMg/dUU2mhaT/RFYIguDWdqlkDNZ+538pzGGjjSXA+cCW1/9PmX4WEZkp9J7Ia/1Wnf
	 mgPPa6aEED6dAB9AGpfU65vLu29dT/AZjxlWoMtnkCQ1LEuy4OtozKohT288nnTB9NVxI
	 fjnDHnEwTdUKT9MJ5muWQOGgiKMKKM9Omk32ipWVjM41PgkNQ0dcTDUuTE2eggk6lHicl
	 31wmhykhiGgPSjMeTYgZXTIWsRMHh/FOS34reJ5ikaUIzbKLksOQvAQtHkzdAUnTs2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=fmEDba6E;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5821E606A335
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 08:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5821E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=fmEDba6E
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261209085624euoutp02ef21442f9bf1e8dda262f4860456fa27~vihGMMPNf0853308533euoutp02q
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 08:56:24 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261209085624euoutp02ef21442f9bf1e8dda262f4860456fa27~vihGMMPNf0853308533euoutp02q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796806584;
	bh=E2MFn4TzrQuxzWQzlO0/77U7XvPR0mCxv0VMLvSZFmI=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=fmEDba6EV96PX6zrL2RiC7xxNHDu9jBHH2NyQQoDgS/75s4AtmnB+EzoIxAI9dIEP
	 V4o80/0e2pBKiqU0svAu4Doy6L3KtGqVHAW0yJlLg3dYNdf9T3pQTIGI45ccR6Sv+w
	 s6Q80D9TuqQmPJ59+RfAJnVWgsZgjvfyvDgks5Sc=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261209085620eucas1p1206e25a6d333a064cbd37567f5f2d5c7~vihCwwvXL3234732347eucas1p1s;
	Wed,  9 Dec 2026 08:56:20 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261209085620eusmtip1a3d82e0de04e2c2356154660e87d884c~vihClT55s1930619306eusmtip1N;
	Wed,  9 Dec 2026 08:56:20 +0000 (GMT)
Message-ID: <61285e70-7160-4902-a54f-b77f2aa8a618@samsung.com>
Date: Wed, 9 Dec 2026 09:56:19 +0100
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
Subject: Re: [PATCH] dma-contiguous: reject missing and empty CMA cmdline
 parameter values
To: Robin Murphy <robin.murphy@arm.com>, "open list:DMA MAPPING HELPERS"
	<iommu@lists.linux.dev>
Cc: Yajun Deng <yajun.deng@linux.dev>
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <21fc9b85-616c-498a-b8ba-19ed8e383e95@arm.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261209085620eucas1p1206e25a6d333a064cbd37567f5f2d5c7
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261207082018eucas1p1c13bd45fc817a2e67cd56979be01d921
X-EPHeader: CA
X-CMS-RootMailID: 20261207082018eucas1p1c13bd45fc817a2e67cd56979be01d921
References: <CGME20261207082018eucas1p1c13bd45fc817a2e67cd56979be01d921@eucas1p1.samsung.com>
	<20261207082006.2889138-1-m.szyprowski@samsung.com>
	<21fc9b85-616c-498a-b8ba-19ed8e383e95@arm.com>

On 08.12.2026 13:26, Robin Murphy wrote:
> On 2026-12-07 8:20 am, Marek Szyprowski wrote:
>> The early parameter parser passes NULL to callbacks when a command-line
>> parameter has no equals sign. Passing numa_cma or cma_pernuma without a
>> value therefore causes a NULL pointer dereference during early boot.
>>
>> Reject both missing and empty values for all three CMA related
>> parameters before parsing them. Also rely on the early parameter
>> parser's malformed option warning instead of printing a second message
>> for the 'cma' parameter.
>
> I suppose we could allow bare "cma_pernuma" to mean "whatever the current default CMA area size is, make that per-node", but then again if nobody's asking for it, meh.
>
> Reviewed-by: Robin Murphy <robin.murphy@arm.com>
>
Applied to dma-mapping-for-next.

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

