Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591860;
	b=sYIQ3NJW/jGnpc9d3kg9p4pi+lUDIw2u1bOdLV1IMdG/5cU1G7fdX412SjZ6KvU0y9MQ
	 VtjoNINVI5dBF2Ly29VXuwEnKBvlfOo5tzYpHlUMPWHpKBpwcQHf2WQ/xkkbbv1gh06vk
	 hZK2TeEKL5VUO+hiwtX72kaepLaNf/AFAC/JOan+a3Pfm2Q1N3fTmQp+ERvKW9laEhbaK
	 Z3bpeW5Z2lQEwtYqtj8xjSCHZnurWeazIj329B7trtpwaCa4OYkH15TKSCB1+XRY8Xit1
	 ryv5pOAInfhlQuBtI8gNveU3rI3X5z3PI5LhbeQrufRKvK3j00MMiO7MJ3kLUtRTTkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591860;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/DQragIpps+Q1zyO2CVGZkhqDjE0zslRpKScakf13MA=;
	b=m2NSCv1MkB66KHzhL49u3BtebfzBbnfYP/iZxk0KwoF/3rH2wIVeZiA9AdEDt81UfL76
	 GC8oHBbISONH6byN+7bW8Br6ymVJAKwkrApLTA0Obp3nqEz3hoewog8g3gT2VqCBU8cBz
	 bGZsM0BRAs2iCY8LeQoYyDxb4oYIPrWZRTc3/HqFPRgvupinwcFfDYhfUnC4cHjjDrnQ/
	 z+YoS4Kqwe4W6y5Pbs5levVAJ/L5rO9+1QCkBFJqb56jGdR2NvFWb17oOtuV+/l1dGXka
	 gudm/Dv+JzoN+va95MO0+ysFZx40y5ARbk9ZvdVJfC1Wao+eXvf5gvyyFYj6aSYJKaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngu2e6A7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DE7606A338;
	Fri, 18 Dec 2026 11:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngu2e6A7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 652621F000DE;
	Fri, 18 Dec 2026 11:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591860;
	bh=/DQragIpps+Q1zyO2CVGZkhqDjE0zslRpKScakf13MA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ngu2e6A7gVcG36c7qOzkDvd8kVPAyQbB5xBgNRavpuIynXNCaaBZduXwywk7H3RHv
	 F2IFuKCWonjcwIdJw5OQtfpoVn6aIjOMKEH9PyOb2/L2DqcbMORBgSU1InvBSF1Dzz
	 vGiYvVYK7oRbMGaYCsYPfNQvxf1sc6tKHmx7aXermX8RQ601m03bw4Lj4Mr6uM+oyn
	 boQmhmjNCLiMsoRevuyOHyYZ+fBYOzjKFn3OAlHzWUXmdPUu3k3k/bsYqZ2GkvYLbK
	 uPdh3ctAsxRQtp2hukG3h09HYC4vcKWEOxPBRRxKVuNglZgcJe2+LD2xYn5utlGUy3
	 cBOcGyprdl/sw==
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 9/9] optee: Unmap dynamic protected memory from
 direct map
From: Sumit Garg <sumit.garg@kernel.org>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
 akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
 sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
 thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
 linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
 iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210175209.224169-10-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-10-vdonnefort@google.com>
