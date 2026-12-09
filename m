Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852248;
	b=ouHkrNXZKvFeEeioMVP2YOtZW67Lg3LiV1xcagGOQT3B3UqjUU3H/96PzQj4A4PQiQv/
	 nqgLvL51uvrbPS3YWaHcxobKpsgjk3yv1lWQ+NJ2VGPCCJdjywuAbnNIX1g1xcBiNz8M2
	 J5J0MHClTjE8HnjjfA/b+8bAlKz/lle9iRTlySgUMt6DjBV7/gs1X3LENb4pEYb0a0qKL
	 ax0+I/ijTQFuJtTRx/ab70i3Y//ek9PpbdlHtdl8qwMCZqkhvMlS50Rgh8Y7DX1TDTryf
	 QW5f8VBnJE6P48WQ7egqlzN7f20kl8IhQZWRg3cLi3eZ9WCyoKyxTagqnrNnpPqM3eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852248;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=gXwU08ysulykI2tpHQVSwqRheuMXPLObpw7VYXBaDgU=;
	b=RKSz1mM7V1EbVw9CDuvOugEoe8uPjVzWU8dKrcy3wF4XzfkWkXg9HtVdnQd5pu2V5zyp
	 Pnrc7J9rQd0kW7EIDDnN/hFWEdRE5zGBQ1UObBuKZgHMlNJ2WT2oLNZYscUj4i3h6v9Ue
	 v4T7DhSQohau1rJYkhq+IJTiBBauFuO2pQY4YlzfGU6OAihkV6kRsltPzA3Zs59xisjyg
	 +S1mCl27xwBpnTjhQ33/V8NqtstHzZB7oCmMK30XNkVWcCj6G/nEZu9ns/cWhsawIjEse
	 3ywSAbnY13ghyLJ4ZDNOSU9KVZk/tHAdR+aoI3cUf0CunHr83AiSpKDUHHE3EOOqu2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=V4xrzM7k;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="tePVX/fH";
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77475606A31D
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 21:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77475606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=V4xrzM7k;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tePVX/fH
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.stl.internal (Postfix) with ESMTP id BF4B51D000E7
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 16:37:26 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Wed, 09 Dec 2026 16:37:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796852246;
	 x=1796938646; bh=gXwU08ysulykI2tpHQVSwqRheuMXPLObpw7VYXBaDgU=; b=
	V4xrzM7kBZZWACzgIx01KwYdWTZhKkSinAXOpOKUHZnLwW5kBQWHpHzr6rp4ws4F
	1m4F4LBdhyKi7L3A4QC9XAZ4sowcZLvD78GGSbzcK5j3ODc/tLn24o3f8ZqsfmpQ
	JtItCcbxRRDStTGUP7fZ09yA1NxE9jD9Cv86vxfjLCgitZhLjI8N1wN//ZjIdYup
	Nrq78jXKzrgczBvntQt4RC0b8hB2t5cOwVxs2o+obCTv8v7FEq/uCnuKPXe968oV
	KSutQJ5DPTxqGz1gbNohhRoj87Ih08hO4oYipHeSdSFNBuNiIYqBP0F98uhPn0Y1
	SYnM65UkW9Fki6ArfJ2Y8Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796852246; x=
	1796938646; bh=gXwU08ysulykI2tpHQVSwqRheuMXPLObpw7VYXBaDgU=; b=t
	ePVX/fHIP6qzOrom9gwcdjr4KTNuuX4hjSWk6iGHNvvXiCDwZkbiVn63CxD4mGkS
	+uGn9PJ5lauagKMkD9qrtmPGOIoRxY1WrhvyDuOs7+z8tZ2CDKvDcl/Fy1582lm5
	NkHutUY4kwj7fC5XeX1ED+vZtAh5O7HHNybvDN7c8lObZqThRa9hnQ2IHwCaLg+W
	oFOMYAP4VBmTSokb4ENFXzGNcGKsNYpOKn1AOkI+eaTL2zrjBJuFAn+lcwcZvvUY
	2lyAtvI6J3mFWL/RPzEzmG+HnMraCy0MaCLQ4mPbkCtQkX6hcIHFDeecKmxABsu6
	r5+b2XsBVx+CSiKqJJmfg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796852246; d=fastmail.com;
	mf=PGp1YW5sdUBmYXN0bWFpbC5jb20+;
	rt=PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=;
	s=fm1:rsa-sha256:T/trxRZCcwm7ttbapuLf5hCfmi+ABvVnnTys99bDOE3Kotl
	Ne0GyRCS1jJPhYp4RkAbWut7UCLFk3XPOhZiooDcd3fibio/zx8maFGyFmNTWUsA
	Tai/cOPYHTuCI8cmu8BTKaClJ27MXfoiq0VErfZOttJyTas0xcYhn3FU6n7kvnUz
	Vp0scjOAWYhzD3NoAdmSJRycA3avJZPBJNqsxfgAZ+lJ56NN8+NqyGPgKsKdqW8y
	zNiuZe5r/LjKnm23AIcLZ65ZvG1UQSN6AzIJsgMaQsDqA4Wi2/qXP4Tb8zd+0uTP
	lfNmOV8/W4I9hVu2ouVOAgnz6AYyRBUknb9t5TQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:N8ivQh5JW3hfY4gLgUcbnVbw+7tTMGPXZBcp5Zc0fP4=:yyBErDZznOdtGjYGwTOEMxlNm6OIZjHHSEbXUsVPesg=;
