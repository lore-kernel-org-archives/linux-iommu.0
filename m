Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031952;
	b=rvj/9aoEI2q012s9v015jReUhDiU4KjpGhwsgeJwKycvLHX4vxwGJry/Bz7d90Zaaybg
	 r9zezlcDqQ+inKHFREjJO8WfXk/n6Xl1vujIxS8oLSMLq77IX5AWcdRs4gIS3MZBaPCpP
	 4ozTUxtb+KEKm86xz/iIhUr1B4eLs/G9u/UQHImrMMXPzC/0UvApd7hwIkzoZg2eVYFuc
	 kDwNEmWfMkvUCEl1okyDq9dIXkBLwBrYYCrTeecmKtG31/UmDM1A+fc8FZsQd2qWAlsUE
	 i/rhKy6+Fh9IlEicCmRIJgC7uu3KNLmkfF7JkFiecCMUuynZK7gmCiVVaf+VDxEoGWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031952;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=z+JnTH7ZLvH8ytXAQ/mGXezEazj+EWbvio/pFOBUC5ihXiGOY2ui3b8RjbKpQ0pqw7f2
	 Fmp7E+hbPHHKjf+M7z2PpBuzNVpg5GoUiTmdlvoUqTVg6GLSPotpzTEelM2egFnfTk7DU
	 72aOJi906EjYDMGqT0BRUyCvaBSfcnvryEt2m2w5DqUrpAg1LM2DTKWye32CLRI9/q0TR
	 amZ9R1C9luyIveNabRLsRl8tpmfAhWFWarJLRZdkQ1O/txAfDN/hzqA3hKViFmsaQZxVR
	 hVIJjMLeao7Liq7kf509cQBGTdNhhDoLUd8fhP7BrArr6i3YW9/vse2u6WPGRIT0bEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 277D1606A331
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 277D1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id EB20D24568E;
	Mon, 30 Nov 2026 10:45:50 +0100 (CET)
Date: Mon, 30 Nov 2026 10:45:49 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Sam Protsenko <semen.protsenko@linaro.org>, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iommu/exynos: Disable runtime PM on registration failure
Message-ID: <aw1FxPIs2NKk_4S0@8bytes.org>
References: <20261126045203.62181-1-zhiqizhangg@gmail.com>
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
In-Reply-To: <20261126045203.62181-1-zhiqizhangg@gmail.com>

Applied, thanks.
