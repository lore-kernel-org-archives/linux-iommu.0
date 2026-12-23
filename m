Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985108;
	b=IvxsSFkyYbbq0GIjnnyPdbjRm6ZxOiRyhCiQgLaqRuYMSKVWg0DJeEESVmIf1WqJYZMw
	 kYyEkxdRUQsqJQ2GTzkNnV3BDwGl3RhrkIU3Hwv9U6RQ0mQ3Cq6kuv0AANBDXOEnZnXeW
	 AKLHie8egnM4IvyQAQhITav+K17CHt5+RiyqhpBxZxvTn87O4qZB2pVLijTfqbYmtaPQF
	 TMSkGjSRoP4W1OYNlYN9KEztV7RNAqsMY/mbxe+mX3bNkNf+4e6KIoBw12I4o5DY08lTv
	 QDPHZ6FH8O8fN1DnwONFoXRr6Pb/OR69yrr122BOTqcXTx2L4eLSOiNg3R8F7m/E2rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985108;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=;
	b=LCSY82dowpFYtt/32/V85iHp5R9RIGoDbqVPhCgK4ZydeoKfYAaUdspFxOx1sCoVlYQ1
	 aCET12jOxE79cP6GLoX/sQLDCXtK/hB/ZmIKzpWOJTG89eQZJv/xGtQ+MN0USL7lvR32O
	 pcZCOZamEXeCDzPRVON9xWp0GIsZC5ii/KRbyDgR7Zt9gWnHQkb/EZaGYQ7WlAzigzzV1
	 rh07hi8pqxuQIaElp8g9atdGiHiLIBCjOlD8+JYnzSsqQbuu605MRK+0rLBzgfbI2IdmF
	 VYmYjS0UkqQUU8+A7re9PqCS9EYv36niRe8mHB+6AjSsJ32+m4q5+L2/kviXxuhuNfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ONV/Co90";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cKKa7v/7";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29AA2606A333
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29AA2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ONV/Co90;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cKKa7v/7
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaKpS666336
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=; b=ONV/Co90iRdatPTl
	TGhG1jCngy9PtFgLbV49itcPfL6YXtkwsFR6IgZ5PI4Cjma5tp0JTOMtE6d1jYvU
	s7ORv2fiD55TaFJcYWyoCgDaJGk1a2aSZN90qjyoS4WY7iycelbb/6nWC55LBKfe
	ulONF6Bp79ktZn04fsgG4o3LdXc0HSLPWZZ9YjYOQXxwDkCO/YbqFcwv9ziSuA9r
	1iysA1l1ptX+o6DWqmtGaCANALLcCIpotB/LNSq6n/T6b335kahHp27ZkypTWoPw
	EHwMeYCRU/4J2tdqiiyjLewK7TI0tNFp4NfeP75825xsXoUd28jEjJIOi3nz5qQo
	mwf6Tw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww2rjg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:26 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9528b562a8eso264865885a.3
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985105; x=1798589905; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=;
        b=cKKa7v/7wa0XFmDiPVihztCmdFk45K8uQH1jpyE4imvkCUcFgbpe6O98VnkBRJF3Hj
         4nxZjAf4kz4uwa7WzzFeXoYnOq3amiEIK4NXLQIWAwUrzubNKjA3k0o6B2z5K/jwohD2
         Gbd5WlzZnJ3PdYuAIa+ZTJngLZQtTSehV2kmTF+6hlUbKc+UuekUq3uybZaS2CrUXeT3
         OFOERgPiO9Toj6mC8uwCoLhyRilbXXPIH/+3EKjlhxpftPKbMCwRPArBZTCcW91/yqWS
         XY6aoiDOXHpX8jY/weB616APHEnD3SKLKwcTcY+Q9jDV0AJIXT3hCC1eQN1Nb7hccWyc
         bLJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985105; x=1798589905;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=;
        b=qyUsEVtb71r9OzxzSDSZfx89r9JqEDMg7LHq0I82Lw3Mf6vETuG0FpBDqSHxpVEb7x
         0o3Cbph8Krloesp1jmgyz1n9X+8+ljZU+gBJ+YzqUh456K2R4QcoRkaOWCb6ddvkAIJ7
         D/9VMAoh8T30KhrkOffzBUPqbMQBXIqsDL7Y+tLayMg12fJO2/GUl0i2W6c4Oe5/Rbkk
         NyHA8cRnV9T+9UvpBomat9LA/BTlwIQqABw8CBrtK5hOK8qroet5Rg8VlmfCYVuBq0ea
         8WSFANo9mytr7G0s1zy8VIOL14WQTcfIN+OeAMUuq9Px1WZg8Uxgwucw9n7FuSqho3jM
         l7oA==