X-ME-Sender: <xms:FcoZa4D9WLT_2VMD0XIM4nJL5oHQywOeFSU3Uc-bONjWxf6xPVUgaA>
    <xme:FcoZa4X9xEjLDE2-TK9KtMdrpGRw1T7R4lYHOjj8fQsdyVKn7N_cZgt5mjLBNsRkm
    0_7LmYnjLSe7-ii6UNJUPmpOJGtp7Mp7pantzdPOGX0sNMfTmePEl7U>
X-ME-Received: <xmr:FcoZa2ClgrHgsTpidNQ_TyeZAl2Iv2v8pokJgAR_XkUgkMerFhdboCcKFAsQkycuPv33RFl4_iqtUSyUaLI>
X-ME-Proxy-Cause: dmFkZTFLqOv9Q+N/BhXG5DPIZcnHHbZnOMQGBu1bVA4E9kuTi6bvkJdXMOQBhwkcA36QOm
    kGnHIUVbizxgfRhxgI1dmFRK2GAEyFxh/Hncw/H1C4b/ZA6C8g0Ti+V6011J5B9HUwl5bb
    MvkLgzhqGHp/yz9gSd4Z+zAo4tBoKcRrndf3esXNdXM/ec9B67poiaqpXh66vJu96RY8t1
    rlOl56DhSg9i+D4/gr14LcORQhcCPmgMuj8vwYdYSrlHyDjilDl3vBwcELNfkW5y9ukZfa
    +l2M405J9fHE4GQh74V8QzXAasrTEqG+xiAgLTLGGXah5T8pbZtF2Zz2FFJOctJBi8MjQH
    m7/eNKFtalMW/KxLVbsTZZaWu7WAEs/SOdL3VLfHTvqeYLVuzI+fGH1gdKxUHY088anWhP
    BRjalnpMeXzwxOfkhDY0WHQg8De53Awpk82l3kiV6aJeP01saR45aWAhBBIWYJMpYHos8m
    ZLHhQxxE22GT4MQCCOmAeKmpZzT6hDGqF2j+lY6JFGTeqNyS9Js7w5yOGxSYuyeMtmT2gF
    uG0CFOnEPVbihuNOc+r9lFfCy5EO13sJKCj9jETUJhAmBYDHEgWBgW6ogj+JMVQUAgvcJJ
    YGHIqt77M8rmtL6OPWoXn+sp8HMKkhEuPftpBAf+xl3C55ars8oD/KRTcXdg
