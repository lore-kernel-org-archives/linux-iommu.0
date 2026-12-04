Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425660;
	b=3V6lKLE/SyxOVXncYHz3Hs5IHl1F+/Ugoy8mGypi7nsy3gVnCSXqMJnqCzyiQu8TEp8H
	 KPjIaH2GBxhm5FxISD+bjmSho2dMsBkjLiUou2ZSDJ65gEwI/2an1dblCPf3m8tpdWmoj
	 QPkFHMY8dNs3IRqnKyLX58b3WetXOLo6Dax+xFtoqgnxll76MuKUVvYM4vZ+u2eiQS/Ic
	 HbuGkQIxHNztTmmS8wlCKZgqMWfjahd5TwGppe5UaazK6cjOB06zr1B2Nx6MDDwwj1PqR
	 IubS8elIoCRoOwjSlG6da2XK1fJtm25TIK/ncFnAW6X38GAesrFs+urhuacGa8T+iJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425660;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=LUH10vTvJL2GDE9Rzmd/vCFHxtOTQUo4mhTF0Q3ehn0=;
	b=Scg8QBLW1scGocwTmDSvZyA2MhzIRLBhkITE2pnCnn1JvKo8y3+9+55Rh7yj35jxhIrt
	 r2x0NC77XMh/hFe7vOA//4OIrtvYLawxPqpYJCCxWMARLkdzt20A3foC+FFnzxl+tXrad
	 ax0552r45uJLfYLMFlcmODQosJMd8xkj77yaa8utC/OpYn6ivF33GRJ2qrNhBAclbTC0Y
	 IxcRVOO+8XPADxxqcJFWOP6RKx44NzkafvVPIjquHMBW9KQ+MJfkWMkVcaCfh87PXelbb
	 Yo2zMxiRhQdQiARSScmcqLxHAeCF1IMwSO2NLT+XjzMzBHscmh6u78mR7suayH2DMCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=W4K0K5DZ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=boDNxklM;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F172B606A6AD
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 23:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F172B606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=W4K0K5DZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=boDNxklM
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 75E6F1D000F1
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 18:07:32 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 18:07:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796425651;
	 x=1796512051; bh=LUH10vTvJL2GDE9Rzmd/vCFHxtOTQUo4mhTF0Q3ehn0=; b=
	W4K0K5DZf4+9YKu5Et8JA1wggreWDzBizlGTLYnuS/dTNQL+dua0ETrZt3dIY4Jl
	KrvixaDeNQwz2rngGRnKs96iZLbW50w3KhdiKN+Scrfrm0iQJHdOXzlB8Vu4PEBp
	6/ZV0YZ59uY7Z/OGgCmdAjLfCgzfMtT+FbTZVpzccrsSBEag56uQjEc3JFgltJFR
	Dd++qPxWH2P55hD+7b8ZLfiN9V5KbnzRBlRGzmRLP4As6V5yazBLd1hyx8Qh6RxO
	WJNaEEb4UylxktRUVDUhL/7ggaqJ3YUC9L+PRRET+B0E2dpAPvOeg+n33/jKO4CF
	wMKetaSaOEBA/UErGXpdIg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796425651; x=
	1796512051; bh=LUH10vTvJL2GDE9Rzmd/vCFHxtOTQUo4mhTF0Q3ehn0=; b=b
	oDNxklMbOIxixp05P6KEhb0DiaRH5pnMJCQpk24LRVraSc7XqeolMLXE2PiMRMHa
	rvjYalpYef2JHiBOEi5+RSotyfqSEiTwtQifvZupuzyEdydyzsvtGmtU+vwy70Qc
	dSmWg8C9XzJLbeYFqqYY6km/c0xBeXxJ9NVfi56zGHXFV+SXyLVAi8OT783U7E2y
	p3pv5SmRGeSTIBLcTCyhlBxKwitT4afZRWgR6/W9EiuyGZSxDu2RG6bxA6wMdI4P
	H6rvbcraZM+Dq682V4ov3UgJjPsOGtvRZb8KxIjl2SR4BzJIFhtUUB57VbxIcsNy
	6fo7j5MHMihR2cR/Acm9A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796425651; d=fastmail.com;
	mf=PGp1YW5sdUBmYXN0bWFpbC5jb20+;
	rt=PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=;
	s=fm1:rsa-sha256:Hk/YOwdEi/e6RV0rjrpZDG9JqP9LdMG8lrTYpDHMCzVYJEB
	IU2DyDv6UTsmVLgwns1TP/DWtYzOXD3ARg+7RZp5rvUBRZltps5rREkBPCaFpUnf
	n8plxyYaJCbq/rhu8V8aniPcs4jvpN489DpSZoK8oHN/8+tcKkdWYvAy0LCHZEsr
	krAIqIuIUN/HIdGXjwPwZ6kUp5qMoo4VQlFggE4a+S0WrdGRmeKgFnDN0MTE0gwl
	uJ04u5vE9SUTrOKXnj61Jf/sAnDNJRFXBoJwBxR9W0Wt6lPGOg/fOo9AnszFvI3p
	sP13FS4jGTw1zJsmPvv1F0a4jgSQhLLXKWPQc9w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:1QaqU18k7JrdfLKsyFLhSV1jJXofqfpwOce8wOsXkOY=:WFES1p+xhpQeWe9CSp64ENVaZaCHjw9NtNE0B/+1Oqg=;