X-Gm-Message-State: AB4q+uELsrVGS+shehU20wgpAQOtHMk1igyQs9mJ5AV3gQrM/I2IRiv4
	7o8dZTv/1PPC588BNgALxtTDskE4qLtmQjVwmN3dPObx59RgFeBn/gIWb6Ptish+62JpoevNCmy
	mQMn/cP6Nuz2nDIPreVzztwwIppEnVw8vM7PTI4qPF5Iuepckpo6gNDqJIQ==
X-Gm-Gg: AZFdTZdDwSoOj4AXMFLx5iGpBOAw5grw+K6ZBlpGUwmPDow1PvSJnvSrTHVbE6PSwoK
	c9jtlUcmCbrt1ECWwgrI63q2ANknX9Zy8YnB5SeF7/N8xZw4ykE6yMnEAhiX0TTLb2t/nbhDgNu
	Zr9H9Q4G8S9vL58BTbsUHgOhv+0TbQH4/+1zM/XS8TOLl1JkSotj8bQ6M2c8ncRMBFizmOCo7Po
	mQ2PqITbjiqbIYUuKJEYecy+9mXw8N3ozZoDAohH8NDmq20d/Q1MJINEhF8+Y18ixjhF/1cOHut
	nhml2tKedO0Ww9qbrgYxI6I8DKdk/70Y95Uc5ljAV6KKwRUS4v223Elc61aNdUBO9JgqZ6xZ8lU
	LXNq21SVzdhLwHvLVQEKxLplbBBqipI499rEgNmMCqjdHzpGbtw0r/T6bmUSnJZHPjFsvsd+HHl
	gXYIneAjFy4k7O1GhvFHYWat3I9+/GHNhZ8IDvveXiIcgGnAZrNMotZj/r+gMaQPPD03f01v32
X-Received: by 2002:a05:620a:6786:b0:949:6027:7580 with SMTP id af79cd13be357-9562d656530mr516819385a.83.1797985105425;
        Tue, 22 Dec 2026 16:18:25 -0800 (PST)
X-Received: by 2002:a05:620a:6786:b0:949:6027:7580 with SMTP id af79cd13be357-9562d656530mr516813985a.83.1797985104981;
        Tue, 22 Dec 2026 16:18:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:12 +0200
Subject: [PATCH v3 18/19] clk: qcom: mmcc-msm8974: power cycle the Oxili GX
 GDSC at probe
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-18-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3281;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GqwDD/KS3JisOJyGf0Y19YuwHEK2IFbdjSXxXpx407g=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7a2MNsL/p8NXQ+83ltNWNEucjt15Unu2YvM9t3cvYbza
 /Mi9i33OhmNWRgYuRhkxRRZfApapsZsSg77sGNqPcwgViaQKQxcnAIwEbkz7P8L+eKYDCX9cvJa
 ZGIeJRjxLVhw7djSUrEeb6uSIw2ODkdWe35pdpUt9rv0VubTuQ/fI0SOr3Q6oj+PbYm0Gpczl4T
 XfykGJ8HXh34ylkvdcZnmyT5XqJ6/ILt/U7Tj8xnnHx6ZUHVUwNXsDXdU1dbFGc3K0RLqz8Iu6f
 Gv7Zr7kKOO3X1/fo6ztGp0SSrPpFkbCuZIHNXcKWm0ef3Jw5FCeaaFmh7ZzzoUa+oeK4XUiFkc2
 PLFpEJ8nu7bDsVj829qajWxbasX1nwuf1f3XFaKXnXVWllH7QMCql8Z9Jhv7VXpZEzTbXgV/u0T
 7zozx1/Jjy/0RF5U3WI02SBViH3T599Widv5UzwaOH4CAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b1352 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=5sZhapnqkJNf6wfi_7gA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: ncLWws7ykUfw6Z5jlpiB2tqgCeWaCpiv
