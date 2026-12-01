Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117894;
	b=W83nJanUFxOxPw/nutyJp/hix/ezpTEiZ/NmFxG43KH+VyIvt4QXh7l6YL9zDqePIN14
	 k/w9X1qesVJGllce3epM1bHtwtaCgnD2WxLPvw6xwkM/ipSspWvSrP9GATj4b/wjm/RAh
	 e2VSNwR77jdYwbxQ+02OorjUmFfGTXOBaVEpwFk7bOqZucteyueT6JxKm19JookT35ybF
	 asaEBjkYa8IhyreE/Ys8G8JwQMsizPlxGZqCW5qH7vmUN1K2Gve4XqTUHic4iFTsWLwZI
	 Ukruzs9GtVIXgXZi0auEs+gaxRhRXTs2IE486AkiKWXii3ZcSYnVzHImFJze/hi9NXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fhk2wHPbsn0RMNXTqvvgBKtx2D++lnZStvlPiOnvZHo=;
	b=qWH2msoZ2rZjzJl87+tBdnoClqU2Z92Vff/vFR7T0czPCu0uJqU7leJr4RK02Vsefxi9
	 i4E0vXxuaN+vmAwm1OMi34bjnN/LVfE7p3Blo2N84jeRT8lxVxp8OCpeZ5wvudWKoIGG4
	 V0Ne3JiQudk9NXqUse1qovc/oGkJXYE1cupoO8PL7PlfpTwNqByCPcgQ8lvAQxQULcgGZ
	 GDv/q5XEdmCxmcDnT4LHYv+y2w9o3tVFIE/QztmtFcDfXFk3zAXyAkkzhFRl3PlX+DUNU
	 AINvAlu4l/lLsZUoj2XcE4eohlLzboowW04xtcUAU44vODqfXK4AIKv2fQ4S5SdvjNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LUsCNlAL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="B913I/0h";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3A3606A32D
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 09:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC3A3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LUsCNlAL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B913I/0h
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18C5361043544
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 09:38:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fhk2wHPbsn0RMNXTqvvgBKtx2D++lnZStvlPiOnvZHo=; b=LUsCNlALJLi4RIpj
	O/1QopMaF+W8fhmvkMeAkzWKfuH+t3n30hJUFH+FBqv3uJoRR+vQLZGRRN30lsFQ
	NnpoeVA5ndOMH3DbWiajG3iT5RL8ENFrNzs1NX3vTwNQEJxwCB/OIHB90+z25uK5
	gkdQofOjM7kKDAoMNN+YQa5ZVsTcMPyq86u7Ne/TreBbL/GI70YxrEYM8a+FBUxw
	QicFgSjPME26BJmlVjQ1tWtZndO9Xb+ybt5bZ4PWR9uK53XpNSsS70CA+dKVhZRm
	7PpN1JWHqCtEabDr2kcntgMKGyayBY1LDi+etobX5RO12bT9uhGD037i0eubYsx/
	0Xup2A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke3216a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 09:38:12 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5a5c05993so357740a91.3
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 01:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117892; x=1796722692; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhk2wHPbsn0RMNXTqvvgBKtx2D++lnZStvlPiOnvZHo=;
        b=B913I/0hoxUTzNg/ueeFaHPFClPs+7a6vlRqPTRWtH39CfYJ+1S4qQTjPdYNuHx1+a
         rV6FQjCnZwsXd4UeKHGxHD3c+WJDYURiW3Gozo0MG9kM+cb5jxHFWwsasB27y07RuDPL
         ojMIe9w5sBwykDhvNEFuVD2mqkXHs7YGKfAPzs688chGHb75yK/pUesMUCcjo+yeXIOd
         vAJ7fKz/cAJEmtA5xQyqd7JF8r10rCsbGtQFFxZvj6AAhn5ua2WLtdNSIuz8UL67/s+m
         OrvJs9P6ifd8jjzbPxtlqOiO4/a6DxAoE4uqA2UX0EniCqVhK+bVNDi5o+KD6ahpO2et
         agLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117892; x=1796722692;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhk2wHPbsn0RMNXTqvvgBKtx2D++lnZStvlPiOnvZHo=;
        b=Dc+locD87SyXbGUSPcs3c3SnpMWuagF0tsB/J3Pb3ERMuflGbTuwO+qrGCxRfj/pj9
         GVn6yfiF1w0BGEh8RdTjIi0aw47EILQ+u/cw5o78z2oFyc9Z091OMdll4Uy107LzB7go
         fouRO0RjI6hnpaWElFGPngrjkGPiWmBeV7uVr6DMkenvROgYqV7Bn7xHUK3clFQQCx+T
         Hlzw/+F4V+WvmLNhL8DhJetlzzjT+8y+prw7GTGC6JuvzOq7F2E43UB7sQObk741DDwo
         kKWlyZ1B+yEO/h2L0Y+c2B8//nT5CJbGqM3j/8bOnUYsL3BaVRtO1j7Hw5Sd7jsQGxzC
         bgJw==
