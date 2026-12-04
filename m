Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370682;
	b=VEdV9WiTLW4sj694MIy1gFY7O4sxazkUvwwd1sH4bQrPZMMBbyBpacBjZLP8U6pkxP3A
	 lOaPyEj8Lj90faYGENztBMf4galLdG1TcXBeRRQknzKGHuUEHhbIJaxMxHZXD3BuDky4D
	 kgnkxZgyBgT2Mbctb6AvV3c3HDprPfuiYmL88z5EBi3Oaz4HW1pXsb0SMePuQxVaWQrCD
	 Zpets9RpbbJE2VynmCmEiAylvrCv2LF+OtDQaLf70YUcu18b4mb+I3N5pJsg0bOl79y3p
	 0uDdkau+iVVkhAUobDkEjG3U5H4gMbZlCQkR0jP0/ej8d06+leYWLI2gyCW+65WqVaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370682;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rCenhAUwOONmonU4zbHeWqdHb/jJgrOo+NjAF0spFM8=;
	b=bF+Ga0VRSm7Jx/vFrtGMbEGAzU2yPCYfYbyDGZ3pQX4VKqBkBpUdZz0AFkBh0svCKhQf
	 kbJ4rQuAMlj8uZYKpWbnwQQ/52Zrk8qiuiwOSiTDgjgdkZYwnQihNCD+p9SK7ZieDY5uQ
	 DN7GNRkIyendo18rOURvXbDAvrwBr+YxzZ/PweHzEALXtl9MLjU3hHlrjeRl/k1uY7mv9
	 J+/QN+mYnuTvM23tmftRILoa8KTTJx/jALvm3f5IWTyVKWuei3Zl+g6kArahdfFqQmqWO
	 Q2PCA7r6a0pTKLf8TeWjRehWgdqE4sfOFkLUo968S7grbVUfdo9lvSbdXnpA5+dRnWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2084606A32C
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 07:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2084606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 867E6245D11;
	Fri,  4 Dec 2026 08:51:20 +0100 (CET)
Date: Fri, 4 Dec 2026 08:51:19 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: aiyengar1990@gmail.com
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Heiko Stuebner <heiko@sntech.de>, Jeffy Chen <jeffy.chen@rock-chips.com>, 
	Tomasz Figa <tfiga@chromium.org>, Simon Xue <xxm@rock-chips.com>, iommu@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] iommu/rockchip: Rate-limit the page fault reports
Message-ID: <axJwrDF6T4TC04wG@8bytes.org>
References: <20261203-iommu-rockchip-faults-v2-0-40e11e3132ef@gmail.com>
 <20261203-iommu-rockchip-faults-v2-1-40e11e3132ef@gmail.com>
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
In-Reply-To: <20261203-iommu-rockchip-faults-v2-1-40e11e3132ef@gmail.com>

On Thu, Dec 03, 2026 at 02:38:01AM +0000, Arun Iyengar via B4 Relay wrote:
> -		if (int_status & RK_MMU_IRQ_BUS_ERROR)
> +		if ((int_status & RK_MMU_IRQ_BUS_ERROR) &&
> +		    __ratelimit(&iommu->fault_rs))
>  			dev_err(iommu->dev, "BUS_ERROR occurred at %pad\n", &iova);

Why are BUS_ERRORs rate-limited as well? A series of page-faults can then hide
the bus error from being logged. Is that intentional?

-Joerg
