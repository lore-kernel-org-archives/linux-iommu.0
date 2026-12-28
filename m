Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487462;
	b=W31IC4wpyXRr/C4qrq0h61CR9EaLiKjcbiEcFmMo6nK7LMc9C7IcsVGQRKQ1fLmtdcfw
	 3o1xYAYChbvV5/e76T7qlwp2203oDX9XcRkSTLbm9zpOeMpd7+e0bh0Rqk/KRzuc8Xt7F
	 4OiIg/ESuLEj9aFuk/uWFbD+sMxqFLgYz8qHAFpatoFs+6EazjipHzaw6Vpaw0l+i70nW
	 wxUthAKvpXWHkJ4BdVE8UWhuy21kUyT52jBGUWm0n4PhxnG7da8XYNXRtN9bo8v81qTn5
	 SF5flVz6DdIWoE8x8oB6s8V042QOFrPiUDsa8WPIViiX57cySRBf2cfRIG9MM/XViqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487462;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=APYp3e8L3TOEK2xHZmmnL2QS87vpRxqoK7oghv9ROMY=;
	b=FN+rHzb6Gwp1AUGBqV105sfNiq5W2ygtSJPkpCfmpt/HvmUqsLCOaryQBMw9AjVU7Q4v
	 xdd74bZbWE/6yl9ajw+q0V/wsRr9GSKykaxyayCqbbMG9B0fmbmtErq+pNvw2JqxkeHim
	 YHetB/yPnuqFsJSpwMcC8K5ByUfyDZDJ0panXmRPPdJv5ki05gQw3hs2yHYF1YEZzpeG/
	 8qf43y5ykawpC3wHmP76Iy4x2hFwmn1tPeKJbUfh9tSpIkkjW8PKqrjcLhL+a+L6eiZhN
	 o0whvVCyukTJsqw5phvd+neFeSJbps+BDoyVB3QI5lmsUIDLOW+LgCFbyRtiyK5FaTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=G3MbcBzH;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=knhZnzDK;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991A6606A31F
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 19:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 991A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=G3MbcBzH;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=knhZnzDK
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798487368; bh=APYp3e8L3TOEK2xHZmmnL2Q
	S87vpRxqoK7oghv9ROMY=; b=G3MbcBzHqWlCFRQWTHLs4TAGh7Z2x/ePgClVA2Ec0uYFKz6nh/
	1B5cUP6ZqC6LAqA6UnNduCRs8mQ0r/Ci2PBA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798487368; bh=APYp3e8L3TOEK2xHZmmnL2Q
	S87vpRxqoK7oghv9ROMY=; b=knhZnzDKFYRCu2UMDvwg+MobZ89nsqmv7mhycAbCtO+bqeM4JV
	wMe96dAuCqLGxSddEsa9q3M47bHeUldIjVKrmbodQu+aHi7UVRrtLy03hllKMundfClLoaJxqfp
	jYF7vs9iNc+NhaphNEraNe9M/1Xt6qgvcdpaWNuIxfq4if+MKtYhD0yiN1HdG6k93IBhZ72VxI9
	qrQ9TkvRYYVv8x4UAYxE1nJ8pOxjI1SzjRV4yOswT/5PzEt21PmVjyzJd+57fH9rUEvKI5jPxEk
	vsBj8RCll+D8ddBHPxUsIoJot17EEJ9/gCGN7IiwT4KqnPR1AGZM/ZenU0Iros1RKRA==;
Message-Instance: m=1; h=sha256:kXiyG9UrfP5JG99u7Mi/4iXJBi3Bg+ol5sf9/bZr
	0JA=:qNDfs9P4yInEhsA4OoqRP+pyJS1n/WEOEvXYqz0u3y8=;
