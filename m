Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322747;
	b=t1p4hYmaA74/GWTkCl+DVijXJ3Byco2O7mNYWa0mni4xrBFe4PY2XRXjTyW/3Sh0ESNk
	 E+SIFK9Csf1g360Nt8aciYvzXabB6AWRG1DeoEELnqjtZq9jSpx75e7lE77/05pH+TUtK
	 IJYlymzYP5HPFhLrBRijrNCLQuWNw1mOYmm8zK869oLzj4wapBxGznpdP3Mq2kV0A6++Y
	 vrDK3MR4QCBYDdgQJ39Gp9zcC2HSnc2EeytIDhuSV9+jbkM8R9JBqOVPV7T+3A7qlHxGF
	 TqHmnz7ODFtKwir/QzGin9Po31M/ecYchnZalHAxS/4rCuJWE8pg0lz4vqLyu5OJWUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322747;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=/DSJS2S7T5f7KZFSFFNyB/0Yn6kZrw3s7jNr+oJ8Ehw=;
	b=Rwo8jctjlr3BXsjfx1HZbKSxlQk51z5J2bfx4SGh7EClfq/l6HBLMFbCg94bA7ZGgDZQ
	 c4JKjN1RObkEshH2fTiRqsvd7GRh5EsYgERHVHfVzetuEGEsYGrXR9oixGwI97HWgLm+u
	 EX3u2AUdaE5PunDpHm9a+4LKn2YNi3WVOSieRo1geqLVuigrBobEHSb0gKccmRhfehhFB
	 8wlkZ8xMn4XiLAflNwPQppdbM5MlJ8+ZxcsSHah+WY9Sfq83Ni6iXauRA033kxTUDeyXa
	 Lh8iKJ1gUQgTNhlxF3wotxrMUw1ktNhGihzueCKIo+jIEBJCeXiCIrAjsADhCovC5RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=BnmjwR9d;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80C63606A31D
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 08:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=BnmjwR9d
Received: from localhost (unknown [167.220.232.102])
	by linux.microsoft.com (Postfix) with ESMTPSA id 257C020B716B;
	Tue, 15 Dec 2026 00:18:58 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 257C020B716B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797322739;
	bh=/DSJS2S7T5f7KZFSFFNyB/0Yn6kZrw3s7jNr+oJ8Ehw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=BnmjwR9dmcyocvhpkFWHUqI9dOEu0eXaJxNkLSQapm/Cde2yVkJnruDy95bYgK5m7
	 t2XqruaRelL5gOdhjpt2oElcKIHaZfcnbVyyjUqRT0IXNgj2QzH8GX4hpPccizuxkG
	 xNQf6rgrMq5tXh5nMctJExaB9OfpyW4w1a3BsS/g=
Date: Tue, 15 Dec 2026 16:19:03 +0800
From: Yu Zhang <zhangyu1@linux.microsoft.com>
To: Jacob Pan <jacob.pan@linux.microsoft.com>
Cc: "iommu@lists.linux.dev" <iommu@lists.linux.dev>, 
	linux-kernel@vger.kernel.org, Robin Murphy <robin.murphy@arm.com>, 
	Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>, 
	jroedel@suse.de, mrathor@linux.microsoft.com
Subject: Re: [PATCH] iommu/dma: Check deferred flush cap for DMA-FQ runtime
 transition
Message-ID: <p52zxbpleoa34lzmqhcysjmxqpoo4ksipomu6iia7x24vsisbi@gvhcg6gqupks>
References: <20261214215843.2413410-1-jacob.pan@linux.microsoft.com>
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
In-Reply-To: <20261214215843.2413410-1-jacob.pan@linux.microsoft.com>