X-ME-Sender: <xms:s0cTa6KFkKgn46Q8CMOb10ewFgplcurFedqv-Tbuni2Qg6nAeo3JLQ>
    <xme:s0cTazqckdC2JyxcN-_szqW53OJtkN4VvOb3J1wa44lQS9emeKYBhJ_tl6HDy_kEs
    mcsHw8b3-xjM2dovwtd3gSAGWcwNOPl_9WPlsMPyMISPBiSXwPP0WFY>
X-ME-Received: <xmr:s0cTa6xd6Sb_YfAUb4DSiKCwGaXx7Ev1aC8lsFLpCbTFJ40Sl-Cj5ugStlMfZdwlZZZmCxiUYcz1s2iv3rM>
X-ME-Proxy-Cause: dmFkZTEDJ48xcOea6SPaN2OwfeOb7olFUCI+UGYCsnLAE19UWdj4/bRey2May0GIhpKLx8
    LrxxNtN7TZV7C+P9RZD0fMGqQ+ko3h7NdAcJCij2CU+iiRRUalNzx5LeG33I+UuS5OtfIV
    W8c3NNKTP+2jZzTZ3Mry9o3BFB8Hq5iRUoYZWTXj+tLXqA10l3iPoDf/jXZXqIGv8IosFN
    Qr2/SJR7aQo5zL0G7KtUPWRuHtSeP5qgteckZZrGOgP/YEFlz5covtXLADrTkW92izeVIC
    CJlpx6JMAsIKqBSqRiFHbInGvzhPzngX5RgZN5QkXgmYSBHmOM7Qc2BIWU32s+ITVIRgVt
    FtufPX2S2IXVwjw2I3NqCGow9KB6Tui1IVr86aSWiNIsLsVDQRDa68UfKOsoGFw0y03hvH
    ivcIa4zv9baChA+qwS80OZcd9xdFEnjDA5Wtk0bq5G0T0MOacrHY/FnObqHQiP4vL7tH5F
    wUhmGjsWPwqjvHleL9qukx79drzD8RDDKmgqw0CXr9397IOlDxrmRszOMJbGUIdJ8GttKB
    cWNlxx7zZoxcYq5ealMJ2LVvZWhQRh+Cc0hYEV4UN3ozjUHWi271aFXIRPom0szblcq1TH
    MC6/6ipMmTLGO43s5yCv0Y6S5gTD30JZeL5mQ3DKRGc21EWzmgIrC6Sl+JeQ
X-ME-Proxy: <xmx:s0cTa_PDEcIbgf8FJDGJUi9wds_BB-blqzUjCGo_l6QbsgPeuacAlQ>
    <xmx:s0cTa34I2kukEVGxwIPvxfqslSJACy9FMovAW2UroXGScnRta6OUsw>
    <xmx:s0cTawkTED_sYPzlnmbhQW9jGzvGrmlm9IKvIA5RaO7UWi0Xqr2MFQ>
    <xmx:s0cTa4SLAe4oqglRAhwF82w2XYZ8AE-2QGFaMeKqecSphd3-YNoIRQ>
    <xmx:s0cTa4FNgEbOqo5Pb6V_9zEOCs9PQXvk2p3yb37SYaJjIABTU0Olb1Q0>
Feedback-ID: i80b64ba7:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 18:07:31 -0500 (EST)
From: Juanlu Herrero <juanlu@fastmail.com>
Date: Fri, 04 Dec 2026 15:07:18 -0800
Subject: [PATCH v2 1/2] dma-debug: skip irrelevant buckets for partial
 syncs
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
Message-Id: <20261204-zcrx-dma-debug-registration-v2-1-d1233d41a58e@fastmail.com>
References: <20261204-zcrx-dma-debug-registration-v2-0-d1233d41a58e@fastmail.com>
In-Reply-To: <20261204-zcrx-dma-debug-registration-v2-0-d1233d41a58e@fastmail.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Robin Murphy <robin.murphy@arm.com>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Juanlu Herrero <juanlu@fastmail.com>
X-Mailer: b4 0.13.0

