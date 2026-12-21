Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887704;
	b=gYnFYgGL9+Kz8YkPVmM1x8E1qHiZ5EwazsvGrWoFHRVzhHYrIXliaSAdC/liqxWM5INa
	 zCtSAt9CL1cGKzc09M7pG1flPyJFr1l5lxD9fbAk37ZhNuWQ20TfOzRUFnGxxmIqZ7mVQ
	 jRyJhKDaacKaicaQzsZ/A/74s0kdtsgCP+e0/HNlIQjxaTjA/0sLIoqjaR/1y4LiINHX+
	 Jq00n2UnQvYkwLo/3Ou1Bqq1DIXEiHTZbEP06jBOPKp8IwhJ1xZ93ZwLBA5cWqKk4KbRj
	 XlPYgO0YJKUUBbKnlJY/Dp6t50yfw7ILJLtv5Aqmy2R6UM6jU/pU6Nsex2Wkx7IpKMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887704;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=wHvGfT+nrIPl/jpOzibRBs3C/dIIVKOuoeEcZvpO5g4=;
	b=pEh8waglx1oOkS/zuqVVBJd5uEMMj083ScJxyal4pzvycwinmaoZwB91AW4eTStHG0uH
	 4ujrhP4rupZVhP+w/1+t+4Pc/ckC/8f+WLUkfH0eoflfZ/CVaB+a+8u38B6p8yhS3Rv2v
	 vTo3NRhr4Ppqg3QZDMlQXq8WpyZ8dXkgmN7bNnElB+49hzVxWfn618a4bTB/ZsOskgGhY
	 PNO8ZbhU6xdy44VkTTC3Iofy4N3nG1wFNGvvvaiedWVFx4EFaJoNLb7XPmuQJ9NZK66Zw
	 jwN31oGz6aIXAkkWTqnS/LSQ7D3JX0DVyYcVAzGBFWtUixBQeCzAmzmCeatPNbhW/AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=YFUc3i1Z;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3BbOYJWb;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 817D2606A31A
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 21:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 817D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=YFUc3i1Z;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3BbOYJWb
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.stl.internal (Postfix) with ESMTP id CACEE1D0019C
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 16:15:02 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Mon, 21 Dec 2026 16:15:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797887701;
	 x=1797974101; bh=wHvGfT+nrIPl/jpOzibRBs3C/dIIVKOuoeEcZvpO5g4=; b=
	YFUc3i1ZBqExyqetTkmXag3WLd856Z7vvFeeZ55VV36NszznlgrIen0NbSotraih
	RBqf5XX7teWyCUt0vw2wugD/iVDhQ1Ak5V522AWc3WAnxejVU/iXK5fnQWyT8Fcw
	ewGZK9c91MP3+BkGdWrKVwp04q0NMAKxJgk1I+rss/l9OYGiY3osRBC8nicBXeBX
	onD6RUkQ4sGtNboM+/aCs/FdzysuhstxlNlQ2J9naCcKixP9I67ccDgliKj1IKga
	l/ST9K9MQUNOtVCTQSexYZr5x1FqNnQ6Yb8HWrXFOUQt6qZB9fQ33cCYIZe2h9Hq
	uDHC+oALumD9KCKstxpA3g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797887701; x=
	1797974101; bh=wHvGfT+nrIPl/jpOzibRBs3C/dIIVKOuoeEcZvpO5g4=; b=3
	BbOYJWbcXFNBuYV9vf+QBsq0saxR5AaBitiAmKeHXZen71DMMJZ3dVl1c4UpwAeG
	7FmQtc0QUvz4Ct+jv94ZhekelVARKqq3cdcizLSoas1lKdZcUwo5aWL9+fVjgKna
	W3Q0tnEgfdkREaf8nVkDUolEgQVftMyBD1UFQSwUzRhz+/77Dk0nOOKSzUvkbmYw
	3zPl0Xeour6hHnPfvj+PGB2aJn2Zk4k7m+lFHKY84U2/SQXnRoIxQRit7xL3lWlQ
	1TIBcuXWYTb7pK1DgDNruiRrpNJiHtVT7gqbctdiqxoAA7NyL7RtVd/FgKjH9S/J
	UGGtEsEP3uERJNqYPXPtQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797887701; d=fastmail.com;
	mf=PGp1YW5sdUBmYXN0bWFpbC5jb20+;
	rt=PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=;
	s=fm1:rsa-sha256:bEIbByon1G8tIeyXGTjWB82hFjV77OBUMHBMXXd6w5HWzpZ
	JTP4KYzX8CcdpVjfC92ghf84RHZAoz4aXSbi1xRcfuO9jfB8jz4gvUw5cOWa+OBQ
	RCiKNAlzun2FR8IBa3ocgTJq4XykPeDofzbgzcUVHS4fAnW3ZMeyn1BcldXv/X9O
	2dQa0RrmnTC/5NB0GzAKdvmh9wEbiJ/PTIxcRjVRrCA7ARet+KkGqxd9wvEDp5Kp
	ZafqYp3rtB1Iss8D+Rwm1r0lw6DvbE+1tfKQE0nAKIRoyh38cToFZvOIfFOJlkBg
	079Gdp7lQ7O5ntFZDu5zxbrpHlPyilzhtQ8OGuw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:9GqUPh4eE8kaWUyDTdEsULPA+EUy1v4mEm+cDAjXapI=:yvwB756f0s47MrSgJjaAchew1eeUX/O+nsxUXHgcZgA=;
