Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425660;
	b=aceB4NvLtqOR6zv3kHVQFfiriFEiOL12cTAA9u8Hr7bDKBIlculBhB4+I5ITxA08SLLb
	 8WTLsRKGJ3F1ZznF47oHvYvTM4mmpBzCxx6Gfwqde0RyBU4TKh73x0SS3d2ql1MgviuqW
	 CRAr8k/U1n+eSNLT+P5Zr56nY8xz5MJG3luu+NZNwqIF0kFr1PJOoC+xqJB3zmSAhVv5f
	 hbmbOP1QiNjID0/KvOnHKbIt/wIOBA8oYhST7jb81z7cM+VXOi8XYf4Pt3Km5pCHaxDuA
	 6q/jB3YULcAp0hASsCAytI4/avznzLTw6NWzf90rcCA5H6RnIpwa4FwfLVf/H2F8ixQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425660;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=a8Cls81yeOpgiHESqqqxLQ3TuzAkfrT+YufC4LpMnSg=;
	b=AKJtBLmSUbAhfd5njN99+len8lKg/VMhQTfmUsLaau8HRcEv9IdpAmpbIUm5rM+0kj4V
	 EXobfEwsUFVuh91nSOQSI7JDLMg7LalfuyML/u7nLnTVwyFjut4sc9oRWM3P05pTt3tXr
	 HcI6lqDYrPBBhsMdK+aaUPHh8r2RrmzKeTh1lqt9x+9/dJg2BAHiYeJ5BUh8ybaWEFIMT
	 fMtfX1s9bJQNvNKaigs/30DhmNiCITo8ANZb41NHN//iuuL8P3/c2aVMNuwU1GionoUEG
	 MeVnEZqmEs3tYYML7FyOgX6T1ftFkVwQmJSq97yHkL818vxjc1VyUirXGP3yJHlrhYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=DfDUCVEg;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yPmUzdLw;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D9A606A683
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 23:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D9A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=DfDUCVEg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yPmUzdLw
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.stl.internal (Postfix) with ESMTP id 08B511D00043
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 18:07:35 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Fri, 04 Dec 2026 18:07:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796425654;
	 x=1796512054; bh=a8Cls81yeOpgiHESqqqxLQ3TuzAkfrT+YufC4LpMnSg=; b=
	DfDUCVEgJUAqywoUMi/fGNs855fJ0+bPt9iHSpggr4kOKnzKXHVb4GWA0D+9XquN
	5gqKWRC6zflWFSh7iH28Y70WHW+9hmTM3tW/H5+WS2VDtnmoGG4j3JiW9lDOuU4W
	EYSehdLVgF7ML4RIbHsgvOOVPBlrvaQkITJQjCiTESvTWfVWywiHNkpbbnOelQbe
	ntloZZ2SIi1g34lQk36SEYmayWmsi3A7PArh6y5IPIctTh0G5TGa8SHjig344TR5
	WzmZ9vjlIjlGcL88KJVraUvpMNf27w5nK0ev8xMAMg3Obm9cirKQ6DMFczq8gNiY
	tFCy4NhinC28DM3WpOkCRg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796425654; x=
	1796512054; bh=a8Cls81yeOpgiHESqqqxLQ3TuzAkfrT+YufC4LpMnSg=; b=y
	PmUzdLwE4r+qfyE+0MTuoYok/MuXwiU7TjUDaoRIFfBGzHoAuy5eYw6yOmVIDk8j
	rEzTZDANoGLzIa8ClBryw3IA9xtlEuZ91vlEpHWmDUVSb9ONU6A+31ObZy4EQ79T
	OtZpX8VD7XQnhFJO7BaD20dUMmjiylwq9mhaijNePc+TOQRwIGnA6h/OX94Vjpe8
	72ABU01CHzcXbzPmvos2EdCCylFSfBn9wBkaT3FInsg4/ZBO8Cs3LljWJuPTYqYu
	uLTpmgH+xFcjVssbSl5kahmQNih05foYij44DT1VVKifUJMOv+a76p+wQR/KHtTZ
	SYxVlXI+ocW/FrtWeAr2g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796425654; d=fastmail.com;
	mf=PGp1YW5sdUBmYXN0bWFpbC5jb20+;
	rt=PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=;
	s=fm1:rsa-sha256:C3pQvMG6xBC9OBCuw1l9WF0Wa9mwpeQXprGf9NiZPQt2RjC
	JOCuZGA/Ni2PSINaNuMmQZ4oJnllBQIwykUDR+3fnd3r3mbGikJc4cELdKztlRVS
	s3LTkZyUFGR8dogGCNmCDFAmWoPTDZ8o1ZanOQBILg+6yUIXr1p3oDw0Z/fim3P+
	NqcjwwnaZEKlwBHShdXEdBD3jVWssfye/0MAidFiO4YyjrjGSl0/NDTIzj7YE/Pz
	nPZQGBaUtx4XXfLiZB7A29p7RUcY4NJI1QzrsPqxcYH2U6zDffjzQ7weWvkJ59gR
	vq/9dS4gD8xO8lKp1m6mW/xy5IU1tMec9zCf00w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:qQEuVZHIDoCFkJBm+945iVkhUj4b/1sH3zMDk7jWux4=:h/iTCO30nZAMPY2y5TnNRGFpwCRL5+qVvhdYOiHVNQw=;
