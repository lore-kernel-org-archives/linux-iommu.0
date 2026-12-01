Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121275;
	b=ZurH388ZAMH3ZS+BDjGWrzm2tPE9ARUrlv/KuWUUpUH4kIyCmgMV0wfbPNMyxG4ycpSt
	 LiLC89HyBTkc3A1uHML7/GUYglVwDqBTIr4Rm9Jw4YdhJM9XSD5giCW5wRMAI720YvnGi
	 BjBKYm2wFUMzddnKqakOPU7FzDsdcrS/Hlu5+HMTiAajTqXz2ts3K4DdxbPRovYkf4YRU
	 5EqH5Gqyezhl2vGO8ciJS4IspK6kfGJD2ZgiiLjL2wQ0+nik+e1xIQUzhLgbbpEkLdlKc
	 WH9QIUIl1HfLm5lUr+yg361iv2oFFKYcZgMyK1SoTBRr/Elhmk5bxiuSjwivm2akEFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121275;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VX1S1wnhiIZEYQh8qrKRYHyB5cwwjwX4NqZC+JbjoV0=;
	b=M01I61AI3Rvu70uXCe9aCdTbPdoInSzGBcGewfjLf0489yKyEYCJo0bLYXZp7tykQqzG
	 HFuXpS84/eH3rta69UyRgpUcDDeBi3Y9iVXbwd3HH7fpJyS7wVVjl3YS6jMcWlRmck3xP
	 r7d4I8b2G7W3gGpxJHYvH1s2wgkdI+pjHKXdEqtUNXuXAo5VkGfv/JyVQ103P1SztzI1q
	 zH123xnDb1RQJx7QigtCUWpJaxY2rvP7TOl2o3Z1aV+2lcXBfkqJbmhlOHirdgOwdv1I9
	 roW5ebNiq0Z+QJjw8m1UHSFjgHeTebCeyyuiw0xCTfahxf4lpcK9kCbqGzy5N5iBFUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35F5C606A32C
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 10:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35F5C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 9DFA8240D1F;
	Tue,  1 Dec 2026 11:34:33 +0100 (CET)
Date: Tue, 1 Dec 2026 11:34:32 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Cc: will@kernel.org, robin.murphy@arm.com, heiko@sntech.de, 
	iommu@lists.linux.dev, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/rockchip: Fix device reference leak in
 rk_iommu_of_xlate()
Message-ID: <aw6ik0vXBxSmpMBO@8bytes.org>
References: <20261112021845.1867-1-laixiangwu@cmss.chinamobile.com>
 <20261201074700.1867-1-laixiangwu@cmss.chinamobile.com>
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
In-Reply-To: <20261201074700.1867-1-laixiangwu@cmss.chinamobile.com>

On Tue, Dec 01, 2026 at 03:47:47PM +0800, Xiangwu Lai wrote:
> A gentle ping on this patch, sent three weeks ago on Nov 12:

The patch does not even apply to 7.4-rc4. Please fix it up and re-submit.

-Joerg