X-ME-Sender: <xms:1JYpa5v4P_lVV-a5als4kCXXDAa4IQKo2MmVSipUJ4CwO8A7R6EYuw>
    <xme:1JYpawQqnAtbI_YVJm2ONR24PX0bnoF6QLfFPOpl7ob54HtyUoKBGtWznYcTI7eka
    0qwhdGkW0vvChYP8NT5JL5R5AOwQJuCnfxyA2hdWyOpCfYcFi_dzwwh>
X-ME-Received: <xmr:1JYpa3OxLiBTEXvpR3eaX-DGakZG-dOkLgBrceFiIePS-ihHx_u41VjP2FnuzplomVWlyH6dAIbeznwTV_k>
X-ME-Proxy-Cause: dmFkZTFG+gMSZRd2Jtvyv+WSD9fkiOM/+JZ+xhsri121biJ0HyK0FpZkeu/7+GVy6PmTJW
    YWnh1tGJ43z3uZ3ZnArCzx+BPbM23M1AZnOD1nfHTA6R8fNe6AVkLRVfLRDkUu1cHV8Iwa
    4IO7uUD1jY7mQeEwd8zBfuQiCF3/dXJXS/z+wmbI/mTixyFdKJ2EhBzvJr12oWDquOAEAd
    EUvSQuXZHsQ9hzIYgYQKkEyFKh7PuKEKyFBjNiRVXjAS0INR2MuRnw3sE8uvZBrJa73XNS
    nIpAPlTUTHOILK1IkibS+nk2ypNVzfFCejV/PK7vpbYzRQaBbcEtL+v+fLnj3Zfyz290pg
    2Y+mt6KbyKbEDDos7DJnjXEryGkplGALo4Je2Yz5SDoSYVJFErSuEYeFQildfvWyf67BMa
    RLBO3ow3YyJ+U7X76aU5PGFT9PLripyZ4RskmGetyPH5MtbyjHlpjqiyoc83cj7sgcUpvv
    orGHGTGvUQI2rGDTQ41R+3Fg4bHzKxWRZ9R/XRtsQoutsDE//m4a/GQcC0Qq/E55XA7BXb
    3rxJTudWpbqQ+ehciXGKQV8CQvpWwfmIUwIW4MCWoNx88JWC/G5nNs6A+XQCznfti+HFs9
    Szemu40Nxgz+IUrvwtV2CSlLBp4nUtNOD7ErMMnXFwaJb0VZ9FYV4giuRRiA
X-ME-Proxy: <xmx:1JYpa9Yt6UXmwmzkRGrPn9u6zRWuK8Ctz4nkyMlRtrEtnqChpkEy1A>
    <xmx:1JYpa5zbqaCpUNFsGe5xuK-q9gQEEZF-QfLv2NOyu3mZU3pFNOMY1w>
    <xmx:1JYpawKQndr7wZhAXMY6-IyNteakVgcIs4pmJ7PUbhbKCTnT8JeQHQ>
    <xmx:1JYpa7qvYsUO8CP4bC7YoGHioR1LlfSzBi_CPcAEx6lKAROldD3b0Q>
    <xmx:1ZYpa0RT0NhsvzO3tDSzIw6-ZPZV4MHiO2g275m3Ez0QaBI9DSjFKkQe>
Feedback-ID: i80b64ba7:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 16:15:00 -0500 (EST)
Date: Mon, 21 Dec 2026 13:15:00 -0800
From: Juanlu Herrero <juanlu@fastmail.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dma-debug: skip irrelevant buckets for partial
 syncs
Message-ID: <aymVZlK_Hr49TLh0@devvm8761.dkl0.facebook.com>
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

Actually, isn't this vulnerable to another thread removing an
overlapping mapping between the two passes? Rescanning from the
beginning can then find the still-live mapping.

I've reproduced this locally: v2 finds the mapping on retry, while v3
returns NULL. I'd prefer a full rescan to checking only buckets where
size > max_entry_size.

-- 
Juanlu Herrero