X-ME-Sender: <xms:tkcTayRwjvJubYLScxQuY8WfyOMljRLvCcoeFq2M2x0ZsV8-nqwL4g>
    <xme:tkcTa5RBN17--425DkdXs3ip6DP_cIaDIxXhbNN2o2syEdrYtXEguAq_nnHXlRGPK
    l_hDOmpl-hrs07Kgza_nOT7KzWW66_-nlDhpYLYu3lrKBwEGiHmztpe>
X-ME-Received: <xmr:tkcTa_6g98MxzH61-TYwdEAvb0gcoc_sawlK24u54k10JYh53hlnVdVUMRirogFXxOvtW0TVInn01EGdAbVq>
X-ME-Proxy-Cause: dmFkZTEDJ48xcOea6SPaN2OwfeOb7olFUCI+UGYCsnLAE19UWdj4/bRey2May0GIhpKLx8
    LrxxNtN7TZV7C+P9RZD0fMGqQ+ko3h7NdAcJCij2CU+iiRRUalNzx5LeG33I+UuS5OtfIV
    W8c3NNKTP+2jZzTZ3Mry9o3BFB8Hq5iRUoYZWTXj+tLXqA10l3iPoDf/jXZXqIGv8IosFN
    Qr2/SJR7aQo5zL0G7KtUPWRuHtSeP5qgteckZZrGOgP/YEFlz5covtXLADrTkW92izeVIC
    CJlpx6JMAsIKqBSqRiFHbInGvzhPzngX5RgZN5QkXgmYSBHmOM7Qc2BIWU32s+ITVIRgKX
    PLXIRyqLb+s2kLWAPydApmT/Yk6btn3GpUwl4Wa8zN27YHA8+/PWvBWbXWGdjlEa71fwQ0
    9nb6zwc7HmKKtPjvIVS647UMEHE852zvZuidWo8FkJJKOCBM+j5ZfC0n/tXcryRNymrJVt
    8lPJQLsw2H0WLxo6PhA7PquD4thEIaBcK7eo/wjzEAaZhexv7uzjNwrumEej/I9ZuC7V8d
    vSLHsfb9s+1WUsSTXhLMnbxO8HcHitSExLw+spCPPsSMFE+Lz8F4Sryppt9LPYfcIpEXsi
    NczNEVe9avK1jOGg9sHCaXwmZCj/vMciJMm2ZbTh2DoNFFHiKILiG2eDg4sg
X-ME-Proxy: <xmx:tkcTa90ZOJ3rrbexwiAQgpoqNjU473u_FJg9ZLZIilJgl8TxoK6DYA>
    <xmx:tkcTayDZFCw_ZxCAOUzYskEPALGbqbnjFhMAYytnR4Acz07BRlWZqg>
    <xmx:tkcTawN05GD99kf7O1snzd4MOzD0QAU7Q8AF3SL-uej6-7AhiwlL_Q>
    <xmx:tkcTa_ZxB1cMQ4DfJioKVI1iRUdKLqywXxAOGCa15qaptSLCsOC1Iw>
    <xmx:tkcTa-tuvDCoitShJFJ16d65RU5Joe3oXD3jlkX5Oo8WAfikevn2peRf>
