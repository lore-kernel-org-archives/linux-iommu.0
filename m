Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629506;
	b=XX73BPQk8HEiyI1dyKhdTxm9kLEH4PzCjQS/iA5aHBsB4yXoxn9n7x4Y/f2IaTAmvlFf
	 LzuVVj1nGKHBqReUcBbXsAkw3TRgiw9EJlT3QDaY3gr4jjWK3hfU1dK9hCG0YrDVKMRYw
	 gBxrcNOsPvlY/R3E+0+jySA4Ac3rZSzfWi6UzY8+84RpPV6UIZ0i9cru5mUYIppAufwOj
	 EW1ZFx7GB3EsUt8D3kk22JO+7IQ3XiJuZzNCiEpdWyHkzxmenke2A7XDzT7PcF87Kka0l
	 uovAqf13HflSUWX6rrhnMgx1CIoi5zcv5yu3t6OA5XAQawlGmTFNZRWEiTTvsU0gvpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629506;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=43tIAJwtpTt+s8594vv7KCkIkvLGXDVRAsl52FFcyfHnu+7Cz/4jM2n1Vg0M7+7xphck
	 RIjUOKr9ZV3sYjnFHn4cwm5Ydsbl8ILeWkVLjDefLnx4z7qzshXtgvUKaXqw3EMm8wbcL
	 5Ca4msHpeGQqsDKy7XbPwGzH2vI/m+2t/WXD7IHS40MuFkOsw/rB930rLK+Xw3k76uxlU
	 TUZ1pDjfNKe5BEWoJpB3oA3Hcyxi1SPt9KrmawNPGenVWZ7AOlE1UrBz4ej4ga2rA/26y
	 vxiWdFON8WY08/yKcT4llt8vnuGkBYeBUHAJ6PmRmd6MCCQMKYTwV7KBaz3w+GGRDKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2028E606A31D
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 07:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2028E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 78D012460D0;
	Mon,  7 Dec 2026 08:45:04 +0100 (CET)
Date: Mon, 7 Dec 2026 08:45:03 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Ziheng Wei <zihengw03@163.com>
Cc: Yong Wu <yong.wu@mediatek.com>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, stable@vger.kernel.org, iommu@lists.linux.dev, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] iommu/mediatek: release frst_avail_smicomm_node on error
 path
Message-ID: <axZj8p0yVqYSvDuq@8bytes.org>
References: <20261204091133.1768448-1-zihengw03@163.com>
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
In-Reply-To: <20261204091133.1768448-1-zihengw03@163.com>

Applied, thanks.