X-Forwarded-Encrypted: i=1; AL+hErFkCpZ3s4rjNJDWIsYb2M9hCQphe57oM4qtrgP4L3RCYCheLg+GxVKJOKv3Sa+Wbab+lwu8zQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9PtuC8oA6CdMDETazCunZL9jrBg7iTMcMIOWtPeUAv6twVA856
	a4I23btYudOJJrDrCVT4HZmIo0Q1ycL/UXm5x6EZEVUzu2Spk57EUa8bMz/JTtnFEsa2ljg5yr3
	lrAtkZzqL+HZWuqJuFspz0zxLE8tg40sd1GsP4j/c6SINO+Jw5IBuTO0yxw==
X-Gm-Gg: AZFdTZeTSQPJhkunZ1Amwwl3Q6zMRm59jTw9P0oNS4LMRWnEwNc/607rVbHUf2IdIdC
	qO82VsMRH+UxZ3xgons+W0iZz53Ffh9z+so1LcDKe/UNUhLBvpVta8QvWNeDveh66nl02qEw+pP
	knEgprc18x0ftI2FXvwlsw0rWq9XgwdvTjlPqvYKlDvy8hCngQ/mLGNEULlaHL0SFb2svwU/Ryf
	Ok65FAL1fE8KysJMUCImfRBpBJBut/3ek8FU7FLhQ2ITImmm1u9W8Hdl6BOdpOY44SdN8w5uFbY
	3Jj5gh9Y0GQMXIm+3A3PmJ0nrR8LdM5WtB2AaQnnKrcbjyF37TrDzYLIRTo+p9rUGTViHPdkn24
	K/xseDzWznwkphy5vDnpmXVwoWr2vaHetmY1MlwWzagl8Jny5wMyVb1iwCkBzDdf0IK29G8bh9T
	f45X1vlSw=
X-Received: by 2002:a17:90b:3d92:b0:3b4:a63:d581 with SMTP id 98e67ed59e1d1-3b41c7b5de2mr32227734a91.7.1796117891538;
        Tue, 01 Dec 2026 01:38:11 -0800 (PST)
X-Received: by 2002:a17:90b:3d92:b0:3b4:a63:d581 with SMTP id 98e67ed59e1d1-3b41c7b5de2mr32227715a91.7.1796117890965;
        Tue, 01 Dec 2026 01:38:10 -0800 (PST)
Received: from hu-vjitta-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7c6513sm28361475a91.4.2026.12.01.01.38.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:38:10 -0800 (PST)
From: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 15:07:11 +0530
Subject: [PATCH v6 1/3] iommu/io-pgtable-arm: Add support for contiguous
 hint bit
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
Message-Id: <20261201-iommu_contig_hint-v6-1-674811c372d5@oss.qualcomm.com>
References: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
In-Reply-To: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Prakash Gupta <prakash.gupta@oss.qualcomm.com>,
        Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796117884; l=9746;
 i=vijayanand.jitta@oss.qualcomm.com; s=20260301; h=from:subject:message-id;
 bh=K4ej9VjMMoRH6qxKBUZRPQhOzZXwm57Cl9QImP5xg+M=;
 b=RZdO0yG5Fe1ggx5faVwXbY8G6qUcvHdwTiRvTEADg/DSIO+UOg9NxKs+aewGdvOx+V2KIQRnn
 +lTNbvxu1LiBUGwKBmeP/qgDHFxXk/Zvi5DSwgcoVgdVNMLhLG1qoEO