Feedback-ID: i80b64ba7:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 18:07:33 -0500 (EST)
From: Juanlu Herrero <juanlu@fastmail.com>
Date: Fri, 04 Dec 2026 15:07:19 -0800
Subject: [PATCH v2 2/2] dma-debug: test bucket bounds and sync lookup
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
Message-Id: <20261204-zcrx-dma-debug-registration-v2-2-d1233d41a58e@fastmail.com>
References: <20261204-zcrx-dma-debug-registration-v2-0-d1233d41a58e@fastmail.com>
In-Reply-To: <20261204-zcrx-dma-debug-registration-v2-0-d1233d41a58e@fastmail.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Robin Murphy <robin.murphy@arm.com>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Juanlu Herrero <juanlu@fastmail.com>
X-Mailer: b4 0.13.0

Test conservative bucket bounds and sync lookup across invalid sizes,
overflowing ranges and hash boundaries. Verify full-search recovery
when the bound is underestimated.

Signed-off-by: Juanlu Herrero <juanlu@fastmail.com>
---
 kernel/dma/Kconfig             |  10 ++
 kernel/dma/debug.c             |   4 +
 kernel/dma/tests/debug_kunit.c | 223 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 237 insertions(+)

diff --git a/kernel/dma/Kconfig b/kernel/dma/Kconfig
index c73f28073aac0..bbfbbfeef10a3 100644
--- a/kernel/dma/Kconfig
+++ b/kernel/dma/Kconfig
@@ -291,6 +291,16 @@ config DMA_API_DEBUG
 
 	  If unsure, say N.
 
+config DMA_API_DEBUG_KUNIT_TEST
+	bool "Tests for DMA API debug" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y && DMA_API_DEBUG
+	default KUNIT_ALL_TESTS
+	help
+	  Enable KUnit coverage for bucket-bound lifetime and partial sync
+	  lookup across invalid sizes, overflowing ranges and hash
+	  boundaries. Check that the full-search fallback recovers a
+	  mapping hidden by an underestimated bound.
+
 config DMA_MAP_BENCHMARK
 	bool "Enable benchmarking of streaming DMA mapping"
 	depends on DEBUG_FS
diff --git a/kernel/dma/debug.c b/kernel/dma/debug.c
index e9d72e7dc5e82..42872285c8321 100644
--- a/kernel/dma/debug.c
+++ b/kernel/dma/debug.c
@@ -1681,3 +1681,7 @@ static int __init dma_debug_driver_setup(char *str)
 	return 1;
 }
 __setup("dma_debug_driver=", dma_debug_driver_setup);