DKIM2-Signature: i=1; m=1; t=1798487368; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGpvcm9AOGJ5dGVzLm9yZz4=,PHJvYmluLm11cnBoeUBhcm0u
	Y29tPg==,PHdpbGxAa2VybmVsLm9yZz4=,PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFk
	ZWFkLm9yZz4=,PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=,PHNldG90YXVAbWFpbmxpbmluZy5v
	cmc+,PHJvYmluLmNsYXJrQG9zcy5xdWFsY29tbS5jb20+,PGpyb2VkZWxAc3VzZS5kZT4=,PGxp
	bnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==; s=v2-ed25519-20261206:
	ed25519-sha256:PTtxGnm/ls67xdYMvyeRImiFKDAFIiJkuIFCzU3feA33k1MYUDuRHTwP5D0U
	mHRo0yvi0FccLg8sEhK0KAIhAw==|v2-mldsa44-20261206:mldsa44:ZMiwX3k4dTv/9cTW
	IV7gmgaufOzkj+mYw4p4Hpdbr7M+XQK4Y9w6VJlhk/a4dFpr95NFwvz+igl+8JS6c1xp7gjL
	gIIqHd/go8u4g1/anl1Kvsi/Y5U/UTRCtwVJ/1FG1QQIoX4dWtymq140B6Q/UtZqp6R5HZ/W
	5D7SF7kJ/Wxd+YA+mnGRH/nh8w5mQ5Ac1UtqTMzGDoBPKnaAcdsjTa9pkNFghq7BCZQimN2T
	IDyGRQNSvH/qdJwaC5C8teAgFbFop1iQgh482krW3I3nmNharOpMStGtqWy71wwDFtkEsbf5
	gtfSJJjilddVBrAdB5t8jXKayeqjcF+Nk2HQa0M5YqetQE6L/MIEnOuFW/Tp7frpudUoc9xh
	BeuSrFfW5bCz4eFTHw+gj7sRCqU6cIqCWd92KPtzcMsjPvZzvZU7UzGPJOvnhlb9UBUIx4NB
	a62HC3ILCpeGe0lNfTD8DLkgvRO7yVLYd0iRXIesGwctGy3RRHoMixaZQDd1ChNja58bWK4Q
	EZgLwvPfnbH+UaaQLJc6ucrAA089IjTJotO7dThocKAjckeyOrOqOAt/LO+/hGzOx1Z55h9I
	fKgO8hqVSZbyRDI4tQqQMIWNybOOVBHxNaxy7fSmLgt733qLtmpGeJFi+26kYMQEL2qyXDWT
	w0W25ttogZEUIsvkZWLeIlTDEeTY+hKWhsz3sORHL1MC4diYfgm/cLz5m+vL2t0AnA+GNzng
	zjLd8e9UeXG3j9n0Hb8dFJmRSsC8dZRp/HLtCZ0fDQ7k+04g7TeIeDyLzjdkH2pN5vq05aiB
	6Ps7RZhktUHnHnR6VrE5BWJ2D3dS10TzcH/Lz8HFCEwTVUqsib5GP2h9ssv87NpPM6l7YOL+
	3dsIdFh/L4ecr5CBkuO2/Pn4Nawh/ce4dwx9pphnAa5rkqQw+vJRuBGjT3QFpJopbLQwDdWF
	qxErhzhCn49hwQ5aipV5X/Dvr9SPpDFfmFZELW1TBFcsMeetBZD6AwyYbDH3kjQYCKQILqdb
	hfRRoZ6mIEI4ZfLrMh6O6egGb/r7pu/P5hAngyZBBopwx2Bej8rNBY+AsyBQaC+QDDeBch8z
	X3fMa2aWsMAl6Q0BVUsOE7PzSUimynXsOOzcDn1KSs+HvY+ckGYXVPTtXNpKgaDivQHjmwQL
	7iBTWHf6G4MWive0rrcX7PNtocK9F9PAAvdug9HbqzF92GP0Gt9s57yRFQDGKNmay46JagLk
	yLT9kTvHqsjCHT3dNO9B1in6XFeB8fz7k3COrj7cjs9n3kWbl2p8NcitXUZXjjpDG31l/ifJ
	SqrntuyqOGwsCHLldCyOS12YiDff+v7NkPpjJHrCxOFlPj9uqx8/1NE1x9pjzwms/ZgwVjGW
	v3/nDSAUffGY82T+mGGDnTtce5Ng4d56ZVFz55+nso4FRbiXwrYGiUjN9DEPYnujfPNyMJNF
	I2J3LBfuhyDwUO3tKoeFcHvTqzTkdlND+So9gD95OTRyfdeWZ2apghDrabi7XSwmShL0hlaq
	+VQ8kiD5X1ecreju9473numfU2uRpHbDvQXp5P7zbZaovh82dsI3SG+8TItcwTZpiNAWKaNC
	LE8svasXRUZ0jzXIE9Dax6LEZ4yYT+RW4RAN3UEiKG9TiBBgP2GZQ42Vk/yNAJYyDMTgxm39
	4wWPT+v7dqpjXakvDZD5uXpCv6lNLYjFPRsLN/QxpWDmipBVd3LKOOL1f3/dGylkXuUpfv+C
	NIaToVoXpOL6uvcdrvH9kh1D3aHXYBveFOSDvjPA43OTE5zTfyDzGXU/2R1lYtX3kbpgkNes
	QZOJArH5XphqGtkUBvg4TgRVO9u7vTuRKyMHxLWJUS0w02DvfQGbL0xhtyNtDZTHdADlw2M6
	R+s6U7B5ERBn1mlvd5V6dQErE1s/WK8QMn4mbi+j9kMXZzcaRXfz6/b+bCTVHqsJhDmlWtha
	UiCFCwloXas1SJbUts4POTaEweMRtAGkpuwfcKRMH098BbRlSqxL8PVnyOo3Yx5pJAUep/Xc
	s9Gdw3NrX79EmUcJayG5lv6MRxCt/i2GZnmAzY8Vi0ZfctJrIRaJLg6o1k3iNmeUipPd1YA2
	PEelHc57fQCWSYty2HVroDtt/BZIQQRf4z8BJhSxbJAwEbGbIATFRxDNg0nmvxuJhdt1C5cD
	weT/TvjGQV9v1E1BfpQKnUqr8iX/CfMOpov6QhAaf54Qs/eVok3cEmSD9qVixqa92uciTxQF
	3VRd6sQ9/X79rMwhPnOZ1uAjT7d5hCK8J0omgz01zGf5ER6PfAF9Qux3FU2nIPbkG42KQ0zM
	tT6/UDjk3x2aIN9mTK7WNTRouGpV5bsJGYknXoiFwNCUQQjc7LouQ5VOvOJUELs2JmdeXp33
	CuOC02HnoMVlMtw6lbEDs4uxx60qJRzvFejMo3CQo+AdAA9gt0Gc1mUhCXpqoDMjgNhWKYtE
	I/czedzp6caJLkN95UG+zxAc/Yh9t5Y+AHQZzy6GbYsS7CIuU+aH41Hkm+KkRYsA5nFxqaf8
	0FjWsN1ntC8AZSZx8fS1SPUV8KEIkVkbWERq0yDQFVqEtY5giy8t0aiGNP0W30k+tAZX1meX
	YtkryGMssh0cIUFikDy3poTC8Xtq3YD/iC0nLmqa2/MQOx7elxzMUcwZ5DbkwThYjyVcMmME
	NvZmAQreXyJx/ChCQ+JHyfu19ParwbYZker0/mJrII7SSR9/vB28Z07jsXeRHeTVfJ0MbdQU
	LmTXN88TcXuMZ4/RcjoT2TW20hLdN0sLitoE80znywvf6UFgHhhDu6svcmo3medzbRf7/I3x
	42lApJXhyfXn0d4wfN1amSZhefdeVYLt9+VHYUNHeUvFj3iItP4buS100DsVyN1M0dl4lA1E
	ltjF5+MREKYptnF9ltHPpdkHykkM4vMnQbQW/kUZrzjyv4UnbJ3Z9ixFKXe9s9tAYCEWDeEg
	FHFMnicNd12/bKNKKoHvUDTY+MvOIxHbdt1TjS2g/ncG72buTkpSNX0OVDlgX34BuqJ7f/UT
	nOBoXLveHuzjnLV5Ox0ijwGxcf89xyUm2gtqJBeO++ZNuX4NcLlz6ijJTTnYonEzcHJo4b0+
	RhoAGTc4PExma3mtxsnU6fv9ETU5S1ZvdXiD7/z/CAwmLzU2R1RniY+kq7fO3d7g+fwICx0s
	MTtLW2x8ho6QlKWtu7/UAAAAAAAAAAAAAAAAABAcMEM=|v2-rsa-20261206:rsa-sha256:
	Ie4Ea85CBDChHQNbHqAq0QPbUZ5gMehdycuexBxPWw6UZu3mfYca73yOVL3+e/7aljAuEJMF
	iKoAT9E1Luon9OLGG0z9y9Pa9d1pNwlK9XwzfenU+n0WDkigXIDcde0/goK3NpCKrSsAdsEp
	CYct47om3rm0bh6PM+T4uev7tLEMJTX3WsyJptJG3mxidZKlcMsbRTt5fBQF7UtVioDhhIAx
	R8ys6L+6qXrJE2CymzAfahAEVKIcD6nVcI5eYH5F5WNVyuukXj2kNtTdwcPJIvSK8qXoEZ5t
	q5XgGHnHKkZAg3G4iVkNpNamxSIgAfEy4JYnSNqiazsbLgJUbNoQVA==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Mon, 28 Dec 2026 22:49:22 +0300