X-ME-Proxy: <xmx:FcoZa7_3SvhmvsNgCXc7Y9eFT0tRhX0sPHzUJjGZoG9wOGO4V_YZ2w>
    <xmx:FcoZa9EpgKCoD6lHFc8T20kUgipJgxz8724NctqITqdJWw9oNLEDSg>
    <xmx:FcoZa5N6_GGrQ52wo9U5YqjNSW3ijtDTb_WaNrWRzZQjfn4dt0MGUw>
    <xmx:FcoZa3fVNqto-pAQxfAYiw0_SZDEbV1xdeiQPhl0DD-EEKSW_Usf2Q>
    <xmx:FsoZa4Ebo00DcM5ODY73l5HjQsX58_FeWwI3BtYGHvv_bksAoZsp2GAe>
Feedback-ID: i80b64ba7:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 16:37:25 -0500 (EST)
Date: Wed, 9 Dec 2026 13:37:25 -0800
From: Juanlu Herrero <juanlu@fastmail.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dma-debug: skip irrelevant buckets for partial
 syncs
Message-ID: <axnJ4HOc_uKPQ21V@devvm8761.dkl0.facebook.com>
References: <20261204-zcrx-dma-debug-registration-v2-0-d1233d41a58e@fastmail.com>
 <CGME20261204230736eucas1p282d77d8ae9dbcf38ba8deea3114dfc59@eucas1p2.samsung.com>
 <20261204-zcrx-dma-debug-registration-v2-1-d1233d41a58e@fastmail.com>
 <1dd8a279-da6a-43f9-b4f5-3e82d60c8e6e@samsung.com>
 <6d3e2fbb-e2c1-426c-83d8-f24f9024a00f@arm.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <6d3e2fbb-e2c1-426c-83d8-f24f9024a00f@arm.com>

