Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139224;
	b=FkX9vEBm6d73DYZb0sJG3gqndgXmtFHudTZHemhXmZXe/bj+VbLYeuywj2KL3KXyX2mk
	 EMXD5n+SdmA9lr9Jg/SNS/V9ZvZpJCE1LSSdOO/SGvN3QnuVIOSH4ySQ9QMUDLkp/qXma
	 I9g1Qjq0o+7VXsVVEnNIWS6Y79yuzPi6RKKxeNfYR8kjFksyIw7mbu5xnu+maLtwKOyOU
	 Qh+hqJprGGU59bdOIgDrtmMdAbCEow6q0oxUg9wcte7SVxxfrHOlCrbUXxskL8LYoUAht
	 1zPrrZGFEqfGrbuaz3Rl5lcaDVY9kCNEb2ZynxyUog5RXLirDqSHankbNhdxrRAunaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139224;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=;
	b=bh9joz8DMrcJyCi2ufczstetooYgLSmEsYi005DaNibtby24usfGioL5ZEM+gUPXwouq
	 6lJOCfAE2/EDPDv6U6iB7qLbavYFwMjtd0I+6bgGYw8o7Mw16wCOrNkwCJ9ckB1qnJjuH
	 oIE6D3EyHs4U9CQn21tVWhXsI+V0ova+IXKcmAPJHBVUcizhMecnEJQYKJ1yr45LL0UsY
	 PAsvB72KVytwH7VF6y8g+sfakJeXy8RTQJ8oi19g0eTufqWVvTuRQIvsDhDTFiVgh3aMc
	 562n6Xr/9euQcRUHPll5zOiTzJKWYKqIwPPanXK+qL9CApRza2fxRoAqnanW158fpfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Me9wcm7z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1aQEgBs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8278E606A329
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8278E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Me9wcm7z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1aQEgBs
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6ntX1575228
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:33:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=; b=Me9wcm7zzAFMbV+D
	NRIVpfVx24FEzn9X9Z9VTGXnGG1hZwWm747fqhYwsf6yIiyFmc9z9JDujwSx7fcb
	KwraPvMyZSseNLOX0Qd+Pd69pX9xLncIBr+ZsY/bbrmCg+TbBM0Ocv9SZIeEbRxC
	j+323Zk0tvB5cRd8N/m4sghwD306ylDT0JCJjZ7O+NeYYT7sKqJPBUPkg1+nrFlh
	xpo4WXvv+B3MfmnZiquROvTepcfUj96KjBhsa/tKFy2u51cZBGh0bOlJ1cqAg9jA
	J0pSn92qZ4YmVEY9+wOoMpUcynMdTWKpzBUvyz2ZjCDQeyC2ziyK5SZVC1Lqz8ad
	zpo6sw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa224a4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:33:42 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so11470143eec.0
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139221; x=1796744021; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=;
        b=Y1aQEgBs6EGpZbdVIY/sEfNrPiG9pWCLPNMiUgkPq9laSz6WU6K1o2BAzZ9p8/IDd3
         473lgLXMqUQ3ERGI9ROd+qlDrxJyFeUPYvifTlzx7Lv/JE/oI8qhjCHPIo1Rjs9SCOcK
         Ar2/2EPnbU+VIVi120Dh077J7NyrP+5dSiLXUDws7zBDNnpsbygbeTz9GMK2l4gT6AHU
         hbzhdpvUSsldNJiRc8ReIVVYFHH1I2n+YPLYr4EGLX1d5Kp9690VHieYHPwPJ2mPfC9y
         xJzbFrsbnzmSYp9IJaYkhfwaRUpXIwoz6fc3T5NzqFGp9K+ahe3UFXRSX5H2RdzLW9Bj
         aPnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139221; x=1796744021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=;
        b=jXzK9BvsAHuuclts5ACMjZS0LQ0wln3MQmZR9FywijKZDYibbLEFGjfBsVY1kfQ/x6
         42gfYmpXJfT/FjMV5TndTWOC5K9uWPiYqcgQKHao4wbvmNhAhmrhdzT+VQVecdxMM9b8
         D/kra/9nwQo58OFf+WZUH6r11d8SwwPoaLx8EHewqtj8DDimaCYhVOHT2MnHIX2sEQJU
         tvZYz3t1AIBhQyHtHcUWuE9xs6CK2lFErE6rt9GYknc3YKJ/d9WqVeJwpEm5tfTlpuM9
         UpgGK47pClws5XdtwBNO2v1EkTYkAASWNk8AS1QwI8vB97/9RjhlddcYA9vf/XOV4Tgy
         RyMA==
