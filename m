Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300265;
	b=XhyudJVEu8XbCs5jhil/66BuS1nr6KoGKwrTr6gHTF/zPqb84zqHKrKYwLiyYiyywWXY
	 Yu6qI53i3Mxc+mTa86/dS+Kp/hK7IjoVMrReBM6j7E5PPsVsDCE4f6OdnlFwvrPdW90l3
	 HGQVjqzoNvOiQ31BgTzv66BJMSBk7pzZj7viDO251rQyegbZZhqp2wMbbjjHGJQ4qev3R
	 fGRAabxckCRTu1nsQR25cXve1xTc/5mUndnT0/TNYWvX0yrtsyIM9YdV14sQv0t/sQhuJ
	 oSgxzT4UuqvqOXY46R6WsGUogSz1lvyFZApok3BDXkT/AQZQBZui6mXHsrVzu4GxEEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300265;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=LQrXc3LIvtY2ZLWnR16mUyHmdlscY8IcyrXSJM6ZBOY=;
	b=UmRYHY4Whni8StlipjtnMtHw4YAAkuNkNI2eZGk0XXT/94u3aZH/4aZHx3FhWUrcNL0I
	 fUCjLwttz54CAw0LpXQ4X7CSVeV0J4tm2xij2NkBWDixd3rhj7AMyGDPfI3PSTdtoyZNW
	 0bk8EDLb+X1y2Rg/TnTmNBe2WoPhsmD46QcIM1/jbhTWlXPR9WvjqdzIaoY8V0Oyt2Fzb
	 qrFmzX1vP/tt8nMQHkNUcFtSY9MFr8n64dzf8Reodh1aQ9+4K89Cqm+7sCNpht+fZREap
	 V1K6CuxyO3oRoburgW8vCM4PlCsxwBL26FaAkI/BkpOfRY0s7aUX1o6sbUeihX8N9OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Lupickho;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBC9606A69E
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 12:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCBC9606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Lupickho
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261203121735euoutp02ffd857fe8666bf80f29deae88bd58394~tvZDMdwKE1879718797euoutp028
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 12:17:35 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261203121735euoutp02ffd857fe8666bf80f29deae88bd58394~tvZDMdwKE1879718797euoutp028
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796300256;
	bh=LQrXc3LIvtY2ZLWnR16mUyHmdlscY8IcyrXSJM6ZBOY=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=LupickhorJUMpmygOli536LYFX5gbN07dFrQ0EvEkzPxzy0wJpxjorxQ9va0bfCKf
	 6cc/+CpS09ptpq0MQJ42LSTwLtmPD2P5d24m6qL875HWr3hBHM3Hm1+cmI9STC+2A/
	 gR0CZryDSgtiiYXx0GhHW/3QKuk+FWVMjV94LpIY=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261203121735eucas1p1a13ee6a4ae29e6b858121e68631246d5~tvZC4yGIW1389413894eucas1p1X;
	Thu,  3 Dec 2026 12:17:35 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203121734eusmtip1433525f664582e1d6153e96e65a3ff3f~tvZB1rvyA2496724967eusmtip1D;
	Thu,  3 Dec 2026 12:17:34 +0000 (GMT)
Message-ID: <778b6afe-b25e-4906-bf4d-c6cead3bddd3@samsung.com>
Date: Thu, 3 Dec 2026 13:17:34 +0100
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
Subject: Re: [PATCH 0/3] dma-debug: skip irrelevant buckets for partial
 syncs
To: Juanlu Herrero <juanlu@fastmail.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Jakub
	Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Shuah Khan
	<shuah@kernel.org>, Robin Murphy <robin.murphy@arm.com>, Eric Dumazet
	<edumazet@kernel.org>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261110-zcrx-dma-debug-registration-v1-0-48743ea61631@fastmail.com>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261203121735eucas1p1a13ee6a4ae29e6b858121e68631246d5
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261110213736eucas1p1eab83ca5602049b731a5e4937b7d8c4f
X-EPHeader: CA
X-CMS-RootMailID: 20261110213736eucas1p1eab83ca5602049b731a5e4937b7d8c4f
References: <CGME20261110213736eucas1p1eab83ca5602049b731a5e4937b7d8c4f@eucas1p1.samsung.com>
	<20261110-zcrx-dma-debug-registration-v1-0-48743ea61631@fastmail.com>

On 10.11.2026 22:36, Juanlu Herrero wrote:
> Make the ZCRX area size configurable, skip DMA debug buckets that cannot
> contain a partial sync, and add KUnit coverage for bucket bounds.
>
> Earlier Fastio ZCRX registration means with DMA debug enabled:
>
>   driver   pages    before     after      time saved
>   mlx5      65536   4.720 s    0.942 s     3.778 s
>   bnxt_en  131072  10.658 s    0.556 s    10.102 s
>
> These runs used an earlier patch revision and workload. Later
> SG-controlled CX7 runs showed no overall registration gain.
>
> Validation: KUnit with KASAN/lockdep, W=1 build and checkpatch passed.
>
> Codex assisted with implementation, review and validation.
>
> Signed-off-by: Juanlu Herrero <juanlu@fastmail.com>


It took me a while to understand this optimization and indeed it looks
correct. I would like to take the whole patchset to dma-mapping-for-next.
Any objections about taking also the first patch via my tree?

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