On Mon, Dec 14, 2026 at 01:58:43PM -0800, Jacob Pan wrote:
> For IOMMU drivers do not support IOMMU_CAP_DEFERRED_FLUSH, sysfs
> transition to DMA-FQ should be prohibited. Otherwise, it may cause null
> pointer dereference when flush queue is used w/o driver provided
> flush_iotlb_all(). One example is the hyperv pv iommu driver that
> implements hypercall based map/unmap ops without direct IOTLB flush
> control.
> 
> Fixes: a4fdd9762272 ("iommu: Use flush queue capability")
> Signed-off-by: Jacob Pan <jacob.pan@linux.microsoft.com>
> ---
>  drivers/iommu/dma-iommu.c | 11 ++++++++---
>  drivers/iommu/dma-iommu.h |  5 +++--
>  drivers/iommu/iommu.c     |  4 +++-
>  3 files changed, 14 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
> index 78742aeba932..868f85d120f9 100644
> --- a/drivers/iommu/dma-iommu.c
> +++ b/drivers/iommu/dma-iommu.c
> @@ -86,6 +86,9 @@ struct iommu_dma_msi_cookie {
>  static DEFINE_STATIC_KEY_FALSE(iommu_deferred_attach_enabled);
>  bool iommu_dma_forcedac __read_mostly;
>  
> +static bool iommu_domain_supports_fq(struct device *dev,
> +				     struct iommu_domain *domain);
> +
>  static int __init iommu_dma_forcedac_setup(char *str)
>  {
>  	int ret = kstrtobool(str, &iommu_dma_forcedac);
> @@ -331,11 +334,14 @@ static int iommu_dma_init_fq_percpu(struct iommu_dma_cookie *cookie)
>  }
>  
>  /* sysfs updates are serialised by the mutex of the group owning @domain */
> -int iommu_dma_init_fq(struct iommu_domain *domain)
> +int iommu_dma_init_fq(struct iommu_domain *domain, struct device *dev)
>  {
>  	struct iommu_dma_cookie *cookie = domain->iova_cookie;
>  	int rc;
>  
> +	if (!iommu_domain_supports_fq(dev, domain))
> +		return -EOPNOTSUPP;
> +
>  	if (cookie->fq_domain)
>  		return 0;
>  
> @@ -717,8 +723,7 @@ static int iommu_dma_init_domain(struct iommu_domain *domain, struct device *dev
>  
>  	/* If the FQ fails we can simply fall back to strict mode */
>  	if (domain->type == IOMMU_DOMAIN_DMA_FQ &&
> -	    (!iommu_domain_supports_fq(dev, domain) ||
> -	     iommu_dma_init_fq(domain)))
> +	    iommu_dma_init_fq(domain, dev))
>  		domain->type = IOMMU_DOMAIN_DMA;
>  
>  	return iova_reserve_iommu_regions(dev, domain);
> diff --git a/drivers/iommu/dma-iommu.h b/drivers/iommu/dma-iommu.h
> index 040d00252563..208f952c46cf 100644
> --- a/drivers/iommu/dma-iommu.h
> +++ b/drivers/iommu/dma-iommu.h
> @@ -15,7 +15,7 @@ int iommu_get_dma_cookie(struct iommu_domain *domain);
>  void iommu_put_dma_cookie(struct iommu_domain *domain);
>  void iommu_put_msi_cookie(struct iommu_domain *domain);
>  
> -int iommu_dma_init_fq(struct iommu_domain *domain);
> +int iommu_dma_init_fq(struct iommu_domain *domain, struct device *dev);
>  
>  void iommu_dma_get_resv_regions(struct device *dev, struct list_head *list);
>  
> @@ -31,7 +31,8 @@ static inline void iommu_setup_dma_ops(struct device *dev,
>  {
>  }
>  
> -static inline int iommu_dma_init_fq(struct iommu_domain *domain)
> +static inline int iommu_dma_init_fq(struct iommu_domain *domain,
> +				    struct device *dev)
>  {
>  	return -EINVAL;
>  }
> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index b486b8bbd1fc..15fb580609ad 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c
> @@ -3277,7 +3277,9 @@ static ssize_t iommu_group_store_type(struct iommu_group *group,
>  	/* We can bring up a flush queue without tearing down the domain. */
>  	if (req_type == IOMMU_DOMAIN_DMA_FQ &&
>  	    group->default_domain->type == IOMMU_DOMAIN_DMA) {
> -		ret = iommu_dma_init_fq(group->default_domain);
> +		gdev = list_first_entry(&group->devices,
> +					struct group_device, list);
> +		ret = iommu_dma_init_fq(group->default_domain, gdev->dev);
>  		if (ret)
>  			goto out_unlock;
>  
> -- 

Reviewed-by: Yu Zhang <zhangyu1@linux.microsoft.com>

B.R.
Yu
> 