X-Forwarded-Encrypted: i=1; AL+hErGRhGYXlhS3uw1wTfjtJRHkfml37InwaHPTdgITibOxKvwa3mL6TKU7ulnX4c1bjM395sUiVA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8g54LUqEsfFbG+HMQ45ItqlG56W3tbCoFdrlq7/nj0liVANU2n
	C1dNRNujwmI+Ryu9RbXEykhslNIokjhlQfanV6n1hUD1XLrQ5X5Hm0Jzt5mifP3BdJ16PHNjwOZ
	D0VXQrNIm4AO/6J4TrcdPCM8R7mShxVpiR3dr31df9gCCdZ83vmQhGjWiAx44QVRICg==
X-Gm-Gg: AZFdTZdlqsBhRVJXXoyRVPzb3mROMYlWBcNwoKqbD/PiYq5aJumAxd5m5GvGdc4sVxz
	vT3Y0L+74NwOKcyeGOH3ZsO8/R7eAJGk5FBsQzwRsrXHS68ygPTeDHlEjXXIx7FfsBgwC4W7y/l
	cy7P3xYamlSU38gQ6SCh3pQPyvu4wzXdDV88aUJla94I9xi+YNAynBkXT0z8GPnJ00iAISogYb/
	BN02U3pnJ0Ho43YkBP+iN290jXT51bqL2kzYo+Q5L6SL3btn1XB9VGvdNpUGr+NHuMVO2lcjT06
	mKKYOap5QTk98xf8ezWJn8hlBfiw4dkHihRgsgx7K7dtYrHJE7Sb/GsACdK3mHsH7GufF/ghgH8
	ZCSdM2cCs10tvKIJGNTb3Ap+/Xsi/S2/PIT4cP3RypZ6w+Lx6nh5CJ4s3crWAnuLxcvGxT6w5Vi
	nSUwqf
X-Received: by 2002:a05:7301:6083:b0:386:a01f:a36b with SMTP id 5a478bee46e88-386a01fa8d8mr46616289eec.35.1796139221143;
        Tue, 01 Dec 2026 07:33:41 -0800 (PST)
X-Received: by 2002:a05:7301:6083:b0:386:a01f:a36b with SMTP id 5a478bee46e88-386a01fa8d8mr46616174eec.35.1796139219531;
        Tue, 01 Dec 2026 07:33:39 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:39 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:45 +0530
Subject: [PATCH v5 15/21] arm64: dts: qcom: hamoa: Add GEM_NOC interconnect
 for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-15-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1163;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=VIQW3PJe2+yQkwjAtWtzgm0NEMFUtYJKB2rrTARAoPs=;
 b=8V7hK21Hlp3R6cC4eM/AD8Z5r143tPJSPoht0U5BzCnAUAsYxqL+296H7JvjK1BzKByzS1nKu
 toeGIyr23HUBEhJv/D4XxxmbIG4kJj1ypJQI1P6Z7NGjEwMsewz0PXd
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0ee8d6 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=WAcSZy-hVgrt5OVmuNwA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: 91bAHc3vVZpaGZXjArKeViDSk52SXMQp
X-Proofpoint-ORIG-GUID: 91bAHc3vVZpaGZXjArKeViDSk52SXMQp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX7vCUXhgKK43k
 3/9zTLDG+/bdgOJoizO34LKXuKG1Q+YsaSBrWIYV9pJ2ehw4cbLapGsUwATS5LSsacb5fZMGkvH
 s82mL6haaANyMy0dm0zX6JNQq3o7Xzw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX1PnFsbWpLCEk
 gmGRKYfKZQuoHo2s3KfTFroz6YQ4dPxFAVLjL9V29tQjRMTAkm1y/7uHFQImfzDQyYU5AArD7Fj
 95GsyAiPZTVM+wm5EL4q1UY3bOGK8DXq8tO0+Phq6I/TlE7Hxmz+qDtCGuUCU6DZw7YKcZLmkOh
 U7Zcc+uJggw1DjNifrLAkQr6AYToteFGqXm73XKSvyUiDsm2o7/1PgFICNeB8wWMD/oLa/Xq7Hn
 Wx/dAOnrw59kGs3tzFAn3gYMX3jZicd4DThTjTf92Uir+7OEPu0mTNAtMLlSilxQ+tRThriCIc4
 AEF10n8kRKLCE7Ac7gn3tTV0AvIdERm5iEpk+Mk9Kg0YncrQA0CBu/wo1jxaxjfShf1SCTp4etP
 oqhKrqWOxdgDR08CKWNLg/pkI0/z+WW23kPoqqLQi1mjsW3l3XwgrAKGLsIoEPwa/+RkJ0nFDQ8
 jdHf4bGAdOGIQYdN3zg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On X1E80100 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 443c1a5c212d..f5b720d73a4e 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -4289,6 +4289,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		gem_noc: interconnect@26400000 {

-- 
2.34.1

