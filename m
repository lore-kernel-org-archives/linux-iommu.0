Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827094;
	b=4TRUZhDOkF3ya+rFC5Gb72WbyzCuOxxe5kY8dFr+2lzCSNHr54kUUM2He+EZ3rHk9Xpu
	 vkbScdK6CqhTcqtkZomyY7AjA/7GftTaMYO6Sl7yX43qvLzYsYU5KmBEUWRJx5KYTCSwQ
	 Fd9t8G0YU8P+QRUhc0du6yCBoFQtYr2n5a8UCb2CHyzCVckPNoUS1Aysxpc9se3yDYqpe
	 FiX4tpvkl6EnaNAfgG87TaN7jV/Own9DQQJDcJSIIbGdPF07KK87+Io7RC6CLayoTTg6A
	 OF72/WQjWYyM2LRkEmmeP+jyMbmT4v+aZzK6fqaC+UN0DUXluU+Xhrv6S6kYtrIOzcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827094;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=o3UHEwY3wDaWXb9CVfxJV3uaoAChQWcOv6Eie31Sk2M=;
	b=lsBNbsz9DB4wUZiqEqG87MFdPeEwRugTGOQpKRSOeWz7sKGXI0/GxTbn5Bs5wq/fONR0
	 gT2yH4yDTFvrB6Ju+TokjoT6nqE6FLIRVlxpwZfuWmza40WOYBcK8t+D0RW1loFELjj3j
	 Vs7PNfRA5aaoV0uStl7DaAcoiLbmdC2/SxCpQejU9XzoXg9IC4XuKQIeGZNdRv1jiuB4y
	 GH+pV5ACdg5plyudtMr/qhvuFpKslXU2byRuqwqn0QGiAh6EfOGHcA0zcr46oeEjPxQs5
	 HVS1EuRYI+mgGFSrllvov18ZEOSAMgAqNbzMHM8zyo+Rq0XQzIoTGLkZyWv5jdAo10g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HV6Bq2+i;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4A53606A32F
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 14:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4A53606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HV6Bq2+i
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D6B801476;
	Wed,  9 Dec 2026 06:38:09 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6E1CD3F7B4;
	Wed,  9 Dec 2026 06:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796827092; bh=eyJrHOZ2argEQhQLnlPcM4KroSb9Y3b3Cxx+wYQ7PRs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=HV6Bq2+iwSxjWzDukhQeFO5S7fB+B081u0wulRLXmOIaBaWZ9mVFAP8bLjIGJFcfw
	 lgIjV3ocoIv4ZDoxy24KPjVHVkTMsXmfEERbPFxognR2IIfLKB1gSko57Np0+043wh
	 gUBUgek141wW9lambsG4LV8UK1uygG2h2NHksDAk=
Message-ID: <6d3e2fbb-e2c1-426c-83d8-f24f9024a00f@arm.com>
Date: Wed, 9 Dec 2026 14:38:09 +0000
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
Subject: Re: [PATCH v2 1/2] dma-debug: skip irrelevant buckets for partial
 syncs
To: Marek Szyprowski <m.szyprowski@samsung.com>,
 Juanlu Herrero <juanlu@fastmail.com>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261204-zcrx-dma-debug-registration-v2-0-d1233d41a58e@fastmail.com>
 <CGME20261204230736eucas1p282d77d8ae9dbcf38ba8deea3114dfc59@eucas1p2.samsung.com>
 <20261204-zcrx-dma-debug-registration-v2-1-d1233d41a58e@fastmail.com>
 <1dd8a279-da6a-43f9-b4f5-3e82d60c8e6e@samsung.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <1dd8a279-da6a-43f9-b4f5-3e82d60c8e6e@samsung.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 09/12/2026 8:11 am, Marek Szyprowski wrote:
