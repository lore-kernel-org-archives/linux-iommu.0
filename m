Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201791;
	b=U0IRFRWJFf1jrz6U4JIlhPmy7SfRppRorMhqogJOdoD7F+6dtbgXg4NkgQE/ABMorXr+
	 VRP+agK/s/r7iFfbWy0bh4xyPVzpptXQKXDq4foESibCS9kUaFmA/5wLtQWvrHpXd6i+y
	 HrC+kobO/AIDEbYAL++ltqORQ0Tc/DZ3jDPvUs5XOHnuU0BKd4lzZbGPcEkncT7BLHswy
	 u/GrJscO3+gtjMIfz/uSOGCgXoCMkvVasVKu9Mo6Izrj7zJ90WMtFPBXLAfGtrxRD71tr
	 EFYf3WE5pJ4sQNBl91ScBoaWf2xA7X+1aOGSkYKjM/hkgMn8DbPetJxmGKaHQMd4mPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201791;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=d5YBHOEpylWn/ltzQ2kEja4f7t3JBqfkJxXN0nVF+Vo=;
	b=NzVEtiEl41iAykCZvPkGRm0DnkFw/rlTlJHkKAzY8X5Up1intQBTZoAZU8Fz52Pd+3fc
	 PNn1Mc5q4UcXba7+OqF+VXyiOk0OFp+mz3Lg74GhtWIL7APEA6e9t7SNCNGpCTpGXo2If
	 x7fDyQigTdgFkyhuIKYyKTEt8at8Q/E5oLtpLw/bRbipvh1KG83NVJFZTGDSC3WkI6JWB
	 QzZze32EUV/xHBxnk/wvZk4yKHeVMhHPepWqCvf2AqK46lyxC519iZf6UTGWsHlGNUNbw
	 3XvIo+NN+XnB9/9z6OhiEvKlJqUkY5Pv0FxqXdL+AZg94alsFQPkjU8Lvbm7iTGyIUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50F98606A33B
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 08:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F98606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 3BD622459A3;
	Wed,  2 Dec 2026 09:56:29 +0100 (CET)
Date: Wed, 2 Dec 2026 09:56:28 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Cc: will@kernel.org, robin.murphy@arm.com, heiko@sntech.de, 
	iommu@lists.linux.dev, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] iommu/rockchip: Fix device reference leak in
 rk_iommu_of_xlate()
Message-ID: <aw_c9oc_lkawuQQb@8bytes.org>
References: <20261202062923.1037-1-laixiangwu@cmss.chinamobile.com>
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
In-Reply-To: <20261202062923.1037-1-laixiangwu@cmss.chinamobile.com>

Skipping this in favour of

	https://lore.kernel.org/all/ff3f2a5137ae91b5519ffef242837cc7a8abf87c.1796130963.git.robin.murphy@arm.com/

Also, this patch is not correctly formatted and does not apply using standard
git tooling.


-Joerg