Subject: [PATCH v2 2/2] iommu/qcom: Group devices that share context banks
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
Message-Id: <20261228-qcom-iommu-dma-for-ipa2-v2-2-863c61cce9a3@mainlining.org>
References: <20261228-qcom-iommu-dma-for-ipa2-v2-0-863c61cce9a3@mainlining.org>
In-Reply-To: <20261228-qcom-iommu-dma-for-ipa2-v2-0-863c61cce9a3@mainlining.org>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Joerg Roedel <jroedel@suse.de>
Cc: Nickolay Goppen <setotau@mainlining.org>, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798487366; l=14836;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=qNDfs9P4yInEhsA4OoqRP+pyJS1n/WEOEvXYqz0u3y8=;
 b=BrINFbvPKs9P3gX4tSlz4sGudQlfH8T0SGntrFcdwc4ZgRjntWE1fthPMg/3TNmxfmKtHhzfE
 2XxBRAMHtDpB+bj6CbsvFtzEuNy9EaKKGSQ35b2ZOw/BT0mK7ZOz5iw
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

generic_device_group() would give every device its own group, and
thus its own default domain.  That is wrong when two masters are
routed through the same context bank: the page-table base register
and ASID are per-context-bank, so the last domain attached would
overwrite the other's, and every DMA mapping made through the
overwritten domain would fault as a translation error.

