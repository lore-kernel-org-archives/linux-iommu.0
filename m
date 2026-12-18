Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591977;
	b=bDvrQCKixNVaoujuN8F0IGiBpgc2+mFrWr+jOn8l+WecGX8NE9KLSwjGV3XuGfPnwtXX
	 GR6KGhVqK45FKBDm+8tdK0ukQN64cWSB0TAU/A7jSveODcnnB0IL1qQMwyb3VxJsGZgGN
	 AD5MPcJYOMoUO/sJBgS0gSNN15lJUTrNSTR8nNXiTjL7SrlfjW6U0k+LamNv/U/p4bvKg
	 lxAPfuxJbK9BNLGxprRsqs5Hf8mwZJF87SbzlJxhnzJD7ZAED19yKxO+AsfzLPa/Wsrrh
	 oOR0Ct8M1U9JSW0fhNu+AFna4KiLR+Wv3z4fduwGCVsDqKC3twc7Rgy3Gt+383FpcTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591977;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=Mq+LsjJELx7P1mKEhWOhAB2Bju64Ss7lf4P3+gkl2cvy5GjfuMYbCxEhjX2UH8EzOyw1
	 LpML2vGqTmyCpx9uvMzOUzuAoYv8OjPooi4E52XyH//DY3lE95IC7KtKPndxinC4677Ql
	 c9VRkxiyIk0bxU+83NMe6BdPOro5sD/HU2jthjGuwCgiYLm7LzryrZ7D4tpDQKriu+J2k
	 Tnell0pfGw+TO38iwG+38qyKKNMdSwuo9dR3LuUCgzdVPZEQD+9ub0YtxdvPn1RjWtdxR
	 IfMZlP+VZDTa2DqerTTaZP3yrVOCEsblD9OrPJDKmtCAuzZPl7/cySTfAnEp/1DWueg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8E51606A32F
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 11:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E51606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p200300f6af176eeca85422142dbe77b7.dip0.t-ipconnect.de [IPv6:2003:f6:af17:6eec:a854:2214:2dbe:77b7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 7AD6E1C7F6C;
	Fri, 18 Dec 2026 12:06:10 +0100 (CET)
Date: Fri, 18 Dec 2026 12:06:09 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: iommu@lists.linux.dev, linux-samsung-soc@vger.kernel.org, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>
Subject: Re: [PATCH] iommu/exynos: Limit domain aperture to the 32-bit IOVA
 space
Message-ID: <ayUTl2uWmPRQApl6@8bytes.org>
References: <CGME20261217140815eucas1p27a72b1bf03ede0347600b4f5fa35bc7a@eucas1p2.samsung.com>
 <20261217140809.2272447-1-m.szyprowski@samsung.com>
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
In-Reply-To: <20261217140809.2272447-1-m.szyprowski@samsung.com>

Applied, thanks.
