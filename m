Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362105;
	b=nvxMFEnF2brf2DIMil9RxAI7nQ8Hte08uCIQPB6/+SzfEIlO1JloDZnhgmRYLFbBFTRV
	 CgWxv5TnWu6bRJrriNXLuFUNQhvtRZsk/6S0vUceH2ETaviJFX3r+nRDlkWygDtWwGlMx
	 x+/zhJBRXUecE50QfFcaf2WJqLXmO9kfBAhZT2o/WtVzTcrZMkY7/hvB2b86qPoaM6Ipc
	 He2oZ0BE9nlRU5h4i1S+LOqzXUJr3WfWwO2gPpMVcMsJietQ6RWwlHS5D3RwBxNk7QcAl
	 OA/JiEda0VFMIdhwQC+KiJZ/+Yk9vLLkpebeG0iij4ywQKcxNBA5OIsUjtxLXyf9D/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362105;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3AkniGgJlNBj8oSSJMt/mBDEfhyD5jYmpuI9RawwzgM=;
	b=rypwKMJpxNujYAq/T5boCT8vwJPc8adWbWSCfH441vH+w1zlh3yUboKfJ2BQpTDJEaTE
	 MlCZLMeUPo+IL8DDH3LFXmSv/teP2dRkcwazqFNCubKTb61j1EAKxWmZLML97XhBYWBI1
	 5GO6TWQnVQj2qxyGKl/QGCETh2Feaod+80Sw6eM3OGIPZxrTvwdJZDWHZ83+5FlUsUR+W
	 ulR508c77IJRM2EU0PYpxYeHAHiLrfgunKtzLX2hnM/ggy4zq+GV/g1c6+KSgvJc3GBng
	 ZIeg/o76Vw7j36XgDmFLIUwheA/kJCXwW3G15UimXT/ZGBnXdg3Cpi/70st7JnYzI+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DIG88gGf;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9690E606A331
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 19:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9690E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DIG88gGf
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E1A7C497;
	Tue, 15 Dec 2026 11:15:00 -0800 (PST)
Received: from [10.57.34.16] (unknown [10.57.34.16])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2C8F63F628;
	Tue, 15 Dec 2026 11:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797362103; bh=EMDQIWNktnCy9MZD9T91JWOo34I2GUDd92A25kwfuJU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=DIG88gGfbQDGG3rYQs1qTK4CqKM6CCamwguxB+X6LQXTKxXIJkGtsex4mGHQxaTFT
	 7oS9vn63rvB0lDrS1FuVw0Cn9+PWOM99ITDX1lA8b5FFT84c4HOU9KnI0jraJspWnC
	 sSUTBwd8qmQHXM2Fb5DDDfiC7SAqxfhGoQyjH668=
Message-ID: <f8ae550d-593f-4d9f-bfa5-d291208a399c@arm.com>
Date: Tue, 15 Dec 2026 19:14:59 +0000
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/dma: Check deferred flush cap for DMA-FQ runtime
 transition
To: Jacob Pan <jacob.pan@linux.microsoft.com>,
 "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 linux-kernel@vger.kernel.org, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>
Cc: jroedel@suse.de, mrathor@linux.microsoft.com,
 Zhang Yu <zhangyu1@linux.microsoft.com>
References: <20261214215843.2413410-1-jacob.pan@linux.microsoft.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261214215843.2413410-1-jacob.pan@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-14 9:58 pm, Jacob Pan wrote:
> For IOMMU drivers do not support IOMMU_CAP_DEFERRED_FLUSH, sysfs
> transition to DMA-FQ should be prohibited. Otherwise, it may cause null
> pointer dereference when flush queue is used w/o driver provided
> flush_iotlb_all(). One example is the hyperv pv iommu driver that
> implements hypercall based map/unmap ops without direct IOTLB flush
> control.
> 
> Fixes: a4fdd9762272 ("iommu: Use flush queue capability")

Hmm, I'm struggling to see how that commit affected this path at all? If 
anything this assumption might go all the way back to 452e69b58c28...