This happens with IPA v2.x, where the IPA core and its BAM DMA
controller share a stream ID (e.g. 0x18 on msm8953): the BAM
controller fetches descriptors from memory allocated through the
IPA device's domain, and the IPA core walks buffers mapped through
the same domain.  They must therefore end up in one group and one
domain, exactly like devices sharing a stream ID under arm-smmu's
arm_smmu_device_group().

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 252 ++++++++++++++++++++++++++------
 1 file changed, 205 insertions(+), 47 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 7ecbf659c626..63ac6e2a6bb1 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -52,6 +52,8 @@ struct qcom_iommu_dev {
 	void __iomem		*local_base;
 	u32			 sec_id;
 	u8			 max_asid;
+	/* Protects the per-context-bank group assignments */
+	struct mutex		 group_mutex;
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
 
@@ -62,6 +64,12 @@ struct qcom_iommu_ctx {
 	bool			 secured_ctx;
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
 	struct iommu_domain	*domain;
+	/*
+	 * Group of the device(s) claiming this context bank, set by
+	 * qcom_iommu_device_group(); see the comment there.
+	 */
+	struct iommu_group	*group;
+	unsigned int		 group_users;
 };
 
 struct qcom_iommu_domain {
@@ -70,7 +78,7 @@ struct qcom_iommu_domain {
 	struct mutex		 init_mutex; /* Protects iommu pointer */
 	struct iommu_domain	 domain;
 	struct qcom_iommu_dev	*iommu;
-	struct iommu_fwspec	*fwspec;
+	struct io_pgtable_cfg	 pgtbl_cfg;
 };
 
 static struct qcom_iommu_domain *to_qcom_iommu_domain(struct iommu_domain *dom)
@@ -115,13 +123,19 @@ iommu_readq(struct qcom_iommu_ctx *ctx, unsigned reg)
 static void qcom_iommu_tlb_sync(void *cookie)
 {
 	struct qcom_iommu_domain *qcom_domain = cookie;
-	struct iommu_fwspec *fwspec = qcom_domain->fwspec;
-	unsigned i;
+	struct qcom_iommu_dev *qcom_iommu = qcom_domain->iommu;
+	unsigned int i;
 
-	for (i = 0; i < fwspec->num_ids; i++) {
-		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
+	if (!qcom_iommu)
+		return;
+
+	for (i = 0; i <= qcom_iommu->max_asid; i++) {
+		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, i);
 		unsigned int val, ret;
 
+		if (!ctx || ctx->domain != &qcom_domain->domain)
+			continue;
+
 		iommu_writel(ctx, ARM_SMMU_CB_TLBSYNC, 0);
 
 		ret = readl_poll_timeout(ctx->base + ARM_SMMU_CB_TLBSTATUS, val,
@@ -134,11 +148,18 @@ static void qcom_iommu_tlb_sync(void *cookie)
 static void qcom_iommu_tlb_inv_context(void *cookie)
 {
 	struct qcom_iommu_domain *qcom_domain = cookie;
-	struct iommu_fwspec *fwspec = qcom_domain->fwspec;
-	unsigned i;
+	struct qcom_iommu_dev *qcom_iommu = qcom_domain->iommu;
+	unsigned int i;
+
+	if (!qcom_iommu)
+		return;
+
+	for (i = 0; i <= qcom_iommu->max_asid; i++) {
+		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, i);
+
+		if (!ctx || ctx->domain != &qcom_domain->domain)
+			continue;
 
-	for (i = 0; i < fwspec->num_ids; i++) {
-		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
 		iommu_writel(ctx, ARM_SMMU_CB_S1_TLBIASID, ctx->asid);
 	}
 
@@ -149,17 +170,24 @@ static void qcom_iommu_tlb_inv_range_nosync(unsigned long iova, size_t size,
 					    size_t granule, bool leaf, void *cookie)
 {
 	struct qcom_iommu_domain *qcom_domain = cookie;
-	struct iommu_fwspec *fwspec = qcom_domain->fwspec;
-	unsigned i, reg;
+	struct qcom_iommu_dev *qcom_iommu = qcom_domain->iommu;
+	unsigned int i, reg;
+
+	if (!qcom_iommu)
+		return;
 
 	reg = leaf ? ARM_SMMU_CB_S1_TLBIVAL : ARM_SMMU_CB_S1_TLBIVA;
 
-	for (i = 0; i < fwspec->num_ids; i++) {
-		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
+	for (i = 0; i <= qcom_iommu->max_asid; i++) {
+		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, i);
+		unsigned long addr = iova;
 		size_t s = size;
 		unsigned long addr;
 
-		addr = (iova >> 12) << 12;
+		if (!ctx || ctx->domain != &qcom_domain->domain)
+			continue;
+
+		addr = (addr >> 12) << 12;
 		addr |= ctx->asid;
 		do {
 			iommu_writel(ctx, reg, addr);
@@ -217,7 +245,8 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
 				  struct qcom_iommu_dev *qcom_iommu,
-				  struct device *dev)
+				  struct device *dev,
+				  struct iommu_domain *old)
 {
 	struct qcom_iommu_domain *qcom_domain = to_qcom_iommu_domain(domain);
 	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
@@ -226,42 +255,73 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	int i, ret = 0;
 	u32 reg;
 
+	if (!fwspec)
+		return -ENODEV;
+
 	mutex_lock(&qcom_domain->init_mutex);
-	if (qcom_domain->iommu)
+	guard(mutex)(&qcom_iommu->group_mutex);
+	if (qcom_domain->iommu && qcom_domain->iommu != qcom_iommu) {
+		ret = -EINVAL;
 		goto out_unlock;
+	}
 
-	pgtbl_cfg = (struct io_pgtable_cfg) {
-		.pgsize_bitmap	= domain->pgsize_bitmap,
-		.ias		= 32,
-		.oas		= 40,
-		.tlb		= &qcom_flush_ops,
-		.iommu_dev	= qcom_iommu->dev,
-	};
-
-	qcom_domain->iommu = qcom_iommu;
-	qcom_domain->fwspec = fwspec;
-
-	pgtbl_ops = alloc_io_pgtable_ops(ARM_32_LPAE_S1, &pgtbl_cfg, qcom_domain);
+	pgtbl_ops = qcom_domain->pgtbl_ops;
 	if (!pgtbl_ops) {
-		dev_err(qcom_iommu->dev, "failed to allocate pagetable ops\n");
-		ret = -ENOMEM;
-		goto out_clear_iommu;
+		qcom_domain->pgtbl_cfg = (struct io_pgtable_cfg) {
+			.pgsize_bitmap	= domain->pgsize_bitmap,
+			.ias		= 32,
+			.oas		= 40,
+			.tlb		= &qcom_flush_ops,
+			.iommu_dev	= qcom_iommu->dev,
+		};
+
+		pgtbl_ops = alloc_io_pgtable_ops(ARM_32_LPAE_S1,
+						 &qcom_domain->pgtbl_cfg, qcom_domain);
+		if (!pgtbl_ops) {
+			dev_err(qcom_iommu->dev, "failed to allocate pagetable ops\n");
+			ret = -ENOMEM;
+			goto out_unlock;
+		}
 	}
+	pgtbl_cfg = qcom_domain->pgtbl_cfg;
 
 	domain->geometry.aperture_end = (1ULL << pgtbl_cfg.ias) - 1;
 	domain->geometry.force_aperture = true;
 
+	/* Validate all context banks before changing any of them. */
 	for (i = 0; i < fwspec->num_ids; i++) {
-		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
-
-		if (!ctx->secure_init) {
-			ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
-			if (ret) {
-				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
-				goto out_clear_iommu;
-			}
-			ctx->secure_init = true;
+		struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[fwspec->ids[i]];
+
+		if (!ctx) {
+			ret = -ENODEV;
+			goto out_free_ops;
+		}
+		if (ctx->domain && ctx->domain != domain && ctx->domain != old) {
+			ret = -EINVAL;
+			goto out_free_ops;
 		}
+	}
+
+	/* Restore secure configuration before programming any context. */
+	for (i = 0; i < fwspec->num_ids; i++) {
+		struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[fwspec->ids[i]];
+
+		if (ctx->domain == domain || ctx->secure_init)
+			continue;
+
+		ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
+		if (ret) {
+			dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
+			goto out_free_ops;
+		}
+		ctx->secure_init = true;
+	}
+
+	for (i = 0; i < fwspec->num_ids; i++) {
+		struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[fwspec->ids[i]];
+
+		if (ctx->domain == domain)
+			continue;
 
 		/* Secured QSMMU-500/QSMMU-v2 contexts cannot be programmed */
 		if (ctx->secured_ctx) {
@@ -309,14 +369,15 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	}
 
 	/* Publish page table ops for map/unmap */
+	qcom_domain->iommu = qcom_iommu;
 	qcom_domain->pgtbl_ops = pgtbl_ops;
 
 	mutex_unlock(&qcom_domain->init_mutex);
 
 	return 0;
-out_clear_iommu:
-	free_io_pgtable_ops(pgtbl_ops);
-	qcom_domain->iommu = NULL;
+out_free_ops:
+	if (!qcom_domain->iommu)
+		free_io_pgtable_ops(pgtbl_ops);
 out_unlock:
 	mutex_unlock(&qcom_domain->init_mutex);
 	return ret;
@@ -345,6 +406,7 @@ static struct iommu_domain *qcom_iommu_domain_alloc_paging(struct device *dev)
 static void qcom_iommu_domain_free(struct iommu_domain *domain)
 {
 	struct qcom_iommu_domain *qcom_domain = to_qcom_iommu_domain(domain);
+	unsigned int i;
 
 	if (qcom_domain->iommu) {
 		/*
@@ -354,7 +416,15 @@ static void qcom_iommu_domain_free(struct iommu_domain *domain)
 		 * is on to avoid unclocked accesses in the TLB inv path:
 		 */
 		pm_runtime_get_sync(qcom_domain->iommu->dev);
+		guard(mutex)(&qcom_domain->iommu->group_mutex);
 		free_io_pgtable_ops(qcom_domain->pgtbl_ops);
+
+		for (i = 0; i <= qcom_domain->iommu->max_asid; i++) {
+			struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, i);
+
+			if (ctx && ctx->domain == domain)
+				ctx->domain = NULL;
+		}
 		pm_runtime_put_sync(qcom_domain->iommu->dev);
 	}
 
@@ -375,7 +445,7 @@ static int qcom_iommu_attach_dev(struct iommu_domain *domain,
 
 	/* Ensure that the domain is finalized */
 	pm_runtime_get_sync(qcom_iommu->dev);
-	ret = qcom_iommu_init_domain(domain, qcom_iommu, dev);
+	ret = qcom_iommu_init_domain(domain, qcom_iommu, dev, old);
 	pm_runtime_put_sync(qcom_iommu->dev);
 	if (ret < 0)
 		return ret;
@@ -402,13 +472,20 @@ static int qcom_iommu_identity_attach(struct iommu_domain *identity_domain,
 	if (old == identity_domain || !old)
 		return 0;
 
+	if (!fwspec || !qcom_iommu)
+		return -EINVAL;
+
 	qcom_domain = to_qcom_iommu_domain(old);
 	if (WARN_ON(!qcom_domain->iommu))
 		return -EINVAL;
 
 	pm_runtime_get_sync(qcom_iommu->dev);
+	guard(mutex)(&qcom_iommu->group_mutex);
 	for (i = 0; i < fwspec->num_ids; i++) {
-		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
+		struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[fwspec->ids[i]];
+
+		if (!ctx || ctx->domain != old)
+			continue;
 
 		/* Disable the context bank: */
 		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
@@ -591,13 +668,17 @@ static int qcom_iommu_of_xlate(struct device *dev,
 	qcom_iommu = platform_get_drvdata(iommu_pdev);
 
 	put_device(&iommu_pdev->dev);
+	if (!qcom_iommu)
+		return -ENODEV;
 
 	/* make sure the asid specified in dt is valid, so we don't have
 	 * to sanity check this elsewhere:
 	 */
+	guard(mutex)(&qcom_iommu->group_mutex);
 	if (WARN_ON(asid > qcom_iommu->max_asid) ||
-	    WARN_ON(qcom_iommu->ctxs[asid] == NULL))
+	    WARN_ON(qcom_iommu->ctxs[asid] == NULL)) {
 		return -EINVAL;
+	}
 
 	if (!dev_iommu_priv_get(dev)) {
 		dev_iommu_priv_set(dev, qcom_iommu);
@@ -613,13 +694,86 @@ static int qcom_iommu_of_xlate(struct device *dev,
 	return iommu_fwspec_add_ids(dev, &asid, 1);
 }
 
+/*
+ * The first device to claim a context bank creates the group and
+ * records it in ctx->group; later devices claiming the same ASID get
+ * that group back.  A device whose streams span two already-grouped
+ * context banks is rejected, as in arm-smmu.
+ */
+static struct iommu_group *qcom_iommu_device_group(struct device *dev)
+{
+	struct qcom_iommu_dev *qcom_iommu = dev_iommu_priv_get(dev);
+	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
+	struct iommu_group *group = NULL;
+	struct qcom_iommu_ctx *ctx;
+	unsigned int i;
+
+	if (!qcom_iommu || !fwspec)
+		return ERR_PTR(-ENODEV);
+
+	guard(mutex)(&qcom_iommu->group_mutex);
+
+	for (i = 0; i < fwspec->num_ids; i++) {
+		ctx = qcom_iommu->ctxs[fwspec->ids[i]];
+		if (!ctx)
+			return ERR_PTR(-ENODEV);
+
+		if (group && ctx->group && group != ctx->group) {
+			/* The device spans multiple existing groups */
+			return ERR_PTR(-EINVAL);
+		}
+
+		if (ctx->group)
+			group = ctx->group;
+	}
+
+	if (group)
+		group = iommu_group_ref_get(group);
+	else
+		group = generic_device_group(dev);
+
+	/* Remember the group for every context bank claimed by this device. */
+	if (!IS_ERR(group)) {
+		for (i = 0; i < fwspec->num_ids; i++) {
+			ctx = qcom_iommu->ctxs[fwspec->ids[i]];
+			ctx->group = group;
+			ctx->group_users++;
+		}
+	}
+
+	return group;
+}
+
+static void qcom_iommu_release_device(struct device *dev)
+{
+	struct qcom_iommu_dev *qcom_iommu = dev_iommu_priv_get(dev);
+	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
+	struct iommu_group *group = dev->iommu_group;
+	unsigned int i;
+
+	if (!qcom_iommu || !fwspec || !group)
+		return;
+
+	guard(mutex)(&qcom_iommu->group_mutex);
+	for (i = 0; i < fwspec->num_ids; i++) {
+		struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[fwspec->ids[i]];
+
+		if (!ctx || ctx->group != group)
+			continue;
+		if (WARN_ON(ctx->group_users == 0))
+			continue;
+		if (--ctx->group_users == 0)
+			ctx->group = NULL;
+	}
+}
+
 static const struct iommu_ops qcom_iommu_ops = {
 	.identity_domain = &qcom_iommu_identity_domain,
 	.capable	= qcom_iommu_capable,
 	.domain_alloc_paging = qcom_iommu_domain_alloc_paging,
 	.probe_device	= qcom_iommu_probe_device,
 	.def_domain_type = qcom_iommu_def_domain_type,
-	.device_group	= generic_device_group,
+	.device_group	= qcom_iommu_device_group,
 	.of_xlate	= qcom_iommu_of_xlate,
 	.default_domain_ops = &(const struct iommu_domain_ops) {
 		.attach_dev	= qcom_iommu_attach_dev,
@@ -755,6 +909,7 @@ static int qcom_iommu_ctx_probe(struct platform_device *pdev)
 
 	dev_dbg(dev, "found asid %u\n", ctx->asid);
 
+	guard(mutex)(&qcom_iommu->group_mutex);
 	qcom_iommu->ctxs[ctx->asid] = ctx;
 
 	return 0;
@@ -767,6 +922,7 @@ static void qcom_iommu_ctx_remove(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, NULL);
 
+	guard(mutex)(&qcom_iommu->group_mutex);
 	qcom_iommu->ctxs[ctx->asid] = NULL;
 }
 
@@ -782,6 +938,7 @@ static struct platform_driver qcom_iommu_ctx_driver = {
 	.driver	= {
 		.name		= "qcom-iommu-ctx",
 		.of_match_table	= ctx_of_match,
+		.suppress_bind_attrs	= true,
 	},
 	.probe	= qcom_iommu_ctx_probe,
 	.remove = qcom_iommu_ctx_remove,
@@ -818,6 +975,7 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	qcom_iommu->max_asid = max_asid;
 	qcom_iommu->dev = dev;
+	mutex_init(&qcom_iommu->group_mutex);
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {

-- 
2.98.0

