Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680991;
	b=m4ZYTwYldGpPgWCGHwW52kD5O+iRxaRgxCGB1FzpZYjX6OQhWw511DeAxjTmgqHWVbZB
	 ssInajBooQIUAnopZkWu7mFE3iPkpP+2/JylUHrDPZ9ax+ElBWD6vyydQzXQ7MryxqGnr
	 knEu8Z6DhqYzwT8F/seILk24J5CZ1O2fmnqD1ZjC4UjWjOn2I34uvDljbN1EKYZGlbPZ/
	 MTpKlwtSzPFdUpViG8qL2QhGmmD7rFDbJpENpmJRoEPP39M7JH9+PUtgblCB43PS+1p7w
	 JfFBEDy74ohgpu33Xv/CE4tzpOcc2lzUe5vdDQTeqH744pVHqa/hjSWCEn+vrVXrZrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680991;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lcGcY8x2QUvtY0GpkEk/v5972Lm7yHF3dtCHWwkXC0s=;
	b=48uB0GwG/pfuHm/Uay/AmWvda9GU5BsfxMaWsgr5OcNlhFobSQRovnfVPz8/siZ7tXAQ
	 mWNDhtsYDlOqeNVmUbxAMmY/m4FS8DPBIw2Dui/o+00tKcGueO+ECBkWrkocbFWQ2Mwky
	 VPiC4PwyXF/SzvHs33I7jDMTwL4SME48kaFcJxo/1fvT/GFAWrnJa1i6R6/qffoanVtNZ
	 WfSDc2LAB6WVT3cUzXBNIkYryr+jQ/2bL4En19rUUuL+nxHbNo+OoxYl4j3zCtD6CL15U
	 9JUrskx/BhufNuqgH5gg5YNWnZtUgOYsxJP8eFGRa5THWRWS27BubK6rujtp0b93hmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRjt0+JB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WpEc9U/z";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE21606A334
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE21606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRjt0+JB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WpEc9U/z
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u5de954990
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lcGcY8x2QUvtY0GpkEk/v5972Lm7yHF3dtCHWwkXC0s=; b=jRjt0+JBrY1+GSWw
	UoTZO6cNl4VOKcorOdGDlop5xsIfIpYEhpiglnEZhgNJIUjMmjErG4kHgJK5p8Ns
	sRsrqyYGIScQtGYhtsssU1/xqC4MJm0NMPopZtOc4RI9x4ydrs3wdxL+NN6+9chv
	pYn2zx3qz1AfvyUAhTR7H19NX+5ZejRucpD0dmuKdw436ZPLlEtPLs7K1B+70tjk
	ot1SkVsnnTDZop+GLoSls/+AfRAGCNSR4SY/qBW1tOHwmjWT2Douwjo3A/aQha54
	bbd9FJjdltQZkMkxtk8MXk7kYAPcVikZLAYiVyAz4tAT30mO/+a6X4XvmIEWigG4
	+oHm3A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hry56-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:49 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95041ca2e02so389185585a.0
        for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 03:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680989; x=1798285789; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lcGcY8x2QUvtY0GpkEk/v5972Lm7yHF3dtCHWwkXC0s=;
        b=WpEc9U/zrj51HsG5s3MYZpY4eHuMVMlCE5+KZjuVQbjLA1r58AVAUZ6G4556QMlMvg
         hRKh8nmzGBFI4s65ggZUObaP37tqBGGHSxTTS2sIjh8rTjSK0o7QlNO7TDgygWYB+lNv
         VK/vyk9QgNg056ByTDccWJR0OlcjNvIzyj6+KSlKXxhJds3qrWpJlsfu+d/wSvQcWhwO
         w7k4KE2LNQMDkzJHoY9Dsu6rJt1m4s66PJAPgbyKusgNzP+4ZePKLO76YLQ3j8xg1iO3
         jB7GNook0VOK325N4D2chf12oHLaaAX5HHOjgAiISi57H9jZs1XrqASwvuG4xQSTJPg2
         Yxcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680989; x=1798285789;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lcGcY8x2QUvtY0GpkEk/v5972Lm7yHF3dtCHWwkXC0s=;
        b=QbTV7VEeiwG/tzKuGkdnDDyh77TsBSPZAUtv70xfKEetLxl+ukTHSfBiC1uy04goer
         Ov9l7R5R7ouc7K8J8CMqKfD1Xf+i5TUta3AoZuXZUr+0bkU2gRqah/+2O9bn3iixIid7
         EOWLstlM2D4Wkz1xq7f/NiOA38lXn2wn2shBjjZ9pd8Re23pcE8Aimug3yYZmGgtlmMo
         KMLfKibC2cFqx5R2QjfjcsOaV/EwrK8wsfe4tQVnQ6OcWyMAFVui5HfNrWd7XTUSa6h4
         EDeuPHNYiQ2dRf7vN1cBOprxZCfXUgGgDnfwLhFrJkDF/Wc/2ADZeqzQZacwUE62beud
         L2bw==