+
+#if IS_ENABLED(CONFIG_DMA_API_DEBUG_KUNIT_TEST)
+#include "tests/debug_kunit.c"
+#endif
diff --git a/kernel/dma/tests/debug_kunit.c b/kernel/dma/tests/debug_kunit.c
new file mode 100644
index 0000000000000..c43c33af45c96
--- /dev/null
+++ b/kernel/dma/tests/debug_kunit.c
@@ -0,0 +1,223 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <kunit/test.h>
+#include <linux/sizes.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+
+struct dma_debug_test_context {
+	struct device dev;
+	struct dma_debug_entry entries[2];
+	bool present[2];
+};
+
+static int dma_debug_test_init(struct kunit *test)
+{
+	struct dma_debug_test_context *ctx;
+
+	KUNIT_ASSERT_FALSE(test, dma_debug_disabled());
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+	test->priv = ctx;
+	return 0;
+}
+
+static void dma_debug_test_remove(struct kunit *test, int index)
+{
+	struct dma_debug_test_context *ctx = test->priv;
+	struct hash_bucket *bucket;
+	unsigned long flags;
+
+	if (!ctx->present[index])
+		return;
+	bucket = get_hash_bucket(&ctx->entries[index], &flags);
+	hash_bucket_del(bucket, &ctx->entries[index]);
+	ctx->present[index] = false;
+	put_hash_bucket(bucket, flags);
+}
+
+static void dma_debug_test_exit(struct kunit *test)
+{
+	dma_debug_test_remove(test, 0);
+	dma_debug_test_remove(test, 1);
+}
+
+static struct dma_debug_entry *dma_debug_test_add(struct kunit *test,
+						  int index, u64 addr, u64 size)
+{
+	struct dma_debug_test_context *ctx = test->priv;
+	struct dma_debug_entry *entry = &ctx->entries[index];
+	struct hash_bucket *bucket;
+	unsigned long flags;
+
+	entry->dev = &ctx->dev;
+	entry->dev_addr = addr;
+	entry->size = size;
+	entry->type = dma_debug_single;
+	entry->direction = DMA_FROM_DEVICE;
+	bucket = get_hash_bucket(entry, &flags);
+	hash_bucket_add(bucket, entry);
+	ctx->present[index] = true;
+	put_hash_bucket(bucket, flags);
+	return entry;
+}
+
+static struct dma_debug_entry *dma_debug_test_find(struct kunit *test,
+						   u64 addr, u64 size)
+{
+	struct dma_debug_test_context *ctx = test->priv;
+	struct dma_debug_entry ref = {
+		.dev = &ctx->dev,
+		.dev_addr = addr,
+		.size = size,
+		.type = dma_debug_single,
+		.direction = DMA_FROM_DEVICE,
+	};
+	struct dma_debug_entry *entry;
+	struct hash_bucket *bucket;
+	unsigned long flags;
+
+	bucket = get_hash_bucket(&ref, &flags);
+	entry = bucket_find_contain(&bucket, &ref, &flags);
+	lockdep_assert_held(&bucket->lock);
+	put_hash_bucket(bucket, flags);
+	return entry;
+}
+
+static void dma_debug_bound_lifetime_test(struct kunit *test)
+{
+	struct dma_debug_entry *entries;
+	struct hash_bucket bucket = {};
+	unsigned long bounds[7];
+
+	entries = kunit_kcalloc(test, 3, sizeof(*entries), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, entries);
+	entries[0].size = SZ_4K;
+	entries[1].size = SZ_64K;
+	entries[2].size = SZ_64K;
+	INIT_LIST_HEAD(&bucket.list);
+	spin_lock_init(&bucket.lock);
+	spin_lock(&bucket.lock);
+	hash_bucket_add(&bucket, &entries[0]);
+	bounds[0] = bucket.max_entry_size;
+	hash_bucket_add(&bucket, &entries[1]);
+	hash_bucket_add(&bucket, &entries[2]);
+	bounds[1] = bucket.max_entry_size;
+	hash_bucket_del(&bucket, &entries[1]);
+	bounds[2] = bucket.max_entry_size;
+	hash_bucket_del(&bucket, &entries[2]);
+	bounds[3] = bucket.max_entry_size;
+	hash_bucket_del(&bucket, &entries[0]);
+	bounds[4] = bucket.max_entry_size;
+	hash_bucket_add(&bucket, &entries[0]);
+	bounds[5] = bucket.max_entry_size;
+	hash_bucket_del(&bucket, &entries[0]);
+	bounds[6] = bucket.max_entry_size;
+	spin_unlock(&bucket.lock);
+
+	KUNIT_EXPECT_GE(test, bounds[0], (unsigned long)SZ_4K);
+	KUNIT_EXPECT_GE(test, bounds[1], (unsigned long)SZ_64K);
+	KUNIT_EXPECT_GE(test, bounds[2], (unsigned long)SZ_64K);
+	KUNIT_EXPECT_GE(test, bounds[3], (unsigned long)SZ_4K);
+	KUNIT_EXPECT_EQ(test, bounds[4], 0UL);
+	KUNIT_EXPECT_GE(test, bounds[5], (unsigned long)SZ_4K);
+	KUNIT_EXPECT_EQ(test, bounds[6], 0UL);
+}
+
+static void dma_debug_sync_range_test(struct kunit *test)
+{
+	const u64 addr = 0x10001ff0;
+	const struct {
+		u64 offset, size;
+		bool match;
+	} cases[] = {
+		{ 0, 64, true }, { 1, 15, true }, { 16, 48, true },
+		{ 63, 1, true }, { 0, 65, false }, { 16, 65, false },
+		{ 16, 49, false }, { 64, 1, false }, { 16, BIT_ULL(63), false },
+	};
+	struct dma_debug_entry *mapping, *entry, *expected;
+	int i;
+
+	mapping = dma_debug_test_add(test, 0, addr, 64);
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		entry = dma_debug_test_find(test, addr + cases[i].offset,
+					    cases[i].size);
+		expected = NULL;
+		if (cases[i].match)
+			expected = mapping;
+		KUNIT_EXPECT_PTR_EQ_MSG(test, entry, expected,
+					"offset=%llu size=%llu",
+					cases[i].offset, cases[i].size);
+	}
+	entry = dma_debug_test_find(test, 0, 64);
+	KUNIT_EXPECT_PTR_EQ(test, entry, NULL);
+	dma_debug_test_remove(test, 0);
+	mapping = dma_debug_test_add(test, 0,
+				     (HASH_SIZE << HASH_FN_SHIFT) - 16, 64);
+	entry = dma_debug_test_find(test, mapping->dev_addr + 16, 48);
+	KUNIT_EXPECT_PTR_EQ(test, entry, mapping);
+	entry = dma_debug_test_find(test, mapping->dev_addr + 16, 49);
+	KUNIT_EXPECT_PTR_EQ(test, entry, NULL);
+}
+
+static void dma_debug_sync_overflow_test(struct kunit *test)
+{
+	struct dma_debug_entry *mapping, *entry;
+	u64 addr = 0x10002000;
+	u64 size = U64_MAX - addr + 2;
+
+	mapping = dma_debug_test_add(test, 0, addr - 16, 64);
+	entry = dma_debug_test_find(test, addr, size);
+	KUNIT_EXPECT_PTR_EQ(test, entry, mapping);
+	dma_debug_test_add(test, 1, addr - SZ_8K - 1, size + SZ_8K + 2);
+	entry = dma_debug_test_find(test, addr, size);
+	KUNIT_EXPECT_PTR_EQ(test, entry, mapping);
+}
+
+static void dma_debug_lookup_retry_test(struct kunit *test)
+{
+	struct dma_debug_test_context *ctx = test->priv;
+	struct dma_debug_entry *mapping = &ctx->entries[0], *entry;
+	struct hash_bucket *bucket;
+	unsigned long flags;
+	int i;
+
+	mapping->dev = &ctx->dev;
+	mapping->size = SZ_16K;
+	mapping->type = dma_debug_single;
+	mapping->direction = DMA_FROM_DEVICE;
+	/* An empty bucket lets us inject a stale hint for only our mapping. */
+	for (i = 0; i < HASH_SIZE; i++) {
+		mapping->dev_addr = (HASH_SIZE + i) << HASH_FN_SHIFT;
+		bucket = get_hash_bucket(mapping, &flags);
+		if (list_empty(&bucket->list))
+			break;
+		put_hash_bucket(bucket, flags);
+	}
+	if (i == HASH_SIZE) {
+		kunit_skip(test, "no empty DMA-debug bucket");
+		return;
+	}
+	hash_bucket_add(bucket, mapping);
+	WRITE_ONCE(bucket->max_entry_size, 0);
+	ctx->present[0] = true;
+	put_hash_bucket(bucket, flags);
+	entry = dma_debug_test_find(test, mapping->dev_addr + SZ_8K, 64);
+	KUNIT_EXPECT_PTR_EQ(test, entry, mapping);
+}
+
+static struct kunit_case dma_debug_cases[] = {
+	KUNIT_CASE(dma_debug_bound_lifetime_test),
+	KUNIT_CASE(dma_debug_sync_range_test),
+	KUNIT_CASE(dma_debug_sync_overflow_test),
+	KUNIT_CASE(dma_debug_lookup_retry_test),
+	{}
+};
+
+static struct kunit_suite dma_debug_suite = {
+	.name = "dma-debug",
+	.init = dma_debug_test_init,
+	.exit = dma_debug_test_exit,
+	.test_cases = dma_debug_cases,
+};
+
+kunit_test_suite(dma_debug_suite);

-- 
2.53.1-Meta

