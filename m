Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803867;
	b=FoY6hHzyUOAjDGcj1pOj1giXvQwyxwrq0Pc7L8NBfRIA2pmOKkhHB0vh/5uMW4g4apJT
	 32KLJpIBlXX+HNvxnapt2aSmzut4T1iIdVTvXvtyZPhdN38xJ6J3KNqihMZm/rOdCDHU9
	 eMZrOddxOluI+2o0Jjsrc9WYkG84oYfn0SSUmyzxc63Grquwwe3aOgJAUy7ur7w0KAW00
	 6BjTCvF7+t0l8tqBh6DlUeUEWgymZKoFOLno+cWvnwgzknVPQskMPgxZpg0IJHfCpMcx+
	 9Jiwd4GIZYulMdgk+0ddK7ofx6BfRXqcTUR30H3q4eDBIWEKdCLlNaYs1O9C/8cNFHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803867;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=Xmgp5VLUdFEiZOUBjhbkN+BEEJC8oIQW6Ci9MBQuo5U=;
	b=jlSqu0am2cC9W0X+o9USfMli79k4LPaIRxWhdMNEPzvK/i5ve7qIURSyWIMimeEJlYqb
	 9OTtTWEq1JonAMTI6sr8F2lUAEUnXTqNMOgy9K5hEYdSAdt/bKF7PH3d5js+JPexVknJo
	 hJ1/+kpxLD0D3EULC3Pu7rBXdcGqTMLmcWEXvX4W+5Y2sb5JKoEJIBpQrc1yHmLrr7NU+
	 y9AuVIjrT6/p3nTAJ+sxtVtPk1ZBa++WbCIz0yx2HCAukp1xqV33+KGdgognIOo/fTtLF
	 0o4eNbPyG1pP1NjXxMemED5iXDqvAx4XTfXZHoVgEKLWBxcokOb3kBYE88lam73pvfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=qxrAbqC4;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA37A606A31D
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 08:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA37A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=qxrAbqC4
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261209081103euoutp0102b318e47ae8ba79db4975d5c005e492~vh5grs8-m0103001030euoutp01G
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 08:11:03 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261209081103euoutp0102b318e47ae8ba79db4975d5c005e492~vh5grs8-m0103001030euoutp01G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796803864;
	bh=Xmgp5VLUdFEiZOUBjhbkN+BEEJC8oIQW6Ci9MBQuo5U=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=qxrAbqC4tndQJTwVnApfAa7Jl5oSoAGWlXgBrCNIiyrr0Urk2Vn2Lpi1Wt8vH3Lvf
	 5bIUkGYZtAZSezm0XWQrtYv9H82uYFkAn79naMGtmgGfNojStUtyn1EvHiv5vIaROp
	 KRTYqERtbDeJfIToXoEjUU231Q1PYRDCGff19Xhc=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261209081103eucas1p2e027487e8a3395a7754556f89a454e3f~vh5gjQrgL0799807998eucas1p2E;
	Wed,  9 Dec 2026 08:11:03 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261209081103eusmtip1d1cffedd86840dc1968d6d6e78c87ce4~vh5gVb6UR1709617096eusmtip1O;
	Wed,  9 Dec 2026 08:11:03 +0000 (GMT)
Message-ID: <1dd8a279-da6a-43f9-b4f5-3e82d60c8e6e@samsung.com>
Date: Wed, 9 Dec 2026 09:11:03 +0100
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH v2 1/2] dma-debug: skip irrelevant buckets for partial
 syncs
To: Juanlu Herrero <juanlu@fastmail.com>, Robin Murphy
	<robin.murphy@arm.com>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261204-zcrx-dma-debug-registration-v2-1-d1233d41a58e@fastmail.com>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261209081103eucas1p2e027487e8a3395a7754556f89a454e3f
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261204230736eucas1p282d77d8ae9dbcf38ba8deea3114dfc59
X-EPHeader: CA
X-CMS-RootMailID: 20261204230736eucas1p282d77d8ae9dbcf38ba8deea3114dfc59
References: <20261204-zcrx-dma-debug-registration-v2-0-d1233d41a58e@fastmail.com>
	<CGME20261204230736eucas1p282d77d8ae9dbcf38ba8deea3114dfc59@eucas1p2.samsung.com>
	<20261204-zcrx-dma-debug-registration-v2-1-d1233d41a58e@fastmail.com>

