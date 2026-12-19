Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680972;
	b=bq+dv1E+1vbVYMzwn/Nr9N6KdD9SA0p31HApLqt0A7UJCv/AeBZTWkJXCo0dDpbmWyLl
	 BsygJn6JwcxMz+7QlJqySYxM1i64H7oHCNWLEb0FzxX4J93Vj+/oEMWZ5zSSm7o1jyrYE
	 YFUI7dC2R73IjwKGO1tJntc+SNTp7UORHGfhT/um8dp9REqhdk9skM3b2GN/5zmtQSLHF
	 29WJbbkzO3h9eXxfJWCYCBZmjshlYyr+vIPbcQPjCuSyPzRvK8JlMnbPo+bdbKKm54sTE
	 quAoCvWeNXFRSAMGHONYjpzGXfC4U5gnRYpw+Hv73aFH4f5EPLI5GbGOoFW/m1JyrEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680972;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=loGDcaIK3hNL0d9I/GLcsYhBN84MOUOMCDAFUy/7jLI=;
	b=EH0YTby82+wOW8MxL3Za9+yK51E/sJjBASUfCXxUQT4VpGBZS5ic4skVUpC/edSBlThe
	 ycJJkSZf0pvPAlwjgeqRmT6MWwCnufM/doDemvy0MzTyJLen1z4+be0EQaWyS7bPYfPc+
	 4J6NqYLs1phpOkEuTnE3Wv6LD8nXhBTJKiP+4IiHWRgkvorJcP0p00wYm+mxpYmjrLuFU
	 qUCjeqF5o2F4yFxE5X+D/dfTiNpqs2JJdiUIdnO8C/vHvd48OUxYLBSHkYKyYr/+Cfgp4
	 CLO01qNnGSOLb/GUR1SLrQdoF0tXGKjfAZojUxVVMEF7aMk/FkdqUwYHX4pKGw0us0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jicOvzhK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acQefpJq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09EB606A33D
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B09EB606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jicOvzhK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acQefpJq
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uFuw773375
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	loGDcaIK3hNL0d9I/GLcsYhBN84MOUOMCDAFUy/7jLI=; b=jicOvzhK0gpkxFFG
	vv83OGHhQbHQgIHGuKHHuEm6CEwM3+FJ8Y49+/mjjMPD+XrK6cCjDq9zK32++5nW
	3ZtVoenjfqnSVuHF1AOWbW0YbU2+XXsjogGp67WsUQf5P8FKUDbPxyD4Mm5rfBuv
	iS7InFGhcTTIncrRRoyjAYHjWzk9nzck8c67NmRVulYmS1IUoycSaHaeMH+RSiyz
	XK28ialkACGkWLJ8nuBZfP7uidswNkNcwF1NqQJaSsvm3W4u8B1IWTW/2+08R40R
	eF6RWTb2OhCyC/l0UMutl2DtxNDl08b6B+TyFiRV7qwf8MhMSGPlEtoZMnPIkdfC
	7PLbzg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes6sx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:30 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d3232fso516573985a.1
        for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 03:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680970; x=1798285770; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=loGDcaIK3hNL0d9I/GLcsYhBN84MOUOMCDAFUy/7jLI=;
        b=acQefpJqhAeHeuF1y7R8hynQ2nk5PBh53i2TL3O4oyL115/UnTKRtpE7/APZO3EJAe
         Pen5XXuWk7obdNguHA9ry4Ozs+rXhi6hMehogOllJqWDFXEmPmI7hCX0lkA08/0shLyM
         Q+sjkQqXyCm/k9T+12FyBKnSgugfM4JHZE6Pkc0OsGzQqMGjof/2CdaafAUinuOKettv
         n5C3L5B/6m4CmdITGnPwWg9N216D+IjwRF9l6gNBkZWnRVJniJntCfVThywB7ucdbMGK
         lgFXuLFutOWAhFZhp/Qbqw9QVlC2niD6Fwr3UzL2yqQqCOYUnGTsmqojmlVN7/edgXl2
         sNWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680970; x=1798285770;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=loGDcaIK3hNL0d9I/GLcsYhBN84MOUOMCDAFUy/7jLI=;
        b=k8hYSHqYP/81fgG4xlKbkIXV7NipR8Yikaf4NS6p2c7ZYZSJgrnj+LrDwszvLhWwzr
         3Hr9PvoMIg/wRWsSdAPYp+50CJL6GevWuK41VyT9Rk403G+/HyRNrkB3l40Bzaa8ieJ6
         D0BmNGDoUVakPpPMvQKob7d0nvKRdXzeYkOPtj1KRwGG+n0uOqdFpMUoyi79Dp1QVmnt
         qKZ2EfyQMcvC17fj7r8pMqVcr6MnzzVLQFB/d49mnNKW388zl7GguSXkts1AfZ3rY1gS
         qy1ovrkP8S277uKpGctB860nMBcwKoF9Nhs1aofcj1J1HDaHWO5ep4iPLFJdzl1/896l
         k5NQ==
