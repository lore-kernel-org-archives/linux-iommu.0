Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031311;
	b=in7otUjukHbCzq88QAgVcpLfk8Ei3oNfcpyetJBFHwCQ06Ly7iIuAFdQzCpy7x7G50zr
	 RZeSVy84wJUAX5Rci3HyG/y0rOWHZAvka+lMr87eGeLQQ+nVRLxDSyjtyCxWeme4LsWNt
	 G5oR28eapJKho3CTJcMWmOeKlDNtkkdCVLWa8dV6h5IA4QNYVoZ5Zqu0Q26tbWnQQUm26
	 zuNA+9iRc/GIx4pr4AxhWQvrMGwDklZ+/Lm/pJ8y1dD8XAronMK1pZcr2cVkTk9389T3c
	 fb2fMZxvplZacn4NK7OSlMOrJnaOE29KjdC6vwDo0wgFfuUp20vKynt8P0qslH+setw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031311;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DzVHcBuqiswrVOxUsphkqzmEoDIxZbKa0qwaT3dsD6c=;
	b=o8YRBRu5wnC6tq3WKhvsvd54GUos8JDR2oRaUoUI4XEDJ3jVGDRW4fftr1pNnl0tX3il
	 fc6PLuFJ5GGGDGcRvy3bpSQKRiGLUDkM/1SqExKVR9nxkGPoJsoiJEj1C4EHCSkMyDt0z
	 7PbxotfffPQ4jP1yF2Mm2408eD+LCIBH9wz60AW6b0r8YqtFpgaViQ8IJzrkNtNGGpGxv
	 STEuLcBr1EObmhMCQAHzLHidxzC6DUAmUKJNVqEbUnz8ACCH+smmnnonG3GKZWOiWqHms
	 5fk7M6+yNHSbf/5MItNNgVkECGsh+9NYoCn5GcgjIlb/4zaw6sCEihRihXIfaD3wvZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A86AA606A33B;
	Mon, 30 Nov 2026 09:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A86AA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 2D2A224282A;
	Mon, 30 Nov 2026 10:35:09 +0100 (CET)
Date: Mon, 30 Nov 2026 10:35:08 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Elkin Cruz <elkin@google.com>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	irogers@google.com, stable@vger.kernel.org
Subject: Re: [PATCH] iommu/sysfs: Clear iommu->dev on error in
 iommu_device_sysfs_add()
Message-ID: <aw1DPLJK9ikLwXji@8bytes.org>
References: <20261125222455.1445007-1-elkin@google.com>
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
In-Reply-To: <20261125222455.1445007-1-elkin@google.com>

On Wed, Nov 25, 2026 at 10:24:55PM +0000, Elkin Cruz wrote:
>  drivers/iommu/iommu-sysfs.c | 4 ++++
>  1 file changed, 4 insertions(+)

Applied, thanks.