X-Proofpoint-ORIG-GUID: ncLWws7ykUfw6Z5jlpiB2tqgCeWaCpiv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXyoLmYF/N2BhQ
 JRNS8P76NAk5A6QwYsTpIt/Es2eoYuEn/J0bqqIWTYSq0wrTlhjEyVMoyX3lsVksUWVoUMRrJoL
 H4V1HreAD5Banms8hSwVklyd3n4Fjes=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX6D/R/mU907Ag
 NBhew64POg8iQQoW9kT+3jUgfW3nG3/2dB2BbEXRjhPC+6jZviFaUUe1EPyEkq+v3tnknGq/CZg
 gAW+JpWUanFrCY4IhgXArZGvzTc/9aFwpChMSZ5jtbYEaUXyDk+n9mwvCgjJS5afs932JGy/JC6
 HmMB1BA82cJV3KAlYpxB6i3F9DY3HPIB0NRQ6EpKXJrB7h859vR0zSBEJscTpKkmdYt4neLwYAm
 WG/PrBxKogZegBbCxpzLOn5p+SzGCfkC13tV5fqozKF2TdnGLun+EZ+8r/irlqbS5VyRHtm3BBv
 j17FMzJdujsUNbtEe0DCfOMTJpo2i8/QSzahrI8YinewBefeo9y934IyCDOYkM00UTx0GqA6muA
 CJshzRPnb69xsE4syqc4orRZkKaOzOoYYfmcGkEauJvunK4HS9iJkY4WZDkA9SxD+XYzq4H4PgN
 w6dgbOq3gVVtMMRXl6g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

On msm8974 the GPU never initialises: the first hw_init already times
out waiting for the ringbuffer to drain ("rptr/wptr = F8/12") and fails
with -EINVAL, while RBBM_HW_VERSION reads back fine. All later attempts
fail the same way.

The bootloaders power the Oxili GX GDSC on and leave it on, with OXILICX
off. The core does not run from that state; it needs GX to have been
collapsed once. Downstream gets this as a side effect: KGSL drops both
rails at the end of its one-time init, before the first real start.
Upstream used to get it from genpd powering off unused domains at late
init, but since that was deferred to ->sync_state(), genpd keeps GX on,
and by then the GPU and its IOMMU already hold OXILICX, and thus GX, on.

Collapse OXILICX and GX at probe, before the GDSCs are registered, so
that the first GPU power-up starts from a power-collapsed GX. Clear the
hardware control and software override bits on the way, as gdsc_init()
does, and leave GX on if OXILICX fails to collapse, as genpd refuses to
add a powered-on subdomain to a powered-off parent. MSM8226 has no GX
GDSC and is left alone.

The firmware also leaves memory and periphery retention forced on in the
GX core clock (0x4028 reads 0x80006ff0), so the memories keep their
contents over this collapse. That does not matter here, the GPU
initialises after it, and gdsc_init() clears the retention bits right
after, as GX is then off.

Fixes: 0e789b491ba0 ("pmdomain: core: Leave powered-on genpds on until sync_state")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/mmcc-msm8974.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm8974.c
index f2e802cf6afc..8dc2d5ab7564 100644
--- a/drivers/clk/qcom/mmcc-msm8974.c
+++ b/drivers/clk/qcom/mmcc-msm8974.c
@@ -2747,6 +2747,28 @@ static void msm8226_clock_override(void)
 	cpp_clk_src.freq_tbl = ftbl_camss_vfe_cpp_clk_msm8226;
 }
 
+#define GDSC_PWR_ON		BIT(31)
+#define GDSC_SW_OVERRIDE	BIT(2)
+#define GDSC_HW_CONTROL		BIT(1)
+#define GDSC_SW_COLLAPSE	BIT(0)
+
+static int mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap *regmap,
+				      struct gdsc *sc)
+{
+	u32 val;
+	int ret;
+
+	regmap_update_bits(regmap, sc->gdscr,
+			   GDSC_SW_OVERRIDE | GDSC_HW_CONTROL | GDSC_SW_COLLAPSE,
+			   GDSC_SW_COLLAPSE);
+	ret = regmap_read_poll_timeout(regmap, sc->gdscr, val,
+				       !(val & GDSC_PWR_ON), 1, 2000);
+	if (ret)
+		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);
+
+	return ret;
+}
+
 static int mmcc_msm8974_probe(struct platform_device *pdev)
 {
 	struct regmap *regmap;
@@ -2763,6 +2785,10 @@ static int mmcc_msm8974_probe(struct platform_device *pdev)
 	if (desc == &mmcc_msm8974_desc) {
 		clk_pll_configure_sr_hpm_lp(&mmpll1, regmap, &mmpll1_config, true);
 		clk_pll_configure_sr_hpm_lp(&mmpll3, regmap, &mmpll3_config, false);
+
+		/* The bootloaders leave Oxili GX on; the GPU needs it cycled once */
+		if (!mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxilicx_gdsc))
+			mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxili_gdsc);
 	} else {
 		msm8226_clock_override();
 	}

-- 
2.47.3