Partial syncs may search many hash buckets. Track a conservative size
bound per bucket and skip those unable to contain the requested range.

The bound grows on insertion and resets when the bucket empties; ordered
map/sync/unmap lifetimes keep it conservative. Bucket locking orders
updates even when later insertions do not change the bound.

Use the full lookup for overflowing ranges and retry failed searches
that skipped buckets to preserve diagnostic selection.

Signed-off-by: Juanlu Herrero <juanlu@fastmail.com>
---
 kernel/dma/debug.c | 56 +++++++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 47 insertions(+), 9 deletions(-)

diff --git a/kernel/dma/debug.c b/kernel/dma/debug.c
index f5605ac800fbe..e9d72e7dc5e82 100644
--- a/kernel/dma/debug.c
+++ b/kernel/dma/debug.c
@@ -90,6 +90,8 @@ typedef bool (*match_fn)(struct dma_debug_entry *, struct dma_debug_entry *);
 struct hash_bucket {
 	struct list_head list;
 	spinlock_t lock;
+	/* Upper bound on live mapping sizes; reset when the bucket empties. */
+	unsigned long max_entry_size;
 };
 
 /* Hash list to save the allocated dma addresses */
@@ -354,24 +356,55 @@ static struct dma_debug_entry *bucket_find_contain(struct hash_bucket **bucket,
 						   struct dma_debug_entry *ref,
 						   unsigned long *flags)
 {
-
 	struct dma_debug_entry *entry, index = *ref;
+	u64 min_offset = (index.dev_addr & ((1ULL << HASH_FN_SHIFT) - 1)) + 1;
 	int limit = min(HASH_SIZE, (index.dev_addr >> HASH_FN_SHIFT) + 1);
+	/*
+	 * Wrapped ranges and misses after skipping buckets need the full
+	 * lookup to preserve diagnostic selection.
+	 */
+	bool use_bound = ref->size <= U64_MAX - ref->dev_addr;
+	bool skipped = false;
+
+retry:
+	entry = __hash_bucket_find(*bucket, ref, containing_match);
+	if (entry)
+		return entry;
+	put_hash_bucket(*bucket, *flags);
 
-	for (int i = 0; i < limit; i++) {
+	for (int i = 1; i < limit; i++) {
+		unsigned long max_entry_size;
+
+		index.dev_addr -= (1 << HASH_FN_SHIFT);
+		*bucket = &dma_entry_hash[hash_fn(&index)];
+		if (use_bound) {
+			max_entry_size = READ_ONCE((*bucket)->max_entry_size);
+			if (max_entry_size < ref->size ||
+			    max_entry_size - ref->size < min_offset) {
+				skipped = true;
+				goto next;
+			}
+		}
+
+		*bucket = get_hash_bucket(&index, flags);
 		entry = __hash_bucket_find(*bucket, ref, containing_match);
 
 		if (entry)
 			return entry;
 
-		/*
-		 * Nothing found, go back a hash bucket
-		 */
 		put_hash_bucket(*bucket, *flags);
-		index.dev_addr -= (1 << HASH_FN_SHIFT);
-		*bucket = get_hash_bucket(&index, flags);
+next:
+		min_offset += 1ULL << HASH_FN_SHIFT;
 	}
 
+	*bucket = get_hash_bucket(ref, flags);
+	if (skipped) {
+		index = *ref;
+		min_offset = (index.dev_addr & ((1ULL << HASH_FN_SHIFT) - 1)) + 1;
+		use_bound = false;
+		skipped = false;
+		goto retry;
+	}
 	return NULL;
 }
 
@@ -382,14 +415,19 @@ static void hash_bucket_add(struct hash_bucket *bucket,
 			    struct dma_debug_entry *entry)
 {
 	list_add_tail(&entry->list, &bucket->list);
+	if (entry->size > bucket->max_entry_size)
+		WRITE_ONCE(bucket->max_entry_size, entry->size);
 }
 
 /*
  * Remove entry from a hash bucket list
  */
-static void hash_bucket_del(struct dma_debug_entry *entry)
+static void hash_bucket_del(struct hash_bucket *bucket,
+			    struct dma_debug_entry *entry)
 {
 	list_del(&entry->list);
+	if (list_empty(&bucket->list))
+		WRITE_ONCE(bucket->max_entry_size, 0);
 }
 
 /*
@@ -1072,7 +1110,7 @@ static void check_unmap(struct dma_debug_entry *ref)
 	}
 #undef DMA_ATTR_UNMAP_VALID
 
-	hash_bucket_del(entry);
+	hash_bucket_del(bucket, entry);
 	put_hash_bucket(bucket, flags);
 
 	/*

-- 
2.53.1-Meta