X-Gm-Message-State: AB4q+uFfIQx9Ijeuf+K+67r42IsS0bQmd7g5zW9waaJDHaoKFyjEwCMw
	DjMz2EJi5+PaKbUgGH4ycZYcNYkutgoOls4ARRmWhvTvVFNdVV0jXy6oU/63exFxdFirxBGkTT9
	4o5D5FHulo79Mokw5B/d81x260KNXt3aoPipWU4vthY6kqsq8HSn0oW8JmQ==
X-Gm-Gg: AZFdTZeOT7lDVtvaajgJQJgVnq48seizM+YoVXlunZSJR4cRiFym7w5TJGRBfumByd0
	BwLWEH2ETrqNllok4/oZWJYzZoyhgfChVkDlPMf7IyJExEz4nRBG3oGMfqyKKOE2po28TEbsSm8
	rT4VzqUIlFaQ2nTefBKeuL1m/e8J4Odx961pzTcgl0KGZBa/b7b0i78A4CCPlIkAWGNrF5//03K
	vT10qe8k6HTBMW65TzFXBdNacuizPaL120/hWU7c6C8O4wZVmQDWbTldFFjUWmHvz5qe4tgXhSV
	YAjoHDkP20aATvFlAbFKmfDmPzjn1vaPaHftXIV4bM+Oz023lAl0NJZdidrd92Qz0YJKbPuXl9t
	zO2Y94wNA0tnfpPIJpEFOObi7a0tVJ2q8CNNqDaVp41paw+ODaoQEHAUTxHFVkiDeJaFkS3o2bb
	Wzxbo1Tqobbb7IiDLGP8u1AGCFHqTqALW5VSzpW0FayB02wRq8Z6x8WRh88CP2E/teSBq3sZjp
X-Received: by 2002:a05:620a:408e:b0:94a:60b0:c36c with SMTP id af79cd13be357-951ded580c2mr250669385a.77.1797680969843;
        Sat, 19 Dec 2026 03:49:29 -0800 (PST)
X-Received: by 2002:a05:620a:408e:b0:94a:60b0:c36c with SMTP id af79cd13be357-951ded580c2mr250666285a.77.1797680969356;
        Sat, 19 Dec 2026 03:49:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:57 +0200
Subject: [PATCH v2 10/18] iommu/qcom: handle the SMMU global register space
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-10-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4044;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=91Se8dVJx4rt8aAMs7OpVDBJHmBY8lh4kHkfijC/hyo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8sHLjkfsSuaKhJVz6wAfrtKZvG4V5YdnW+E
 wqnZpnbEgqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLAAKCRCLPIo+Aiko
 1b9dB/0Yh2jxCXZq9Nu2sPsWJVEtLsysNGwvH8d2U9sOP0iEhgcbo+HoLr0B4I//R89LF+J44B+
 v4maDwOERUs3kl3OphTBkV9yYGUH+VAhgdAt7e0Cgxh9n2loGIS97BLzvoH64xlQQrjDxh73bYw
 /ZPpTzMlVmzD8N5oFLYVzE9ClggOhfk30QgWhp7VzeJukvnvK07sTzH8MLIR7gx5jiUSzoUIgN4
 iMt3+ijqnOgJcx04jRC/aYo4fRsxqnOloD/OQ2jv+tLcLKsrVIMWObLDNNDe5mVgvJLwv84/yMj
 G6hD0KLOXYm/QGhDInqpIXEweOuy1LnbzUqmC3ViZAsKJvr5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: E6BYUdUE1OMJCsI9KXuevv0dCMnP-3Av
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXy0WzcjjrfmkD
 VM1nsYuPHwUUzB2CQCvtoxsdAs+ubNTip1MX1OgK0bmZU0wMiSrs+7VQzeN4iawmI5X/BMyltMg
 XwCXxdvSQJGdY6O+3S0Hy/lNxsHEVVjdt52/KGRRg1SxXOwr8FNeFObibHYufhXtf4OFHR6ZI5K
 ZKOt/4DN1ACxjePAtalzCu06Lumc3KY3kXM71dmhiBsnbaJCjOETomgXf7OaT/g8UN4w0Mu/PR6
 f0JfU9+MMscFYxuG0oo6nsdqurx49kOaw6scLbd3Eyr2zbrtTSOGYlzPRtuzgjHhSzwHdtQuNfw
 VWnVOuf5ZRkCLXOnT2l+LDVUHaI2KJEQ6tvxDzW++4/YPKipEvyDvQu2734LFxMaxOGp5cUFj6E
 ZNsciYPeygVNNgkatd0c00jNgXoYiusn4TzNi7mJNn8oEy5JzFh2qloZr21SUebOa6sUhzFegAi
 V6AZX094lfUz5EcE1vQ==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266f4b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=sZGz_C5cgmtgAgCna-IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: E6BYUdUE1OMJCsI9KXuevv0dCMnP-3Av
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX9PpaTZ14nSDR
 8XLY8Vp+IvFxZ/FwAtvjeVBnJjI8hL0+rR6baOGgcUjyva4AadSPuI9FW3/jHZ1INPgN3ZxWpIC
 D0okgdI+29YuJAXTBEkoBWwb7WExL7A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

