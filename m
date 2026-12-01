Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121625;
	b=0WONwBgiJpKV0kX8d4LOLiHnX6N75pePUpFdl9vNfbhaS5nEcBnYDQoZ/ZoVpQGj54pY
	 x7me+0hYvB4jwr9kLqSz4YYEuT/kXNggl+pfGrQGsiUa599TJ0rKkRlZL5uggyQpkIQdo
	 gLtuSExYqUiyY3kppm9B0e8VVGmb8V/W24TZKEqOFaPsdzt0nfPfoQIM14fXRgv1/eNDf
	 JDyW839q/NjMYb0Oas12OvknulJ2pf28oK3aWYRmnC6hVTlIrj0/ZM6+zkac6mnsU7kh4
	 jvArWtlFWqXQM0+SK3ZkjbrcbfiHVUFvfVF9Fr/tchR1D1nVL1FlQrvIuLZq9l9mcUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121625;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=Vp2htBZxYJbMESneIQ1ZZquKaln7wKReIZ9QvQaxTi+5mLoWgmqruQQFx95nL/y8nVOS
	 8Ff+CO04B6tHj7da8Lq1V73arpBdc/7opjxGxA2oX91oqmJajH0y9hcurEvoBTqCuBCBW
	 v7VEIZDquHtmaLMzoZDmnRV/5rQmv3YtVP2wUbMAbjRuC+sR715hmJxpWmbge6bIdreTF
	 b6oQ93EpnuYPZT5pPF07abiHT7slhbtsengJ25IhypH4ewBPxpc+f10OmdeAasdGKfrKv
	 k4lqMdsRXf3mFxCK7XORjagNm4SMsI8OlmrjMqh6Sg9rDjsXEU1hoKFiH8mSoKDc64w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEDAA606A31A;
	Tue,  1 Dec 2026 10:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEDAA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 04A22240D1F;
	Tue,  1 Dec 2026 11:40:23 +0100 (CET)
Date: Tue, 1 Dec 2026 11:40:21 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Sven Peter <sven@kernel.org>, Will Deacon <will@kernel.org>, 
	Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, Robin Murphy <robin.murphy@arm.com>, 
	iommu@lists.linux.dev, asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] iommu/apple-dart: Properly check the error
Message-ID: <aw6kDAbGb2lVIDQo@8bytes.org>
References: <20261130110418.3531-1-a.s.protopopov@gmail.com>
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
In-Reply-To: <20261130110418.3531-1-a.s.protopopov@gmail.com>

Applied, thanks.