On 05.12.2026 00:07, Juanlu Herrero wrote:
> Partial syncs may search many hash buckets. Track a conservative size
> bound per bucket and skip those unable to contain the requested range.
>
> The bound grows on insertion and resets when the bucket empties; ordered
> map/sync/unmap lifetimes keep it conservative. Bucket locking orders
> updates even when later insertions do not change the bound.
>
> Use the full lookup for overflowing ranges and retry failed searches
> that skipped buckets to preserve diagnostic selection.
>
> Signed-off-by: Juanlu Herrero <juanlu@fastmail.com>
> ---
>  kernel/dma/debug.c | 56 +++++++++++++++++++++++++++++++++++++++++++++---------
>  1 file changed, 47 insertions(+), 9 deletions(-)
>
> diff --git a/kernel/dma/debug.c b/kernel/dma/debug.c
> index f5605ac800fbe..e9d72e7dc5e82 100644
> --- a/kernel/dma/debug.c
> +++ b/kernel/dma/debug.c
> @@ -90,6 +90,8 @@ typedef bool (*match_fn)(struct dma_debug_entry *, struct dma_debug_entry *);
>  struct hash_bucket {
>  	struct list_head list;
>  	spinlock_t lock;
> +	/* Upper bound on live mapping sizes; reset when the bucket empties. */
> +	unsigned long max_entry_size;

This should be u64 probably to match the type of entry->size.


>  };
>  
>  /* Hash list to save the allocated dma addresses */
> @@ -354,24 +356,55 @@ static struct dma_debug_entry *bucket_find_contain(struct hash_bucket **bucket,
>  						   struct dma_debug_entry *ref,
>  						   unsigned long *flags)
>  {
> -
>  	struct dma_debug_entry *entry, index = *ref;
> +	u64 min_offset = (index.dev_addr & ((1ULL << HASH_FN_SHIFT) - 1)) + 1;
>  	int limit = min(HASH_SIZE, (index.dev_addr >> HASH_FN_SHIFT) + 1);
> +	/*
> +	 * Wrapped ranges and misses after skipping buckets need the full
> +	 * lookup to preserve diagnostic selection.
> +	 */
> +	bool use_bound = ref->size <= U64_MAX - ref->dev_addr;
> +	bool skipped = false;
> +
> +retry:
> +	entry = __hash_bucket_find(*bucket, ref, containing_match);
> +	if (entry)
> +		return entry;
> +	put_hash_bucket(*bucket, *flags);
>  
> -	for (int i = 0; i < limit; i++) {
> +	for (int i = 1; i < limit; i++) {
> +		unsigned long max_entry_size;
> +
> +		index.dev_addr -= (1 << HASH_FN_SHIFT);
> +		*bucket = &dma_entry_hash[hash_fn(&index)];
> +		if (use_bound) {
> +			max_entry_size = READ_ONCE((*bucket)->max_entry_size);
> +			if (max_entry_size < ref->size ||
> +			    max_entry_size - ref->size < min_offset) {
> +				skipped = true;
> +				goto next;
> +			}
> +		}
> +
> +		*bucket = get_hash_bucket(&index, flags);
>  		entry = __hash_bucket_find(*bucket, ref, containing_match);
>  
>  		if (entry)
>  			return entry;
>  
> -		/*
> -		 * Nothing found, go back a hash bucket
> -		 */
>  		put_hash_bucket(*bucket, *flags);
> -		index.dev_addr -= (1 << HASH_FN_SHIFT);
> -		*bucket = get_hash_bucket(&index, flags);
> +next:
> +		min_offset += 1ULL << HASH_FN_SHIFT;
>  	}
>  
> +	*bucket = get_hash_bucket(ref, flags);
> +	if (skipped) {
> +		index = *ref;
Nit: Can we avoid starting the retry from the same bucket that has been
already checked during the first, failed scan here?


> +		min_offset = (index.dev_addr & ((1ULL << HASH_FN_SHIFT) - 1)) + 1;
> +		use_bound = false;
> +		skipped = false;
> +		goto retry;
> +	}
>  	return NULL;
>  }
>  
> @@ -382,14 +415,19 @@ static void hash_bucket_add(struct hash_bucket *bucket,
>  			    struct dma_debug_entry *entry)
>  {
>  	list_add_tail(&entry->list, &bucket->list);
> +	if (entry->size > bucket->max_entry_size)
> +		WRITE_ONCE(bucket->max_entry_size, entry->size);
>  }
>  
>  /*
>   * Remove entry from a hash bucket list
>   */
> -static void hash_bucket_del(struct dma_debug_entry *entry)
> +static void hash_bucket_del(struct hash_bucket *bucket,
> +			    struct dma_debug_entry *entry)
>  {
>  	list_del(&entry->list);
> +	if (list_empty(&bucket->list))
> +		WRITE_ONCE(bucket->max_entry_size, 0);
>  }
>  
>  /*
> @@ -1072,7 +1110,7 @@ static void check_unmap(struct dma_debug_entry *ref)
>  	}
>  #undef DMA_ATTR_UNMAP_VALID
>  
> -	hash_bucket_del(entry);
> +	hash_bucket_del(bucket, entry);
>  	put_hash_bucket(bucket, flags);
>  
>  	/*
>
Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