> On 05.12.2026 00:07, Juanlu Herrero wrote:
>> Partial syncs may search many hash buckets. Track a conservative size
>> bound per bucket and skip those unable to contain the requested range.
>>
>> The bound grows on insertion and resets when the bucket empties; ordered
>> map/sync/unmap lifetimes keep it conservative. Bucket locking orders
>> updates even when later insertions do not change the bound.
>>
>> Use the full lookup for overflowing ranges and retry failed searches
>> that skipped buckets to preserve diagnostic selection.
>>
>> Signed-off-by: Juanlu Herrero <juanlu@fastmail.com>
>> ---
>>   kernel/dma/debug.c | 56 +++++++++++++++++++++++++++++++++++++++++++++---------
>>   1 file changed, 47 insertions(+), 9 deletions(-)
>>
>> diff --git a/kernel/dma/debug.c b/kernel/dma/debug.c
>> index f5605ac800fbe..e9d72e7dc5e82 100644
>> --- a/kernel/dma/debug.c
>> +++ b/kernel/dma/debug.c
>> @@ -90,6 +90,8 @@ typedef bool (*match_fn)(struct dma_debug_entry *, struct dma_debug_entry *);
>>   struct hash_bucket {
>>   	struct list_head list;
>>   	spinlock_t lock;
>> +	/* Upper bound on live mapping sizes; reset when the bucket empties. */
>> +	unsigned long max_entry_size;
> 
> This should be u64 probably to match the type of entry->size.
> 
> 
>>   };
>>   
>>   /* Hash list to save the allocated dma addresses */
>> @@ -354,24 +356,55 @@ static struct dma_debug_entry *bucket_find_contain(struct hash_bucket **bucket,
>>   						   struct dma_debug_entry *ref,
>>   						   unsigned long *flags)
>>   {
>> -
>>   	struct dma_debug_entry *entry, index = *ref;
>> +	u64 min_offset = (index.dev_addr & ((1ULL << HASH_FN_SHIFT) - 1)) + 1;
>>   	int limit = min(HASH_SIZE, (index.dev_addr >> HASH_FN_SHIFT) + 1);
>> +	/*
>> +	 * Wrapped ranges and misses after skipping buckets need the full
>> +	 * lookup to preserve diagnostic selection.
>> +	 */
>> +	bool use_bound = ref->size <= U64_MAX - ref->dev_addr;
>> +	bool skipped = false;
>> +
>> +retry:
>> +	entry = __hash_bucket_find(*bucket, ref, containing_match);
>> +	if (entry)
>> +		return entry;
>> +	put_hash_bucket(*bucket, *flags);
>>   
>> -	for (int i = 0; i < limit; i++) {
>> +	for (int i = 1; i < limit; i++) {
>> +		unsigned long max_entry_size;
>> +
>> +		index.dev_addr -= (1 << HASH_FN_SHIFT);
>> +		*bucket = &dma_entry_hash[hash_fn(&index)];
>> +		if (use_bound) {
>> +			max_entry_size = READ_ONCE((*bucket)->max_entry_size);
>> +			if (max_entry_size < ref->size ||
>> +			    max_entry_size - ref->size < min_offset) {
>> +				skipped = true;
>> +				goto next;
>> +			}
>> +		}
>> +
>> +		*bucket = get_hash_bucket(&index, flags);
>>   		entry = __hash_bucket_find(*bucket, ref, containing_match);
>>   
>>   		if (entry)
>>   			return entry;
>>   
>> -		/*
>> -		 * Nothing found, go back a hash bucket
>> -		 */
>>   		put_hash_bucket(*bucket, *flags);
>> -		index.dev_addr -= (1 << HASH_FN_SHIFT);
>> -		*bucket = get_hash_bucket(&index, flags);
>> +next:
>> +		min_offset += 1ULL << HASH_FN_SHIFT;
>>   	}
>>   
>> +	*bucket = get_hash_bucket(ref, flags);
>> +	if (skipped) {
>> +		index = *ref;
> Nit: Can we avoid starting the retry from the same bucket that has been
> already checked during the first, failed scan here?

Hmm, in fact maybe it's simpler not to view it as a conditional "retry" 
at all, just an effective reordering of the search - we do one pass 
scanning just the buckets for which size <= max_entry_size, then a 
second pass scanning just the buckets for which size > max_entry_size, 
and in the normal case we simply expect to have found something and 
returned early before even getting to that second pass.

Thanks,
Robin.

>> +		min_offset = (index.dev_addr & ((1ULL << HASH_FN_SHIFT) - 1)) + 1;
>> +		use_bound = false;
>> +		skipped = false;
>> +		goto retry;
>> +	}
>>   	return NULL;
>>   }
>>   
>> @@ -382,14 +415,19 @@ static void hash_bucket_add(struct hash_bucket *bucket,
>>   			    struct dma_debug_entry *entry)
>>   {
>>   	list_add_tail(&entry->list, &bucket->list);
>> +	if (entry->size > bucket->max_entry_size)
>> +		WRITE_ONCE(bucket->max_entry_size, entry->size);
>>   }
>>   
>>   /*
>>    * Remove entry from a hash bucket list
>>    */
>> -static void hash_bucket_del(struct dma_debug_entry *entry)
>> +static void hash_bucket_del(struct hash_bucket *bucket,
>> +			    struct dma_debug_entry *entry)
>>   {
>>   	list_del(&entry->list);
>> +	if (list_empty(&bucket->list))
>> +		WRITE_ONCE(bucket->max_entry_size, 0);
>>   }
>>   
>>   /*
>> @@ -1072,7 +1110,7 @@ static void check_unmap(struct dma_debug_entry *ref)
>>   	}
>>   #undef DMA_ATTR_UNMAP_VALID
>>   
>> -	hash_bucket_del(entry);
>> +	hash_bucket_del(bucket, entry);
>>   	put_hash_bucket(bucket, flags);
>>   
>>   	/*
>>
> Best regards

