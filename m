Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139167;
	b=rVORpBdUBQOQ4AcSfyHpJHfofYoT1AfGJR5Anr+8SQFPFsCH2xDGfGr1fpKD7NmrEu3V
	 qc9q0HF+HosGfRR4LzE/zwgGS5oX9G7sYU3AG4n4kSDCA34amO2xHasieXX5cjRMD6z2O
	 zom/UgmDAb9I9StRmEFF7KMWwtyPes8v7cDLFLExfD7loGZyOQ8Z0atxnNbUXGYrqxQJD
	 lgnC3rsK9mTbanAHZveB0jdNSNQKT2mNiUgvqQmxmW4gbqxzHqN/k1U2qd7wl0J6lCktr
	 bUPhvQizscI4ShBYGDXGl837jdZkyUnZj6+Pg1ysJFh1eaPD6SiXvYu81NsuEDVQ4dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139167;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r4FAFnZIK8QMNMbifeAHXKvY6a5VafCRGsJsJHnqNUw=;
	b=19Jx2bI7V56Kuq6s9HxAxdgSE3uCU4ZjLRnAeTayzvHolUqYt6J1F9zP0/ziMpbk4JLZ
	 5OCNXj3YgR9sCA5AsSwmCdBE4oifPp+kJzrUaDuvItyEcsSxUGbMvI8FujRWnWxx+npod
	 UVXQBapVpOK0bN9yOsslJTl0wjS5bGlgbqP3Uc/MXDosKLwHxlIF0H9MqjlpOyf6RCPB5
	 oWr2KihW0ZrrjOI/ry6IVfBGd6zbKbHvoAQtn0GYQf8IDKPue9CUoeT4fLdRmRU8Qxllh
	 0iIow2SJlOAZ905E0R3TmbNIwsmBLlvdgGhzXgPlvsRc4WLrSBa9RgvDTVEVYjc08pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cQ0AOCy5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ehHT7y2k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA8C606A334
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA8C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cQ0AOCy5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ehHT7y2k
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6vD51451504
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:32:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r4FAFnZIK8QMNMbifeAHXKvY6a5VafCRGsJsJHnqNUw=; b=cQ0AOCy5nj412Qh6
	R4XZdduuWYUJLiVa5IBcOOPIFOFJy2p99qc3OOtPHZ6eJhSWgZ8MAxev9GbBP9Ty
	wsm2MvdQavOdg718xZ88Wb03i8IL1Y/slLKpsBwf7wA3eaLjyozzbELloo4XfwH5
	huSCPC8nYJoKQi6z1I7YQOWxMnCGFGPow1uqTOvgZsfey64AUs500PeSYOyTCkc6
	AF3XUg74XXat0Tcosx2wUqbr/eulp9ghmVE82R4yzJZHbHGL4iMnOSP8VsdoiVBr
	ox6ftYm0UicDr3DE71j9TsbLMDhQHVJIeZjRHSJcW4uLAfhpr6O4HgJJB6zltxDs
	DFpVZQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2q5a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:32:46 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so17342836eec.1
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139165; x=1796743965; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r4FAFnZIK8QMNMbifeAHXKvY6a5VafCRGsJsJHnqNUw=;
        b=ehHT7y2k1vHLGyqu3qDFxy0mONYz99WnVkO8+6ilcWEJ4kECuFlV9zsAsDi5iK7ZVw
         OnljkyQsVA3kJvBogOICuA+V5ctf6Cy4YqqAqeTEJ6R75MyZ8PI+qSpbs2+3PiAbUESE
         O313OKvZ99Qt8kvTDUlbmeVJElDK8LxcmEkQePtNVWkd/ougubDlPmKwBHulxjy/Wpga
         Tm/R/VAG0iYWnbEEmaFUNjNWFm3viCogFmnfQmKZS+nIE0bxloOUYBfcIa++UvyXCjzk
         6guADBkXQ6RhStcvcyYAbNglUt2Omh17dZdoTpwOcSM05SlUzo6e/tUuNCcHQubRuDhk
         sWsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139165; x=1796743965;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r4FAFnZIK8QMNMbifeAHXKvY6a5VafCRGsJsJHnqNUw=;
        b=EWBI+kwcGLNG3vOd2lRAvZhJVS4kTvyg5AiKPJTVJzZLppsDr7LZSxYIChrk3WPVIE
         XADtZUn7XFQBKgArvJtVxILtXFiHJqSXAptZa9WIiHOx+NdMyrHDICBmK8Fd3TzE08+I
         aTpqoTz89P7zXJiaFuieN+pooZy0gf993mRfMSwjBbuGcik3KtRCFbYhL/Y3b8DclGXG
         RLdtqme6x4jIwnbxDX4YfSJeJTnqI0WVnkIImZQVHYFrETAv9ey1AM+3znicQ/uRmnev
         7tmLsM6qYsTE4wK/ffT1oQa+yRxxyINlFUDu9PrjGcZPFyprPWvC9KasHlJdXs4wzz+W
         c55w==