> Signed-off-by: Jacob Pan <jacob.pan@linux.microsoft.com>
> ---
>   drivers/iommu/dma-iommu.c | 11 ++++++++---
>   drivers/iommu/dma-iommu.h |  5 +++--
>   drivers/iommu/iommu.c     |  4 +++-
>   3 files changed, 14 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
> index 78742aeba932..868f85d120f9 100644
> --- a/drivers/iommu/dma-iommu.c
> +++ b/drivers/iommu/dma-iommu.c
> @@ -86,6 +86,9 @@ struct iommu_dma_msi_cookie {
>   static DEFINE_STATIC_KEY_FALSE(iommu_deferred_attach_enabled);
>   bool iommu_dma_forcedac __read_mostly;
>   
> +static bool iommu_domain_supports_fq(struct device *dev,
> +				     struct iommu_domain *domain);
> +
>   static int __init iommu_dma_forcedac_setup(char *str)
>   {
>   	int ret = kstrtobool(str, &iommu_dma_forcedac);
> @@ -331,11 +334,14 @@ static int iommu_dma_init_fq_percpu(struct iommu_dma_cookie *cookie)
>   }
>   
>   /* sysfs updates are serialised by the mutex of the group owning @domain */
> -int iommu_dma_init_fq(struct iommu_domain *domain)
> +int iommu_dma_init_fq(struct iommu_domain *domain, struct device *dev)
>   {
>   	struct iommu_dma_cookie *cookie = domain->iova_cookie;
>   	int rc;
>   
> +	if (!iommu_domain_supports_fq(dev, domain))

Just check domain->ops->flush_iotlb_all - that's the thing we actually 
depend on, and it was always the intent that even if a driver doesn't 
think flush queues are worthwhile by default, the user would still be 
able to try them out via sysfs to check any performance difference.

Thanks,
Robin.

> +		return -EOPNOTSUPP;
> +
>   	if (cookie->fq_domain)
>   		return 0;
>   
> @@ -717,8 +723,7 @@ static int iommu_dma_init_domain(struct iommu_domain *domain, struct device *dev
>   
>   	/* If the FQ fails we can simply fall back to strict mode */
>   	if (domain->type == IOMMU_DOMAIN_DMA_FQ &&
> -	    (!iommu_domain_supports_fq(dev, domain) ||
> -	     iommu_dma_init_fq(domain)))
> +	    iommu_dma_init_fq(domain, dev))
>   		domain->type = IOMMU_DOMAIN_DMA;
>   
>   	return iova_reserve_iommu_regions(dev, domain);
> diff --git a/drivers/iommu/dma-iommu.h b/drivers/iommu/dma-iommu.h
> index 040d00252563..208f952c46cf 100644
> --- a/drivers/iommu/dma-iommu.h
> +++ b/drivers/iommu/dma-iommu.h
> @@ -15,7 +15,7 @@ int iommu_get_dma_cookie(struct iommu_domain *domain);
>   void iommu_put_dma_cookie(struct iommu_domain *domain);
>   void iommu_put_msi_cookie(struct iommu_domain *domain);
>   
> -int iommu_dma_init_fq(struct iommu_domain *domain);
> +int iommu_dma_init_fq(struct iommu_domain *domain, struct device *dev);
>   
>   void iommu_dma_get_resv_regions(struct device *dev, struct list_head *list);
>   
> @@ -31,7 +31,8 @@ static inline void iommu_setup_dma_ops(struct device *dev,
>   {
>   }
>   
> -static inline int iommu_dma_init_fq(struct iommu_domain *domain)
> +static inline int iommu_dma_init_fq(struct iommu_domain *domain,
> +				    struct device *dev)
>   {
>   	return -EINVAL;
>   }
> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index b486b8bbd1fc..15fb580609ad 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c
> @@ -3277,7 +3277,9 @@ static ssize_t iommu_group_store_type(struct iommu_group *group,
>   	/* We can bring up a flush queue without tearing down the domain. */
>   	if (req_type == IOMMU_DOMAIN_DMA_FQ &&
>   	    group->default_domain->type == IOMMU_DOMAIN_DMA) {
> -		ret = iommu_dma_init_fq(group->default_domain);
> +		gdev = list_first_entry(&group->devices,
> +					struct group_device, list);
> +		ret = iommu_dma_init_fq(group->default_domain, gdev->dev);
>   		if (ret)
>   			goto out_unlock;
>   