X-Developer-Key: i=vijayanand.jitta@oss.qualcomm.com; a=ed25519;
 pk=Lpi7Cs3wHe8KZtqvyci7FTOLzsKpEHKGCaPNZw+1zRI=
X-Proofpoint-ORIG-GUID: IdjmripEwB_ft0PAN-rvPsh1T1pGNaeX
X-Proofpoint-GUID: IdjmripEwB_ft0PAN-rvPsh1T1pGNaeX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX9Nt3Jsgsu0Aj
 O2QH5OZ44NZnBgSANEhhrvtPIjbjH5ytbKP/oxfiXYTfvlAPufswWmUdCqqnepn7B16zEMT5gGK
 O6b1yXkW/LenCF3/qScA0dKfelPlHxDEU4jJQN17WXfpMxSvNHJt2rJiXJyllwY0IwK5xpR2j8u
 VdDUn/NwnPJMHY14JbnW7hMp7QfRJqTqo08s81XOxqLEIM3f9La17lStDtpRbiBiMnyqLFcoqxe
 e9cSlCFuhfzxIIvJxmahB43Sdp7Fy5VShV3Pm+VzRYoKhgCyap6TFeJO98BZ/fOxC01mWEj/et/
 kSlD9hPAFYxauwYwjr/6GN27W5WsISGJA1RRDMV3NBMacTjnQxAJfkN0Wfr5x75pzGpEQICpnJR
 SfVjkYJGsdy1I5Pjt9KRkYyF8nqYrRrvCevVnTDA9gAgINAEW4x3AEfu6Aeb2OaFJZpY5CVQdY/
 NshsoV26vbMqPG44xHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX2Oe/rA7Pb6K3
 Kna+oSXAD6U1Be2HQgHVbglSyngSPG9G9g7b4YBxx/07KFYsKC+xZNSRFF1MuAVH3LUYVYa98tq
 YGU8pwpzRSSC3RXfCLWdAMJEv9cNwe4=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e9584 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=xNxtku1TxUzYbYIa0HgA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010038

From: Prakash Gupta <prakash.gupta@oss.qualcomm.com>

Add opt-in support for the contiguous hint (CONT) bit in ARM LPAE page
tables. When a naturally aligned, contiguous range is mapped using a
supported effective CONT size, set CONT on every constituent descriptor so
the hardware can combine translations and improve TLB reach.

Advertise effective CONT sizes in pgsize_bitmap only if the caller selects
IO_PGTABLE_QUIRK_ARM_CONT_HINT. The normal IOMMU page-size selection path
can then select those sizes, while io-pgtable-arm expands each request into
its native leaf or block descriptors. This keeps unaudited consumers opted
out.

Dirty tracking updates individual descriptors, but a CONT group requires
identical attributes. Therefore ARM_HD takes precedence and disables the
CONT opt-in.

Suggested-by: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Signed-off-by: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
---
 drivers/iommu/io-pgtable-arm.c | 120 ++++++++++++++++++++++++++++++++++++++---
 include/linux/io-pgtable.h     |   6 +++
 2 files changed, 119 insertions(+), 7 deletions(-)

diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
index 476c0e25631af..333343084d70b 100644
--- a/drivers/iommu/io-pgtable-arm.c
+++ b/drivers/iommu/io-pgtable-arm.c
@@ -86,6 +86,9 @@
 /* Software bit for solving coherency races */
 #define ARM_LPAE_PTE_SW_SYNC		(((arm_lpae_iopte)1) << 55)
 