On msm8974 the OS has to access the SMMU global register space: even
the TZ-managed instances expose OS-writable implementation-defined
registers in it. The driver only knows about the msm8916-style "SMMU
local" region in resource 0.

For instances with a per-instance configuration, treat resource 0 as
the global register space and require it. Never perform the
SMMU_INTR_SEL_NS write on such instances - offset 0x2000 from the global
base is the implementation-defined MICRO_MMU_CTRL halt request register
on this IP, not the interrupt select of the separate msm8916-style local
region.

Do not clear the FSR of the context banks at probe time on such
instances either: they sit in MMSS power domains which may well be off
at that point, and an access to an unpowered register block stalls the
bus. Skipping the clear is safe and preferable to powering the domain
up for it. Safe, because a collapsed context bank has no active logic:
it can neither latch a fault nor assert its interrupt, so the window
the probe-time clear protects against on msm8916 does not exist while
the domain is off, and the first runtime resume fully reprograms the
context bank - including the FSR - before translation is enabled, so
any fault state the bootloader left behind is wiped before it could
matter. Preferable, because taking a runtime PM reference just for the
clear would be a power cycle with no lasting effect (the cleared state
is lost again when the domain collapses after the put), and the
get/put pair is actively harmful for the MDP instance: at IOMMU probe
time the display is still scanning out from bootloader-configured
state with no kernel driver holding the MDSS GDSC, so the final put
would power the scanout domain off mid-boot. The same treatment
already exists for the TZ-secured contexts, which skip the clear for
banks the OS cannot reach.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 38a4f493d290..61e2695c96a1 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -58,6 +58,7 @@ struct qcom_iommu_dev {
 	const struct qcom_iommu_cfg *cfg;
 	struct clk_bulk_data clks[CLK_NUM];
 	void __iomem		*local_base;
+	void __iomem		*global_base;
 	u32			 sec_id;
 	u8			 max_asid;
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
@@ -793,9 +794,10 @@ static int qcom_iommu_ctx_probe(struct platform_device *pdev)
 		ctx->secured_ctx = true;
 
 	/* clear IRQs before registering fault handler, just in case the
-	 * boot-loader left us a surprise:
+	 * boot-loader left us a surprise.  Instances with a power domain
+	 * may not be accessible yet; they are reset at first resume.
 	 */
-	if (!ctx->secured_ctx) {
+	if (!ctx->secured_ctx && !qcom_iommu->cfg) {
 		ret = pm_runtime_resume_and_get(dev->parent);
 		if (ret)
 			return ret;
@@ -888,9 +890,18 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {
-		qcom_iommu->local_base = devm_ioremap_resource(dev, res);
-		if (IS_ERR(qcom_iommu->local_base))
-			return PTR_ERR(qcom_iommu->local_base);
+		if (qcom_iommu->cfg) {
+			qcom_iommu->global_base = devm_ioremap_resource(dev, res);
+			if (IS_ERR(qcom_iommu->global_base))
+				return PTR_ERR(qcom_iommu->global_base);
+		} else {
+			qcom_iommu->local_base = devm_ioremap_resource(dev, res);
+			if (IS_ERR(qcom_iommu->local_base))
+				return PTR_ERR(qcom_iommu->local_base);
+		}
+	} else if (qcom_iommu->cfg) {
+		return dev_err_probe(dev, -EINVAL,
+				     "missing global register space\n");
 	}
 
 	clk = devm_clk_get(dev, "iface");

-- 
2.47.3