Date: Fri, 18 Dec 2026 16:33:54 +0530
Message-Id: <179759183488.13118.574574643652463018.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5131; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=Wd3rbetoButmABBbczElUUevotUIIHiqUTx2ZkFuX2Q=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVhVV+Vi12cziSkPxa3Uu4JnTCCekzr6rerv8wcUdHy
 cVnKt43O0pZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAi/bMYGT7c7g2of36VYZYP
 k3LS5faMeYbFR7VkvXdePhy6s+u1VibD/7JuE7E1nQz3rwl8sZq82DHPOSF4ad0xzgM9xY8/l9y
 fxQ8A
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> When memory is lent to secure world, fatal CPU speculative reads can
> still occur while it retains a cacheable mapping. Use zap_direct_map()
> and restore_direct_map() to unmap pages before lending and restore them
> upon reclaim.
> 
> If the architecture cannot modify the direct map globally, a
> lendable-dma-pool reserved-memory node can be used to back those
> allocations.
> 
> Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
>
> diff --git a/drivers/tee/optee/protmem.c b/drivers/tee/optee/protmem.c
> index bf2c678108df..b6f698e25421 100644
> --- a/drivers/tee/optee/protmem.c
> +++ b/drivers/tee/optee/protmem.c
> @@ -6,6 +6,7 @@
>  
>  #include <linux/errno.h>
>  #include <linux/genalloc.h>
> +#include <linux/set_memory.h>
>  #include <linux/slab.h>
>  #include <linux/string.h>
>  #include <linux/tee_core.h>
> @@ -21,6 +22,7 @@ struct optee_protmem_dyn_pool {
>  	u_int mem_attr_count;
>  	refcount_t refcount;
>  	u32 use_case;
> +	bool unmapped;
>  	struct tee_shm *protmem;
>  	/* Protects when initializing and tearing down this struct */
>  	struct mutex mutex;
> @@ -32,6 +34,33 @@ to_protmem_dyn_pool(struct tee_protmem_pool *pool)
>  	return container_of(pool, struct optee_protmem_dyn_pool, pool);
>  }
>  
> +static int zap_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
> +{
> +	int ret;
> +
> +	ret = zap_direct_map(phys_to_page(rp->protmem->paddr),
> +			     rp->protmem->size >> PAGE_SHIFT);
> +	if (ret && ret != -ENODEV)
> +		return ret;
> +
> +	rp->unmapped = !ret;
> +
> +	return 0;
> +}
> +
> +static void restore_direct_map_dyn_protmem(struct optee_protmem_dyn_pool *rp)
> +{
> +	if (WARN_ON(!rp->protmem))
> +		return;
> +
> +	if (!rp->unmapped)
> +		return;
> +
> +	restore_direct_map(phys_to_page(rp->protmem->paddr),
> +			   rp->protmem->size >> PAGE_SHIFT);
> +	rp->unmapped = false;
> +}
> +
>  static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
>  {
>  	int rc;
> @@ -42,19 +71,15 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
>  		goto err_null_protmem;
>  	}
>  
> -	/*
> -	 * TODO unmap the memory range since the physical memory will
> -	 * become inaccesible after the lend_protmem() call.
> -	 *
> -	 * If the platform supports a hypervisor at EL2, it will unmap the
> -	 * intermediate physical memory for us and stop cache pre-fetch of
> -	 * the memory.
> -	 */
> +	rc = zap_direct_map_dyn_protmem(rp);
> +	if (rc)
> +		goto err_put_shm;
> +
>  	rc = rp->optee->ops->lend_protmem(rp->optee, rp->protmem,
>  					  rp->mem_attrs,
>  					  rp->mem_attr_count, rp->use_case);
>  	if (rc)
> -		goto err_put_shm;
> +		goto err_restore_direct_map;
>  	rp->protmem->flags |= TEE_SHM_DYNAMIC;
>  
>  	rp->gen_pool = gen_pool_create(PAGE_SHIFT, -1);
> @@ -75,7 +100,12 @@ static int init_dyn_protmem(struct optee_protmem_dyn_pool *rp)
>  	gen_pool_destroy(rp->gen_pool);
>  	rp->gen_pool = NULL;
>  err_reclaim:
> -	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
> +	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {

+1 to Sashiko's comment here [1]. tee_shm_put() still returns these pages to CMA while they are
zapped from the direct map, and may still be owned by the secure world. The only safe option on
reclaim failure is to leak rp->protmem instead, something like:

  err_reclaim:
 -	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {
 -		rp->unmapped = false;
 -		goto err_put_shm;
 -	}
 +	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
 +		/* <warn here for secure world leak> */
 +		goto err_null_protmem;

Maybe just add a warning for the user about leak to the secure world.

BTW, freeing memory that is still lent to the secure world on reclaim failure is a pre-existing
issue since commit 2b78d79cdf96 ("optee: FF-A: dynamic protected memory allocation"). So shouldn't
this leak handling be a separate fix eligible for backport, with this patch on top of it?

[1] https://lore.kernel.org/r/sashiko-outbox-264198@kernel.org

> +		rp->unmapped = false;
> +		goto err_put_shm;
> +	}
> +err_restore_direct_map:
> +	restore_direct_map_dyn_protmem(rp);
>  err_put_shm:
>  	tee_shm_put(rp->protmem);
>  err_null_protmem:
> @@ -111,7 +141,10 @@ static void release_dyn_protmem(struct optee_protmem_dyn_pool *rp)
>  	gen_pool_destroy(rp->gen_pool);
>  	rp->gen_pool = NULL;
>  
> -	rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem);
> +	if (!rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
> +		restore_direct_map_dyn_protmem(rp);
> +	else
> +		rp->unmapped = false;

Ditto, rather:

 -	if (!rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem))
 -		restore_direct_map_dyn_protmem(rp);
 -	else
 -		rp->unmapped = false;
 +	if (rp->optee->ops->reclaim_protmem(rp->optee, rp->protmem)) {
 +		/* <warn here for secure world leak> */
 +		rp->protmem = NULL;
 +		return;
 +	}
 +	restore_direct_map_dyn_protmem(rp);

Rest of the OP-TEE changes look good to me.

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
