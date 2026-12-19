Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680958;
	b=IGpH0SARAeFWEXnwSkktBQ4pdzfh3wrrRMjHCItXOQUvVPwf140PQQRg7Sfpp5dMneE+
	 SW4oPNF4gUI37QMrFbgIWtj2UfD+5+LgEGZQe9SqftwBfAxx/I9QehkVEo0mh1ycJUKgC
	 +NqyGe8CFPWCYTaoryXqz2EsObsaKT7Jb+pwoWVHSEpzomlObkwENKL8GRlQKZLCIHMDR
	 bDFmaODjB4S0sXSGYmnZF/hjrAh2FvzoyLaLHeV3b9E92yWNl7NwIjxvBXGwNwjHeWOos
	 /GvgG5JZqPcX8auqyemowJb0apenCtkKV90sJz3Gst8pQTrgGsVNY0pivyCtamU+vqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680958;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=;
	b=eOJ/YpLEcLRSYFgq5hh7tIeCReXc2k3+zp7wrR3NeNJZCAu9Va/s8SDyRqx8rOYlqGet
	 kN4DNsDyRbo29ZRX+EvtqhQ6fe6KrYIkwmVEWEI0XvAuhi1htm9E1SLYUpaV98kPI3/1A
	 1w/HB0USvmrKATwIExeeq52FEW3y8mEIPi8LS0+Du3ZxT2v7T0vlS5LkAysRtpDqPG7UX
	 emiCuBPBZxMGcKmuA+vGpsCuhB7m7F7YaqSHCI8ux4bNR7XpJCqiBRuTSbucdySntCnpt
	 41SARtD9eu37y03J5t3Np221b48uiRkHaE2mKtVEL1izIRuiGA/ybnIHVdKGVlJiSAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJPodTQk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KDAskhcb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1FCF606A334
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1FCF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJPodTQk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KDAskhcb
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6ufhr776262
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=; b=WJPodTQkmJpuSffr
	tpU5cj5T4/D4UWQpUS/QLOwO+A/irSAr3iuaVJvZiHm5057n5uw5UF4ar+s+xTSV
	QnQZ3tIFRq11EpNE8ZzMoPv2k7/nOQS43yIDutT2IKFO1HhHcvjnwtNuQOdIH3K7
	8agEJrs3vRbJI17SABbar1VfLCnqf9NKy4YF2+OSi7m+OcA63HRzxW6HVbuH6CLn
	bCdZ2Rkcbb/c4ULod7XvHq+iUzE9cHTbPuN7+2LqiqXnE9/1WcqYSIFPXXQrUslj
	yuWGH5alIuz6kmfUu1e9XvhUjliLragjDMgp3WMDTbUq8yw4gefLkMNx86uZDy0D
	PxhGDg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes6ru-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:17 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-946038e22f5so686940885a.0
        for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 03:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680956; x=1798285756; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=;
        b=KDAskhcbOJUuSn00LSE3q5gV8okBUvAn1C1EbBu2ygV5jO7I+oyY19pFALW44Mepmx
         LJbk42BycdAKNKA8u3ECNJGNdpagXP6+ym8CqYXRX/QqCpFfAYjjY25hgSaJwesJHW7s
         IzPuBbYSAcb2xXXztvT3lZh2Gj5yZlPMcrUo+TOOrPaae86PrNfGsEwiVqKFJZ5K2DwT
         +lczHHPKBlnBx6cmZKUlemHucuf58URYBUe3mEY1FkunMjqMQP2bHX1WWs5Oc+G9wqzh
         THekhq61s82n12cCXz6+KTu+td6L3jkf8B3+0pBV1iXzUhOyH1YT3z88YEG0T5r5q+dz
         6/ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680956; x=1798285756;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=;
        b=2W8fROLkut0quH+QxbP3xpbUxYNlWzSpJAzYVqlmYUpAIZeYtgJxLXqTxBC3wRWO5K
         FsqFms3dYeUE4UCNZqbmnd5LDg0MQFeFRij0ve7HcQExAt3rqm01zZKvxOH77DYwpHOD
         twPU4dPCCqTLVZps6D8/HzUokOEJ66UwDRAki/kDjQBdsqnROavA8ZG3eQ7Tak/jTpsC
         7BTgCkfOWYSfHBRSbYpeL8Uce2Lewipv1UcecDNQwv8cbQkk2SalLe4XsVOIgvQGONKn
         2cxw1RLiOBSLJj3C+SiAnRJvMhSDtXOpYa+CxAKyv7d/A8qcg55dY2uOrgL7i+zxRfVj
         MWGg==
X-Gm-Message-State: AB4q+uFvLXdfCnGj+wDBHp2Sfefqnslcslc1GS8V4VT8OOOJlxxX1DN8
	DTWrMyL+XNJu/0oFEyo9/R2PW5nwEHuSS77nOEO02vcRKD9anSIamDPh5PjuOES2FLezgVg9KFV
	8usD5Bj0+PW74zrnjyIvB7347uJqgJtCUcPhD1igG0wA0m8wiFtq/p5znCg==
