Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032170;
	b=bThaMpddBpJPM+KjtBmRcg0xNr5+LWnJXxeOKZXO3w1nUxGkGRIOnsZpARD1Ng+n9lOM
	 8HgZy3hBjeE3ATg9xuLteZh1Fo9fF1qg4R9Tx4rIX7yqs/Gjsyc9XAnKck7eALK1MP7gL
	 qTOh8463eHkVOkt5twdVGICXtH8R+eJlY+Q9KOX2W7klu2lHWTFJ+ST1TdJonPLcW9F5r
	 Ep44oJbi09p2ofpxjXV71u2B2MzWBMIfoghpySQcgr9qLApCpmW4WA3e39da+FNAqK8QK
	 ABNzcaG9fS9Q+quda3JWoKRsEu6fx6Qt+2XwZ9N7JIGgRKneVhqF1vgJ4Gm4INqaaWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032170;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CHMcwQZzxu7aXrYyW63yVeEPNoQzrTB0BISJIWSQ7pU=;
	b=uSQxjLVxDEW18AHpgSfr49F1ayWKTbmb0LnyOoV9HFyU6NknARTLIn/9ym3byjNjwSzr
	 xkriVRQfv7TIFmfWXy02cFDK1AVveonFY9jVDjzDrmc4WbIOkUBKruAkaMKSRM40jhUup
	 8SIjL8CRDaMf5lrYr6feNDCPofGn/91gm6qDkY/8ap+QtgtpRbFQEgszGt1J9xYeVW3lV
	 +svtHJMT0g53HXisESRJJoYU6LtWAv7qch2osbgLwpRDGio/jsKURJ3bDAprGJNoA8FA7
	 8FhVFnhwb1HQMns0lxpIq0IajPdIkt8+sF+OxATU8vNZ9RGl4vrIpwU2No3eoRDH+yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4388F606A687
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4388F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 1A1F324568E;
	Mon, 30 Nov 2026 10:49:29 +0100 (CET)
Date: Mon, 30 Nov 2026 10:49:27 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: Wanhui Fu <fuwh1120@163.com>
Cc: will@kernel.org, robin.murphy@arm.com, jroedel@suse.de, 
	iommu@lists.linux.dev
Subject: Re: [PATCH] iommu/pamu: Free slab caches in pamu_domain_init()
Message-ID: <aw1Gcg-Rt9ML6oah@8bytes.org>
References: <20261126085926.3866382-1-fuwh1120@163.com>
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
In-Reply-To: <20261126085926.3866382-1-fuwh1120@163.com>

On Thu, Nov 26, 2026 at 04:59:26PM +0800, Wanhui Fu wrote:
> iommu_init_mempool() allocates two slab caches. Destroy both
> caches on later error paths to avoid leaking resources when
> initialization fails.
> 
> Fixes: 3ff2dcc05894 ("iommu/pamu: Fix PAMU boot crash")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

Applied, thanks. Please consider my inline comment for a follow-on patch.

> ---
>  drivers/iommu/fsl_pamu_domain.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iommu/fsl_pamu_domain.c b/drivers/iommu/fsl_pamu_domain.c
> index 9664ef9840d2..683bf005a3a2 100644
> --- a/drivers/iommu/fsl_pamu_domain.c
> +++ b/drivers/iommu/fsl_pamu_domain.c
> @@ -449,12 +449,17 @@ int __init pamu_domain_init(void)
>  		return ret;
>  
>  	ret = iommu_device_sysfs_add(&pamu_iommu, NULL, NULL, "iommu0");
> -	if (ret)
> +	if (ret) {
> +		kmem_cache_destroy(iommu_devinfo_cache);
> +		kmem_cache_destroy(fsl_pamu_domain_cache);
>  		return ret;
> +	}
>  
>  	ret = iommu_device_register(&pamu_iommu, &fsl_pamu_ops, NULL);
>  	if (ret) {
>  		iommu_device_sysfs_remove(&pamu_iommu);
> +		kmem_cache_destroy(iommu_devinfo_cache);
> +		kmem_cache_destroy(fsl_pamu_domain_cache);
>  		pr_err("Can't register iommu device\n");
>  	}

This looks like it deserves a common failure path to get rid of the
duplication.

-Joerg