X-Gm-Message-State: AB4q+uHCPhTwBgNKsctccb6jdpJ41Wum0+gSTkLgMGKRmvXRMQ/ipaEo
	zVO4BOHC2JNbanaYi0/Sv54s4aWIO/wpjGDfjzj+hAHqqjsn1ouW5V8hosKEdwLug/lupRUA8WG
	agiMt0AJxFF7ZUwxd80IzsX/SaUjm6aH0doiT7aVs9BNMDtYXzXw+xIBI4w==
X-Gm-Gg: AZFdTZedlxIriXXfnEW1k0RjOxN5XBMEWIvZr3wSnwr7+Mb1iPuKuSb5PcWy+ID8nGg
	yDdb/MehVjqV82lCkhx8ig11yWrvYKtRtD2gihXaw7CpPbQVfGomIHycz/RmfrifMP9eTL1vRWE
	nf+JRSP46SyDmjvGvYtMwHLi3mIastIV2cEz6ik0mmHl4sLjYsbLRRqPOLjNbqotlZDqDCGOTcd
	W1vwPmvY09Fwz2n/XYIcCYckqMRIXNYprTAKX1aMzMXJNzynSqp+Vfx3sk8cvhfjWzQOFlthjiy
	NWsQRFmzmsOmBccoS5SaY5XDn1RaKzmvsRnyjZe1a9/5a515TGbmNhYr0QpitQqm3SuE+IphkH/
	9sCL8jnrVgDY9PSxVSNPs/VlVkzVKnB8guJdPPKaTXf3XbM20ZWjjOWTGYi6dSc/2eQxdLRZeI7
	+lOc1X76y2G3XrtpgJWGQUaKUCflwyI+r8WLJ6BVqX9UphtWesWKlMDcrtWI1ty6VLoBcGWnZ/
X-Received: by 2002:a05:620a:4711:b0:949:7c8c:54dd with SMTP id af79cd13be357-951de86a5c2mr255592185a.59.1797680989351;
        Sat, 19 Dec 2026 03:49:49 -0800 (PST)
X-Received: by 2002:a05:620a:4711:b0:949:7c8c:54dd with SMTP id af79cd13be357-951de86a5c2mr255587385a.59.1797680988704;
        Sat, 19 Dec 2026 03:49:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:49:04 +0200