+/* PTE Contiguous Bit */
+#define ARM_LPAE_PTE_CONT		(((arm_lpae_iopte)1) << 52)
+
 /* Stage-1 PTE */
 #define ARM_LPAE_PTE_AP_UNPRIV		(((arm_lpae_iopte)1) << 6)
 #define ARM_LPAE_PTE_AP_RDONLY_BIT	7
@@ -453,6 +456,49 @@ static arm_lpae_iopte arm_lpae_install_table(arm_lpae_iopte *table,
 	return old;
 }
 
+static int arm_lpae_num_cont(size_t size)
+{
+	switch (size) {
+	case SZ_4K:
+	case SZ_2M:
+		return 16;
+	case SZ_1G:
+		return sizeof(size_t) >= sizeof(u64) ? 16 : 1;
+	case SZ_64K:
+	case SZ_32M:
+		return 32;
+	case SZ_512M:
+		return sizeof(size_t) >= sizeof(u64) ? 32 : 1;
+	case SZ_16K:
+		return 128;
+	default:
+		return 1;
+	}
+}
+
+static bool arm_lpae_cont_size(size_t block_size, int num_cont,
+			       size_t *cont_size)
+{
+	if (num_cont <= 1)
+		return false;
+
+	*cont_size = block_size * num_cont;
+	return true;
+}
+
+static bool arm_lpae_cont_enabled(const struct io_pgtable_cfg *cfg)
+{
+	return cfg->quirks & IO_PGTABLE_QUIRK_ARM_CONT_HINT;
+}
+
+static bool arm_lpae_cont_size_supported(size_t cont_size,
+					 const struct io_pgtable_cfg *cfg)
+{
+	unsigned int shift = ilog2(cont_size);
+
+	return shift < BITS_PER_LONG && shift <= cfg->ias && shift <= cfg->oas;
+}
+
 static int __arm_lpae_map(struct arm_lpae_io_pgtable *data, unsigned long iova,
 			  phys_addr_t paddr, size_t size, size_t pgcount,
 			  arm_lpae_iopte prot, int lvl, arm_lpae_iopte *ptep,
@@ -462,7 +508,15 @@ static int __arm_lpae_map(struct arm_lpae_io_pgtable *data, unsigned long iova,
 	size_t block_size = ARM_LPAE_BLOCK_SIZE(lvl, data);
 	size_t tblsz = ARM_LPAE_GRANULE(data);
 	struct io_pgtable_cfg *cfg = &data->iop.cfg;
-	int ret = 0, num_entries, max_entries, map_idx_start;
+	int ret = 0, num_cont, num_entries, max_entries, map_idx_start;
+
+	num_cont = arm_lpae_num_cont(block_size);
+	if (arm_lpae_cont_enabled(cfg) && num_cont > 1 &&
+	    size == block_size * num_cont) {
+		size = block_size;
+		pgcount *= num_cont;
+		prot |= ARM_LPAE_PTE_CONT;
+	}
 
 	/* Find our entry at the current level */
 	map_idx_start = ARM_LPAE_LVL_IDX(iova, lvl, data);
@@ -660,12 +714,23 @@ static size_t __arm_lpae_unmap(struct arm_lpae_io_pgtable *data,
 {
 	arm_lpae_iopte pte;
 	struct io_pgtable *iop = &data->iop;
+	size_t block_size = ARM_LPAE_BLOCK_SIZE(lvl, data);
+	int num_cont;
 	int i = 0, num_entries, max_entries, unmap_idx_start;
+	bool cont;
 
 	/* Something went horribly wrong and we ran out of page table */
 	if (WARN_ON(lvl == ARM_LPAE_MAX_LEVELS))
 		return 0;
 
+	num_cont = arm_lpae_num_cont(block_size);
+	cont = arm_lpae_cont_enabled(&data->iop.cfg) && num_cont > 1 &&
+	       size == block_size * num_cont;
+	if (cont) {
+		pgcount *= num_cont;
+		size = block_size;
+	}
+
 	unmap_idx_start = ARM_LPAE_LVL_IDX(iova, lvl, data);
 	ptep += unmap_idx_start;
 	pte = READ_ONCE(*ptep);
@@ -681,12 +746,25 @@ static size_t __arm_lpae_unmap(struct arm_lpae_io_pgtable *data,
 
 		/* Find and handle non-leaf entries */
 		for (i = 0; i < num_entries; i++) {
+			int cont_start;
+
 			pte = READ_ONCE(ptep[i]);
 			if (!pte) {
 				WARN_ON(!(data->iop.cfg.quirks & IO_PGTABLE_QUIRK_NO_WARN));
 				break;
 			}
 
+			cont_start = (unmap_idx_start + i) % num_cont;
+			if (!cont && (pte & ARM_LPAE_PTE_CONT) &&
+			    (cont_start || i + num_cont > num_entries)) {
+				WARN_ONCE(true,
+					  "Unmap of a partial CONT IOPTE group is not allowed");
+				break;
+			}
+
+			if (!cont && (pte & ARM_LPAE_PTE_CONT))
+				i += num_cont - 1;
+
 			if (!iopte_leaf(pte, lvl, iop->fmt)) {
 				__arm_lpae_clear_pte(&ptep[i], &iop->cfg, 1);
 
@@ -724,7 +802,8 @@ static size_t arm_lpae_unmap_pages(struct io_pgtable_ops *ops, unsigned long iov
 	arm_lpae_iopte *ptep = data->pgd;
 	long iaext = (s64)iova >> cfg->ias;
 
-	if (WARN_ON(!pgsize || (pgsize & cfg->pgsize_bitmap) != pgsize || !pgcount))
+	if (WARN_ON(!pgsize || (pgsize & cfg->pgsize_bitmap) != pgsize ||
+		    !pgcount || (iova & (pgsize - 1))))
 		return 0;
 
 	if (cfg->quirks & IO_PGTABLE_QUIRK_ARM_TTBR1)
@@ -904,7 +983,7 @@ static int arm_lpae_read_and_clear_dirty(struct io_pgtable_ops *ops,
 	return __arm_lpae_iopte_walk(data, &walk_data, ptep, lvl);
 }
 
-static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
+static void arm_lpae_adjust_pgsizes(struct io_pgtable_cfg *cfg)
 {
 	unsigned long granule, page_sizes;
 	unsigned int max_addr_bits = 48;
@@ -914,7 +993,8 @@ static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
 	 * translation regime for a particular granule. Aim to match
 	 * the CPU page size if possible, otherwise prefer smaller sizes.
 	 * While we're at it, restrict the block sizes to match the
-	 * chosen granule.
+	 * chosen granule. CONT sizes are added below as effective
+	 * mapping sizes, not as additional translation granules.
 	 */
 	if (cfg->pgsize_bitmap & PAGE_SIZE)
 		granule = PAGE_SIZE;
@@ -943,8 +1023,25 @@ static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
 	}
 
 	cfg->pgsize_bitmap &= page_sizes;
+
 	cfg->ias = min(cfg->ias, max_addr_bits);
 	cfg->oas = min(cfg->oas, max_addr_bits);
+
+	if (arm_lpae_cont_enabled(cfg)) {
+		unsigned long sizes = cfg->pgsize_bitmap;
+		unsigned int bit;
+
+		for_each_set_bit(bit, &sizes, BITS_PER_LONG) {
+			size_t size = BIT(bit);
+			int num_cont = arm_lpae_num_cont(size);
+			size_t cont_size;
+
+			if (!arm_lpae_cont_size(size, num_cont, &cont_size))
+				continue;
+			if (arm_lpae_cont_size_supported(cont_size, cfg))
+				cfg->pgsize_bitmap |= cont_size;
+		}
+	}
 }
 
 static struct arm_lpae_io_pgtable *
@@ -953,7 +1050,7 @@ arm_lpae_alloc_pgtable(struct io_pgtable_cfg *cfg)
 	struct arm_lpae_io_pgtable *data;
 	int levels, va_bits, pg_shift;
 
-	arm_lpae_restrict_pgsizes(cfg);
+	arm_lpae_adjust_pgsizes(cfg);
 
 	if (!(cfg->pgsize_bitmap & (SZ_4K | SZ_16K | SZ_64K)))
 		return NULL;
@@ -1001,9 +1098,17 @@ arm_64_lpae_alloc_pgtable_s1(struct io_pgtable_cfg *cfg, void *cookie)
 			    IO_PGTABLE_QUIRK_ARM_TTBR1 |
 			    IO_PGTABLE_QUIRK_ARM_OUTER_WBWA |
 			    IO_PGTABLE_QUIRK_ARM_HD |
-			    IO_PGTABLE_QUIRK_NO_WARN))
+			    IO_PGTABLE_QUIRK_NO_WARN |
+			    IO_PGTABLE_QUIRK_ARM_CONT_HINT))
 		return NULL;
 
+	/*
+	 * Dirty tracking updates AP[2] one PTE at a time, which is incompatible
+	 * with the uniform attributes required by CONT groups.
+	 */
+	if (cfg->quirks & IO_PGTABLE_QUIRK_ARM_HD)
+		cfg->quirks &= ~IO_PGTABLE_QUIRK_ARM_CONT_HINT;
+
 	data = arm_lpae_alloc_pgtable(cfg);
 	if (!data)
 		return NULL;
@@ -1103,7 +1208,8 @@ arm_64_lpae_alloc_pgtable_s2(struct io_pgtable_cfg *cfg, void *cookie)
 	typeof(&cfg->arm_lpae_s2_cfg.vtcr) vtcr = &cfg->arm_lpae_s2_cfg.vtcr;
 
 	if (cfg->quirks & ~(IO_PGTABLE_QUIRK_ARM_S2FWB |
-			    IO_PGTABLE_QUIRK_NO_WARN))
+			    IO_PGTABLE_QUIRK_NO_WARN |
+			    IO_PGTABLE_QUIRK_ARM_CONT_HINT))
 		return NULL;
 
 	data = arm_lpae_alloc_pgtable(cfg);
diff --git a/include/linux/io-pgtable.h b/include/linux/io-pgtable.h
index e19872e37e067..016fc1cf1de9f 100644
--- a/include/linux/io-pgtable.h
+++ b/include/linux/io-pgtable.h
@@ -85,7 +85,12 @@ struct io_pgtable_cfg {
 	 *	attributes set in the TCR for a non-coherent page-table walker.
 	 *
 	 * IO_PGTABLE_QUIRK_ARM_HD: Enables dirty tracking in stage 1 pagetable.
+	 *	Contiguous hints are disabled when this quirk is enabled, since dirty
+	 *	tracking updates individual descriptors while CONT groups require
+	 *	identical attributes.
 	 * IO_PGTABLE_QUIRK_ARM_S2FWB: Use the FWB format for the MemAttrs bits
+	 * IO_PGTABLE_QUIRK_ARM_CONT_HINT: Enable use of the contiguous hint for
+	 *	page-table consumers that have audited support for it.
 	 *
 	 * IO_PGTABLE_QUIRK_NO_WARN: Do not WARN_ON() on conflicting
 	 *	mappings, but silently return -EEXISTS.  Normally an attempt
@@ -103,6 +108,7 @@ struct io_pgtable_cfg {
 	#define IO_PGTABLE_QUIRK_ARM_HD			BIT(7)
 	#define IO_PGTABLE_QUIRK_ARM_S2FWB		BIT(8)
 	#define IO_PGTABLE_QUIRK_NO_WARN		BIT(9)
+	#define IO_PGTABLE_QUIRK_ARM_CONT_HINT		BIT(10)
 	unsigned long			quirks;
 	unsigned long			pgsize_bitmap;
 	unsigned int			ias;

-- 
2.34.1

