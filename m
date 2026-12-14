Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262713;
	b=BW8cTtSeGW8YOnRywaESFWQPn3nB9xV4zFInxZIDCwVgCF9L1p3lEt8kDVp7QQcdUyeH
	 sm03Lfr5xwle2KQCkdqkU4EtBL2QBRaRqyaVoOmWqwuluI1kkMY0enTP6uUUuhypWQj1v
	 d26kqCvdAmFar/7Q8aBRlVGE156DB8LWDeGm0BHVzuu8Zzgbr7AJum+mHZUQJoFqNVo+u
	 RNTE04a+x+v/QXiYJUUkqlkA+txyan6awk27MDc8teLIqVEBmBzQhALGIxYf5AIOGSfh+
	 M1gDTx2KLDcQAZ8olPdlBn7C6D0jtJNGoaL+tXphLyOugqgdK908YQlxCNXGZqq56VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262713;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=Hcc/cjmAHGKGJl3uddMTlUPKldgutR8Ht+WfzdvRZ8nnyYWaPqpeVTeN/2Wf2k2ELU6+
	 fISQF53NHsXWoHhJ0XxL0xjVSeg/+LhpiK9fGJCjUgLEojHNr+5KTD3ubuScdhksoAVsc
	 7z/NypzKcarC79V4/YMfQhGicVlilQTKUOeGy2h+8eLvrLFEfKvvpWUoZHnPv8Ua/Dzab
	 O8g4PQdqj91Pw5295hfjdiNZ+ZswtfKY6BhBz6LQCb2sZLXWApOVpcodoH7ljZEaTU7NN
	 4eOiDiA+y4yktqVQxFbiu/UEUi/1edziuqsDz0tbAXP7HAP04liGGCUoWVD9lv9xfsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F0AD606A329
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 15:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F0AD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p200300f6af176e00aca6f55f8ccdfea3.dip0.t-ipconnect.de [IPv6:2003:f6:af17:6e00:aca6:f55f:8ccd:fea3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 25277242906;
	Mon, 14 Dec 2026 16:38:32 +0100 (CET)
Date: Mon, 14 Dec 2026 16:38:31 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Young-Jun Hong <nirvanahyj@gmail.com>
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Joerg Roedel <jroedel@suse.de>, iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/exynos: Unmap freed LV2 tables in lv1set_section()
Message-ID: <ayANbzUI29XXVArO@8bytes.org>
References: <20261212035442.4048322-1-nirvanahyj@gmail.com>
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
In-Reply-To: <20261212035442.4048322-1-nirvanahyj@gmail.com>

Applied, thanks.