Subject: [PATCH v2 17/18] clk: qcom: mmcc-msm8974: power cycle the Oxili GX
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-17-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2624;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ophaxfGA3GsA5Ta33tDpWFTpUHAbBt1UnyUdOebCGws=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Zavv6l20cFW0IF/rra5HI4vPsRUR/wUiBXpuTUtIXRO
 pXvvgV1MhqzMDByMciKKbL4FLRMjdmUHPZhx9R6mEGsTCBTGLg4BWAivA7sv1mq5kVXWR9nl3+/
 55Jx5cu6g+ft5i4+9LSg2VbvxdkDb0K4i4zOygXOkNdyeeC764TQn6tHWj42BZ2I5dBVfrcpi6F
 vndhnAU//jtSUOsnMLJ3G/YzsFh6RLd8fzwqdyVG6mO2UTk7gyXbbzd0qYrM527QYYpZuveE0m+
 Xa7eKizAlaa2dJ3jZNuCh/n5/1xcY8A8kzWTmGwhMWRVZJnktay/L9/Xkm0UtFORwRDyRlRI7mn
 pJfFP7vyTW2Du9LnJFHpwQ6a1+u/fB71Vsnt20b/ZX45Pjs1jpci6ltillmFf11reormRk10Y5P
 5vQcMMrzrjmy4oLwHS2j3xU8yv+bA7jluZZblKpGNC4BAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: vqnr0KKiC0O3tVkUxGlmkPipvPij-sEX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX3VHxghfCpD61
 H5ytgTUSiVjDsZSSVz0duprGTYMZZ0A2kM38BSeyqgRP+DTLzWu91dEKwtmJkNvwgw0QA39Khca
 FkOO645OmpBmTia5n1joLK6rz7ZBhQo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX2yEuYpAaUIas
 nXZFOqXcpxSKX36lk9P7RfSeYbQFyZMVZg1KFjWoPxVLcy0luy5UOAlf7ztVqDeyYf7yuMOEnrf
 XVEG5YzO3hVXqI+KmOjcbIQnyezkI+ejLzmiNTlJKBBp/YtPL0fmH83O6nypgqH7X1eaV4ygACg
 IDTfsSwA0s64M/x6NBhoWUrZrV8OUQNpLwty5eQ1tZEXQjlns4lH0XT4trHJEPSGDGmMPvboUDF
 w8DoBH1SirrHGr06ux1of6+lS9rPVu3dMYlixlKivN8VNnIGLJHL0Hk50UthJf3van+hOn8yrTz
 HwB1/7fFnzAn4F2i7208gaLbPvZNAw50Yed9B/r3cq6AyBNgmh8YEhNWxQVvMcYCNebj5b2ulvr
 LiTCxJMS42RkxpZIxjvWYpCbmEFCbVRM7ScDFLfJNpzPrrFg5raChgzuFMCmURRy8RPA1gtPQSF
 i2XBMCyGiqomnvu6Bzw==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b266f5d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=5ZyrzoHgGNSj05hBIYsA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: vqnr0KKiC0O3tVkUxGlmkPipvPij-sEX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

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
that the first GPU power-up starts from a power-collapsed GX. MSM8226
has no GX GDSC and is left alone.

Fixes: 13a4b7fb6260 ("pmdomain: core: Leave powered-on genpds on until late_initcall_sync")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/mmcc-msm8974.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm8974.c
index f2e802cf6afc..c6aa7da577d7 100644
--- a/drivers/clk/qcom/mmcc-msm8974.c
+++ b/drivers/clk/qcom/mmcc-msm8974.c
@@ -2747,6 +2747,22 @@ static void msm8226_clock_override(void)
 	cpp_clk_src.freq_tbl = ftbl_camss_vfe_cpp_clk_msm8226;
 }
 
+#define GDSC_PWR_ON		BIT(31)
+#define GDSC_SW_COLLAPSE	BIT(0)
+
+static void mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap *regmap,
+				       struct gdsc *sc)
+{
+	u32 val;
+	int ret;
+
+	regmap_update_bits(regmap, sc->gdscr, GDSC_SW_COLLAPSE, GDSC_SW_COLLAPSE);
+	ret = regmap_read_poll_timeout(regmap, sc->gdscr, val,
+				       !(val & GDSC_PWR_ON), 1, 2000);
+	if (ret)
+		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);
+}
+
 static int mmcc_msm8974_probe(struct platform_device *pdev)
 {
 	struct regmap *regmap;
@@ -2763,6 +2779,10 @@ static int mmcc_msm8974_probe(struct platform_device *pdev)
 	if (desc == &mmcc_msm8974_desc) {
 		clk_pll_configure_sr_hpm_lp(&mmpll1, regmap, &mmpll1_config, true);
 		clk_pll_configure_sr_hpm_lp(&mmpll3, regmap, &mmpll3_config, false);
+
+		/* The bootloaders leave Oxili GX on; the GPU needs it cycled once */
+		mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxilicx_gdsc);
+		mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxili_gdsc);
 	} else {
 		msm8226_clock_override();
 	}

-- 
2.47.3

