Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985085;
	b=r6Tm/oesC/KS3E4ri6nPCsD0ciMaDMotPxcokjmFOeTQlYr12LFkjE0Cf2a0cxie3Wxs
	 7XsCk8E7Pe6MIH/qE3YuvVolsnVlk3bgbAqbNZh/RDlRq91ZulWyF86hv2gZCak1yqsjl
	 elGlNGdHznpsK3JGOlYkRG4LdGUoKxXO5IbMjO08UXzp4iT2nRxROCJL4a4JrfVdt2OWU
	 OrYt0dK5xCOTX3TXA2bclCVXrAp4l3CCFYuKyDgvrZ3+GLg8agqfIajpjDLMMmUXKbYm7
	 rTrE/AAAJ0wakAVBz0lUItlKFpPqvNnrbnSgQZh0CZ8Rj9Iwnu3YZCd1yg6W52lPLyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985085;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YeM3L1ZwQfTI0XcStZFRK5TFCiGUQxwB3pm9oK+cVnA=;
	b=mZ9JBv5FUpOHlVzLF+MkWVMB2nhOHqqXM1dxwHZOiBk1FIDhAlots6dFpC5f2Ko1Vx1E
	 ypcCarBguYh28hWbuAPijSv+swDDBtH3w0uF9PMPHLwJkqCpg4rKhwrs9H9nV8N/Se9Ik
	 0vkVAuPHo58gHrq+LqnxDJkLgI/bhV2wcb+ayRoV3z/3N+05AK790/ec6ZeGyvbMoo0CN
	 ppOmgcJvHX5CY1ckmiGsAG3Kp600wNKMzqCMm06mCJqAguIhMnNqbzdHtR233S+MbozBv
	 M7u9hWN/EyGpxVSrloovnYX2r5UXZ4nlJdTif34pGuUHQ7uyTGYKZjwAyJz51nXMfLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rd0dchnn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fiBpyZ/x";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7A4606A337
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C7A4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rd0dchnn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fiBpyZ/x
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKZptJ2616747
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YeM3L1ZwQfTI0XcStZFRK5TFCiGUQxwB3pm9oK+cVnA=; b=Rd0dchnn9VftpT+3
	uPlM1saz9VowLI67CR2G3D4Gz8SdPt1eeCmbpNimuLp9KPstn39VewtOpnc4AYgS
	1eoLay7anMWVD7cdxMf8JENZQChKzTKXPXzw3v6FQd+M+dI75yqDlo+jhYrm6VHy
	15Hq0LtUqWeJnGxW+WZ1dvm8rmI9DmNlEDpjX8tQ3zGKdgJDbfCinXU+edBFFTFT
	UkC42AXACEfMiYRaNuHABsUBcwKxjpZdXpihzbPX0xFoVbWmklBeuNjJqUYXnwQZ
	wWBe128g7KR0QwJ/l93MHHk6mYyxvEPjwfR8rboF5CcSjx2i4y+8oqXK1fXbPvAW
	gzgK5Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqsyd3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:03 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-934963b2bc0so231567785a.3
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985082; x=1798589882; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YeM3L1ZwQfTI0XcStZFRK5TFCiGUQxwB3pm9oK+cVnA=;
        b=fiBpyZ/xl4Wh6KWAl7c+PeecHvW3TkB9zH13CtIzdRhumaLsCrdJWs2Sn/8OQ5H7Tl
         V6kvLxvmCo9FBOC2LHRBPIFIk+KxDqOuJCpQBw0tYGlowV/mXP1s9ZoCb6UhmEGlIR6R
         rmY/cSHqaEsVxxnRZYA+2RN06H9haFfoCDBKOyzKct/QQ6WYt0DPTHIOLT7IOR7lcg8n
         5u6U6i6IqP9bEbxUZ2czpwDvUeIfBu7OAryQXZ8zXib8uSMzpavZQeKOlqMulSALhWJw
         JlAZTesdczrnd9dD8lqAjSmF/gteS2E23aACox29sFVzFnxbJ/Xkbxj2Uk0TrRH1tsDu
         kW4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985082; x=1798589882;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YeM3L1ZwQfTI0XcStZFRK5TFCiGUQxwB3pm9oK+cVnA=;
        b=D5zT6VqNpz0gF2q9+2RmHgS4O3WG6SHPd7tYHobgbzGDexIcaYul8ku4ogQRgHqFkG
         I0sKGL0z71UajXs78OuXGIWGSTXMVjyWsaMqplkUooI0enlBcYy6yHPloq056TsCbU63
         aoG2RtmDvvoUeTdD5eFo4c92FrdmzVdd9jF12fJtwjfIaZ3EL79twcotOPUju4hQh9eF
         SOJaSZ7qLAabC/7byy/mRtujw+a6D1bV+d1beglbSTetG30jXI4PsdgygXVg4kCHz8oe
         9FN755dI7fyUnoeHe2pJQaUqm+Of+j0QMB8Qb4Byp4LJmATqembYYyhGCRivCcWDDkSw
         DNbA==