On Wed, Dec 09, 2026 at 02:38:09PM +0000, Robin Murphy wrote:
> On 09/12/2026 8:11 am, Marek Szyprowski wrote:
> > On 05.12.2026 00:07, Juanlu Herrero wrote:
> > > Partial syncs may search many hash buckets. Track a conservative size
> > > bound per bucket and skip those unable to contain the requested range.
> > > 
> > > The bound grows on insertion and resets when the bucket empties; ordered
> > > map/sync/unmap lifetimes keep it conservative. Bucket locking orders
> > > updates even when later insertions do not change the bound.
> > > 
> > > Use the full lookup for overflowing ranges and retry failed searches
> > > that skipped buckets to preserve diagnostic selection.
> > > 
> > > Signed-off-by: Juanlu Herrero <juanlu@fastmail.com>
> > > ---
> > >   kernel/dma/debug.c | 56 +++++++++++++++++++++++++++++++++++++++++++++---------
> > >   1 file changed, 47 insertions(+), 9 deletions(-)
> > > 
> > > diff --git a/kernel/dma/debug.c b/kernel/dma/debug.c
> > > index f5605ac800fbe..e9d72e7dc5e82 100644
> > > --- a/kernel/dma/debug.c
> > > +++ b/kernel/dma/debug.c
> > > @@ -90,6 +90,8 @@ typedef bool (*match_fn)(struct dma_debug_entry *, struct dma_debug_entry *);
> > >   struct hash_bucket {
> > >   	struct list_head list;
> > >   	spinlock_t lock;
> > > +	/* Upper bound on live mapping sizes; reset when the bucket empties. */
> > > +	unsigned long max_entry_size;
> > 
> > This should be u64 probably to match the type of entry->size.
> > 
> > 
> > >   };
> > >   /* Hash list to save the allocated dma addresses */
> > > @@ -354,24 +356,55 @@ static struct dma_debug_entry *bucket_find_contain(struct hash_bucket **bucket,
> > >   						   struct dma_debug_entry *ref,
> > >   						   unsigned long *flags)
> > >   {
> > > -
> > >   	struct dma_debug_entry *entry, index = *ref;
> > > +	u64 min_offset = (index.dev_addr & ((1ULL << HASH_FN_SHIFT) - 1)) + 1;
> > >   	int limit = min(HASH_SIZE, (index.dev_addr >> HASH_FN_SHIFT) + 1);
> > > +	/*
> > > +	 * Wrapped ranges and misses after skipping buckets need the full
> > > +	 * lookup to preserve diagnostic selection.
> > > +	 */
> > > +	bool use_bound = ref->size <= U64_MAX - ref->dev_addr;
> > > +	bool skipped = false;
> > > +
> > > +retry:
> > > +	entry = __hash_bucket_find(*bucket, ref, containing_match);
> > > +	if (entry)
> > > +		return entry;
> > > +	put_hash_bucket(*bucket, *flags);
> > > -	for (int i = 0; i < limit; i++) {
> > > +	for (int i = 1; i < limit; i++) {
> > > +		unsigned long max_entry_size;
> > > +
> > > +		index.dev_addr -= (1 << HASH_FN_SHIFT);
> > > +		*bucket = &dma_entry_hash[hash_fn(&index)];
> > > +		if (use_bound) {
> > > +			max_entry_size = READ_ONCE((*bucket)->max_entry_size);
> > > +			if (max_entry_size < ref->size ||
> > > +			    max_entry_size - ref->size < min_offset) {
> > > +				skipped = true;
> > > +				goto next;
> > > +			}
> > > +		}
> > > +
> > > +		*bucket = get_hash_bucket(&index, flags);
> > >   		entry = __hash_bucket_find(*bucket, ref, containing_match);
> > >   		if (entry)
> > >   			return entry;
> > > -		/*
> > > -		 * Nothing found, go back a hash bucket
> > > -		 */
> > >   		put_hash_bucket(*bucket, *flags);
> > > -		index.dev_addr -= (1 << HASH_FN_SHIFT);
> > > -		*bucket = get_hash_bucket(&index, flags);
> > > +next:
> > > +		min_offset += 1ULL << HASH_FN_SHIFT;
> > >   	}
> > > +	*bucket = get_hash_bucket(ref, flags);
> > > +	if (skipped) {
> > > +		index = *ref;
> > Nit: Can we avoid starting the retry from the same bucket that has been
> > already checked during the first, failed scan here?
> 
> Hmm, in fact maybe it's simpler not to view it as a conditional "retry" at
> all, just an effective reordering of the search - we do one pass scanning
> just the buckets for which size <= max_entry_size, then a second pass
> scanning just the buckets for which size > max_entry_size, and in the normal
> case we simply expect to have found something and returned early before even
> getting to that second pass.
> 
> Thanks,
> Robin.
> 
> > > +		min_offset = (index.dev_addr & ((1ULL << HASH_FN_SHIFT) - 1)) + 1;
> > > +		use_bound = false;
> > > +		skipped = false;
> > > +		goto retry;
> > > +	}
> > >   	return NULL;
> > >   }
> > > @@ -382,14 +415,19 @@ static void hash_bucket_add(struct hash_bucket *bucket,
> > >   			    struct dma_debug_entry *entry)
> > >   {
> > >   	list_add_tail(&entry->list, &bucket->list);
> > > +	if (entry->size > bucket->max_entry_size)
> > > +		WRITE_ONCE(bucket->max_entry_size, entry->size);
> > >   }
> > >   /*
> > >    * Remove entry from a hash bucket list
> > >    */
> > > -static void hash_bucket_del(struct dma_debug_entry *entry)
> > > +static void hash_bucket_del(struct hash_bucket *bucket,
> > > +			    struct dma_debug_entry *entry)
> > >   {
> > >   	list_del(&entry->list);
> > > +	if (list_empty(&bucket->list))
> > > +		WRITE_ONCE(bucket->max_entry_size, 0);
> > >   }
> > >   /*
> > > @@ -1072,7 +1110,7 @@ static void check_unmap(struct dma_debug_entry *ref)
> > >   	}
> > >   #undef DMA_ATTR_UNMAP_VALID
> > > -	hash_bucket_del(entry);
> > > +	hash_bucket_del(bucket, entry);
> > >   	put_hash_bucket(bucket, flags);
> > >   	/*
> > > 
> > Best regards
> 

Thanks to both of you for the feedback and I will incorporate it in v3!

-- 
Juanlu Herrero