X-Forwarded-Encrypted: i=1; AL+hErGmz8Uvw+eybzA8hCO8b7qQm+rTybF4Oh7Pb/gWKfPA1it0CWbRJ52mrdyQ8o3qZRlQimY1FQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9aRGqJRj+Xu/xDKfCAcpN6ZhWDwAn6Id0AGu1ykEUG2NUDirIT
	nUV23ykpqExl50NBEW9uF1id6cKJVzpY9pRAUkZpxDMltUA8Mcln7iPR5abu7o3/GmnWJ8nrljU
	NP5si9mQESWn04gyJ5qe8BXDXFfJW6s8kS0L7Vh7ie6b2Sf9dDzotzmbo/dbQtmQTSA==
X-Gm-Gg: AZFdTZfAhGDYdxxZDSr4vqmwYfXJiXKLQOAmWUeZevJk8S2LXEz2YFmJfJgjwi1h0fp
	U8C1ImI2K37jvMwhCepUzP0FO7UmjTgQ4FxCfog8KMIUgFBzY3NQrxt7gk//knMNsn5aKJLfC+X
	MiIcQo5LGV28rHc53ILfVNRylFxnnQ4TPystvgbUYcecz17MScVyZFD2N8s3v57mHo/dpcmmlSD
	IV8PDRx81bQnraGZOUw3KIFKSkPGM+ELiKwzd5uCxe3AXsnpkhc+ceXJDn5DWzGFMdjcP8vq3JF
	0MtMcjkukNew67HvlEh4lsn8cucTm9X92usmGftxkTzlOjQbsq0soj6IT8uyGS25ux5XfRPjcLg
	SDGKlnImnAX6PY3Zt4Gs/0Eal4SqMLicy2L3wVt8HPJJlItq2pTqULy67n4kymkRDSaPrZ/FEZ2
	p2ddZO
X-Received: by 2002:a05:7301:6184:10b0:386:a9d3:6ce8 with SMTP id 5a478bee46e88-386a9d36dafmr28134574eec.7.1796139165030;
        Tue, 01 Dec 2026 07:32:45 -0800 (PST)
X-Received: by 2002:a05:7301:6184:10b0:386:a9d3:6ce8 with SMTP id 5a478bee46e88-386a9d36dafmr28134531eec.7.1796139164262;
        Tue, 01 Dec 2026 07:32:44 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:43 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:37 +0530
Subject: [PATCH v5 07/21] arm64: dts: qcom: sm8150: Add GEM_NOC
 interconnect for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-7-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1167;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=w77IgbTiw6OORp2Ed9Lik8l7Q71GzmoIkItp1EOPtYg=;
 b=mabNM39gMjwO+6O7SWSsSg14Hi3Ek+c8heD7y/+7UMCoLe0rmj54Gd0CrK700fEw/3Jepojvx
 fiGw8RCoBGBCwjPPO9thJFhQR8NuMk6hnaRXk7g+JF6G9/gu+xDIRJ0
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXz+ZJdJYQKV4s
 MCRTHVn7iF5rLRilogAfcfS8iVNIDrbdz48j0Nd/3UyoKb05bkUhksZeCUDkFNG8Uz118NrEM3Z
 AJTPJ2nvg3pJ6KCy+x5P/ir3ioawOdlLxUOA1B87TivZaZY7ORjU82fSD/YVgECLFC9mB1l+yOJ
 rMJ+glqEDyVkIv6OEKMX0REvvJ5hmO30oI0S+IaZVHhc30pmcGEEaI53I6dQH4sAgsPqbe1AdK+
 J9+gWDbNBx68E4Oa19TMRWmCKvDJUlJefcXSAybV6A6BLrWhHCUXSNQAUEn/Y48UpmkT4wNPpw2
 6nV8av/2rreYZxUzOitwXDZ0G34iKgfNewBNUebGk+s4mR34+0VSRrnViYt5xq8EeQggOKmUCCS
 dcae6Px0QdiJVzUonNK71TyT8QRaQxvw0qZRWtXUuqgtPZtVczNrZhCejc7VUqacBH4lr+3Te4L
 QM1TWqRQvOPrv5jZ+uQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX78Z4JcLtRBYI
 pNMg0X7VG/8FDPf+I9suw0OBtb/x4HVt0/7rkBcBt1mZsNY34MjS95/5T758pfzlh1TuKZi2jjB
 p9EXjkVEQu45XEAvvbm5ivvVghR7trI=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ee89e cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=2mEde68aHbpXMYUSS8oA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: 8eWIo7XhsU0OcqnA1IhWSAF480PgxBcH
X-Proofpoint-GUID: 8eWIo7XhsU0OcqnA1IhWSAF480PgxBcH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SM8150 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
index b9846b424a93..4b2ff316db72 100644
--- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
@@ -2396,6 +2396,8 @@ adreno_smmu: iommu@2ca0000 {
 			clock-names = "ahb", "bus", "iface";
 
 			power-domains = <&gpucc GPU_CX_GDSC>;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		tlmm: pinctrl@3100000 {

-- 
2.34.1