X-Gm-Message-State: AB4q+uEXfK01z/7kUO9Dpr9oKbpcu/8sMGYEEbIyKZ/nw4DmS32p1PnW
	yBLrTO0nPhcYq42KGFGafws/vY3eP5P8h4YYxvo0+jwjEzMKEYI/p3kVY+RFKF2RfAq0RZZ2TPu
	aeDznryM73hcf4PfzbQo09cGQqoSEEM60xWaSd5mVicXqTfelbzTYTZxHvQ==
X-Gm-Gg: AZFdTZfJQq5b98n4thz9SZ3Gq0GH+LNRyvGkdDvcYh3WmOeV/hYS07V6gnwdl4ME1wu
	8pQBpAPJzjGbacdpjSLIInOzw0KMIpdfSILY5dUSVpBrmvqky6ZVfn/XPBmyUI09LaH+wfHvVTw
	cu1IjkL+7fODmZEBYuLSriDv5vBt19iMcpyUeNCyHi5UKH3BhGroANdMZegEYM3FfFPr9MX5iuV
	4ItW4UBus/okn4CzdXTqyCU1Cm5kH5BO7+5Xt+r3qa1yjRFNbVT1eBlde9owurFiG2ZLuNWRWAW
	6NmQrOqQArfhJxbWntTmCl6T8xfiAfqM4lk0THN7DZuDNOtbrxMl0JnLWeB71ABFcjZBAvZko+u
	ez4zwinemUNooOx2Fbmu3JpYbySKbiqQZ9kHjrPvyqyG5wiHTww5kS80CPGbP2UQ2YyodSOR/S7
	Bw7K9gCRxc/TJYJuhUEiJKUQY/RKn69BWa7RE5vFYVziF5lEQV7TzTKsAzJD5J73jts6r2Luwe
X-Received: by 2002:a05:620a:414f:b0:93f:2d10:ea49 with SMTP id af79cd13be357-9562af803c6mr705379985a.45.1797985082172;
        Tue, 22 Dec 2026 16:18:02 -0800 (PST)
X-Received: by 2002:a05:620a:414f:b0:93f:2d10:ea49 with SMTP id af79cd13be357-9562af803c6mr705375285a.45.1797985081684;
        Tue, 22 Dec 2026 16:18:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:05 +0200