X-Gm-Gg: AZFdTZdX6wpErIqjnBouwGZokBvWWxJX7NjwB/gwTovuAyocmFnJUu+6rhfwIsqbmyw
	y50EzTuC9EIFS5DNZAknHPR6QNd2G6G/honA4M/pZ2W/vn/4eo7CUcYb8V4uvR2+Db8gyvZfSIL
	Ryg027h45t516ofMH+LqBvAgwEL+IjggIieJjvM9/mEY1LVYmw5z0M202yvAzezUMVW7UuP+zNR
	H4KhPNs/Z7y/moc5gEiSKuDD3MbdPy3qvQjcc7K4A2myVQyVEMBwGo1XMKnawPK9cBFnmUdDdn9
	YogQboFQXHpoYN9iLeCwfWrXGdZKG14PqcAS+tC6xGLVMv5o4jQu//Gb3kH13XUOkuqQuoBOLT9
	ZlFmzsl6s/wxxj8G6HOikjLOvHsk1S2kWzgyR3aPJGOMMJ/lde9NMkYHSC02GplQqA6yomAZ06J
	PHpoUky1cWwoMM9xEmGJtNXeMCOR2TPWkq2G2YJKJcDr9MTCLqC48YMNrv9YSPWPgBACQcPYah
X-Received: by 2002:a05:620a:4d93:b0:94a:d25c:ac3e with SMTP id af79cd13be357-9520c51d4aemr101771885a.83.1797680955995;
        Sat, 19 Dec 2026 03:49:15 -0800 (PST)
X-Received: by 2002:a05:620a:4d93:b0:94a:d25c:ac3e with SMTP id af79cd13be357-9520c51d4aemr101770485a.83.1797680955608;
        Sat, 19 Dec 2026 03:49:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:51 +0200
Subject: [PATCH v2 04/18] iommu/qcom: don't report faults on context banks
 without a domain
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-4-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1247;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=e1fGyEYXsJXlB48pNkCXV5HUbMtthePuVtnFOs9J6+M=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8ogPx86geOZLLJFBV7iUoBNqxi5NuOH+hMv
 Q9JIwNWLTmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKAAKCRCLPIo+Aiko
 1bYvCACeYBx6McyuW1utmlHD0T15KeYJIiyacjzB12cFON7ghsX9JoGVsF9lSDR0kf+4GTkAMuI
 dFmZ/cdgXzupRzCWILMCAl4mM2rzNCxLwmXJnZ2Rzx7YuhjlXEhhfWrhMqTiPiC8sbyChLt3Vo/
 H7pu9MYRDpdeetvhOn1Gnns1qwBcAG9egdJhWZJfe8S0l4Sx9SDWVualnjEr4lm8PKp6b01epkl
 1NuKFBMXJBGoqsxi3+xdk7eVVqGI5m6BevLyGP0xPnwSJRmAnfDllA8XpZCQjBQ4tAX1gH+YTTz
 mgm9qTmKn3tVYMIAyMxruhO0Q1Gif0Nw1lwU6R4w35pxMaZE
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: r_0_18IQCYORff7rFFw6-Y0tRFpgkuyC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX6YU91SzJn8AT
 2ttv9QqED73OqwKS8hiyx+JnVF6GnrP+VEZiJDL8Qf3NtWPc+7Xv9KidGEuOWepl/z/tPQ8E6LG
 DGmFFbSuQrOF8o12ZhJBQZK/O1aiqKkXj07XlqhR7t8Qlmmo/1j5xIsnY7e1nQnks9BQbLC98ft
 bC0wvlsW1f5vh++/DnvzW3Jq/aUpWDJn9sQA/0HkBS+7cARuKx6TgfMEXnerjLmmU5LFD+2ZOb7
 JlKJOBHss7Nl7U5Jl3ApsyOEiE0ecsrib+tGc18uO32vdJzX8sPHdZN5A+dcIjCZ0R8vlpM/en1
 7Rpylj8YJaMwjl2AfBh2GJsVjwndz5Bt3qmvu7g433ql9S8YJVMrx9SKcGBSrQEbeHizC1Aczk7
 B/SbxkPsX8RSCdqaFpbUWUXyv/PzI3CaISblh1ffpXZvZZwnwMOMlVUKxOpCH4VHJctw8GoMQEu
 8px2UzOvIG1AQ7y/l0w==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266f3d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=xmDQi4VeJV1Yj6r8B4kA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: r_0_18IQCYORff7rFFw6-Y0tRFpgkuyC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXzaWqZ+c6aYWE
 HrYBFzyGj57bLWt0GstZpK/+QPGFHJ6RAxjYK6eboCyDAzaKCjCVvVNZHvckIWesBG/pEqDkM4p
 BMVkQ6pJB3b82fZpx61acnowi4sEAMM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

A context bank can raise a fault before any domain has been attached to
it, for example if the bootloader left it enabled. The fault handler
passes ctx->domain to report_iommu_fault() unconditionally, which then
dereferences the NULL domain.

Only report the fault if a domain is attached, log it otherwise.

Fixes: 049541e178d5 ("iommu: qcom: wire up fault handler")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 8e602732d9f1..a54765620d23 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -202,7 +202,8 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	fsynr = iommu_readl(ctx, ARM_SMMU_CB_FSYNR0);
 	iova = iommu_readq(ctx, ARM_SMMU_CB_FAR);
 
-	if (report_iommu_fault(ctx->domain, ctx->dev, iova, 0)) {
+	if (!ctx->domain ||
+	    report_iommu_fault(ctx->domain, ctx->dev, iova, 0)) {
 		dev_err_ratelimited(ctx->dev,
 				    "Unhandled context fault: fsr=0x%x, "
 				    "iova=0x%016llx, fsynr=0x%x, cb=%d\n",

-- 
2.47.3

