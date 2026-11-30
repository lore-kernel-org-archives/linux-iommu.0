Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033150;
	b=muVzjsm6AibNOIVTmKm+u4z+gS5Om7enRRRej026HeXzyClokRoJgiQagOefiRTjf+Qk
	 OdVSJ8o68P5doT9TBJpwtVdPzTQKWBlMuyIAnre/+g4Yi+VK2JYfLyWJ8E9A+W2EBwsXG
	 9Sgfsw6x6dx0NDNv7MgmBFKTBNpxavkr2GghyBc4Dt63ZKJLJsCWgYwlBZ/740vdeFufY
	 1LWlyqtuJ/yN5pr3/AA/Jugsj6sw1kLDrVd4zmENHFx2zENoKo8QQZYMtZ/MJmwgLy85t
	 F13CiLQSt2Ay/x3hBB81qSMgurdHw0l8Oxvrptk0IIWgXjTIwV/ypdQp1IE0FrtxlEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033150;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=D86a3OME4RPoFf/qaeeZpQ/oxF5CqHbtaQhmca9HSkaRawjk4RcYlYRK0pBmEIrRD68D
	 PPy0N4IDQ3BKFAVGQJic9TZqJae1kwp1dz4h1CnvJMXFl9oBCUHRIVhRqXpXQ6viDGjcc
	 iK3RFApgostFkanD34USm/e2/3IZIbmZ1sIcnkrT6R9TCg2sCSLdM74O6hrMNPEIrXGAg
	 oYZBqUr2qKwo9pW2AMUB3I09oXGwThF/rIHk4ETj/Pr9xpiDQRNsYYtEsDupBhZ8bQm0A
	 OrCzEQTvqSYfj7T0H1p7rF5XfxuUj8tt2WnTL6j9hy8J4mecffDlUIRZRZUfJB8X+XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D424606A31C
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 10:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D424606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 9212D2454FB;
	Mon, 30 Nov 2026 11:05:48 +0100 (CET)
Date: Mon, 30 Nov 2026 11:05:47 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>, Leon Romanovsky <leon@kernel.org>, 
	Jason Gunthorpe <jgg@nvidia.com>, Sibi Sankar <sibi.sankar@oss.qualcomm.com>, 
	Honglei Huang <honghuan@amd.com>, prakash.gupta@oss.qualcomm.com, stable@vger.kernel.org
Subject: Re: [PATCH v2] iommu/dma: restore flush queue use in
 dma_iova_destroy()
Message-ID: <aw1Kc5Rwm34-r4y0@8bytes.org>
References: <CGME20261127171534eucas1p1adc65490fcfb09b573d27aaa834f2912@eucas1p1.samsung.com>
 <20261127171529.2917893-1-m.szyprowski@samsung.com>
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
In-Reply-To: <20261127171529.2917893-1-m.szyprowski@samsung.com>

Applied, thanks.