Subject: [PATCH v3 11/19] iommu/qcom: handle the SMMU global register space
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-11-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3927;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=d3QKE0v46bpjXoRRWqIH7uRVHBdK0TT0Pm8AkUYCq7U=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMCTsRMSR6LOFn8dB4miweApPCDq9R02S5ci
 3jysxTzdAaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAgAKCRCLPIo+Aiko
 1d/oB/4isCn41gLXuEeJBmTOco8S7wyKqIqRSy+yVjYtbRtVjtb/mYwYFTGkbUAjqZ0xZ4S2wSy
 IyKjlSzLa5LmZCNSmg9E/MZZRNdmsOe2pKczaAsvJ6R1O/htFCNiBB6HLKtlw/iPumTqFzP7x/S
 t1rY78bXchg/mNp4Kfw2COVt0Rx54cpy/7zU6Mv/TRS025yfa49nLEp8guI3LBXfdwh4P4mrXlR
 TUuF9s1mvdbCl9pGVLUQM0oog2aqg3R5P+RL+TJun4WMeCL1OZwjazKpzMSuidDkLhXNhmL6NFs
 rBacv69bdRBGTpII44CNNk9eelPY5tZBR/UpBQeVSod/jE4v
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: Sdd8JbSzBW8q00awXPhfLPzt009CZJ0H
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2b133b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=Ci0EviP5yyffGhYJtvMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: Sdd8JbSzBW8q00awXPhfLPzt009CZJ0H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX88hXGl5eoeQ3
 953StOirhQ81/uwBdpNjoQPibq8UheNXeOQz74ZWviI77AjyiaaZPMV4v3PD1TAy0d9DcS42g2z
 MhlGm0CE8fFVkmdlR2d6eyx2+94DS7I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX0XhbR/jrfrF7
 GblQNHx7Wttlijky3Aji7ah8zHu6mrSvyW9VwKjdbdqX8LkB09oT5k3wt+wrmTP+FGu4BOjy8b2
 OGlrhNq/VI/bdSjGiJ3HKLjf7dm0RkwumIhfAsjy4aLCF66KpCGglOD9/ycOZa2CcD/DbxJlhXL
 Ve2xu0JFCYP0sWuXnQEItLF7Zxtun1vrJSHUZKcylmpQ8S9mp3lqrDB/9Q2Ed+CHipq15wPLreI
 zoa4l6kO9AbsoNcACW04pLfTtUQLkyDPO/tZW3vE0hIQYGSEoXCX+e6+CYdI2pMVKcAyJNwk3n8
 0YoP4MgQ3bCauSbnWPy9F4pqpxh93VCWAKmh+jp91CDXrTvX7Mr3KJBR89N4wT0CPdg37RV3efw
 EBxCYRj0bvm0lUE/Dwi2s9xfTEKREOlZP/PEhSsU5JF1Lv/pWNuPgNWXKPM2gcMtRwwrzHurloS
 pMgaiCYINtcEEOb/SJw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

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
bus. Skipping the clear is safe and preferable to powering the domain up
for it. Safe, because a context bank only raises its fault interrupt
with translation and fault interrupts enabled in SCTLR, which the
bootloaders leave disabled on these instances, and programming the
context bank at attach time clears the FSR before it enables either.
Preferable, because taking a runtime PM reference just for the clear
would be a power cycle with no lasting effect (the cleared state is lost
again when the domain collapses after the put), and the get/put pair is
actively harmful for the MDP instance: at IOMMU probe time the display
is still scanning out from bootloader-configured state with no kernel
driver holding the MDSS GDSC, so the final put would power the scanout
domain off mid-boot. The same treatment already exists for the
TZ-secured contexts, which skip the clear for banks the OS cannot reach.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 89a2c2b26f02..820051d6b6c7 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -58,6 +58,7 @@ struct qcom_iommu_dev {
 	const struct qcom_iommu_cfg *cfg;
 	struct clk_bulk_data clks[CLK_NUM];
 	void __iomem		*local_base;
+	void __iomem		*global_base;
 	u32			 sec_id;
 	/* protects powered against the shared fault IRQ */
 	spinlock_t		 pm_lock;
@@ -803,9 +804,11 @@ static int qcom_iommu_ctx_probe(struct platform_device *pdev)
 		ctx->secured_ctx = true;
 
 	/* clear IRQs before registering fault handler, just in case the
-	 * boot-loader left us a surprise:
+	 * boot-loader left us a surprise.  Instances with a power domain
+	 * may not be accessible yet; their FSR is cleared when the context
+	 * bank is programmed.
 	 */
-	if (!ctx->secured_ctx) {
+	if (!ctx->secured_ctx && !qcom_iommu->cfg) {
 		ret = pm_runtime_resume_and_get(dev->parent);
 		if (ret)
 			return ret;
@@ -899,9 +902,18 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 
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

