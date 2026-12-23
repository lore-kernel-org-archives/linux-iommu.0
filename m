Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985066;
	b=eJz3Qp92gZtFY91eJa7hcOAsOomcBOJGKdjGuf53lCbf4w+bpcmKfQjsONBXLfb3x123
	 VB1uQSIjVClPLHVSPWL65Vd2YwRogdfd6dkaS/BdjJs9R1AjnkeN3DfBCRLIcs7lvdCxw
	 osiYJbzBbUq9ylZadSEBFs8J+8yPEAISHCBEhvMgjr00udgzOMDahenf2PYdvoxvzhdF5
	 Haxpo02oB9nz4aXFJKy1D9De7t7POi771dmwgQ7U1rknxX6oKVD9BH6lmGXr98Qyjnv4C
	 NI0UsXIljGQDUtjuDkkmKh0r6Qjlgr77n28K4Di3PkKZIOI7tFlm3uZ2eJ5JXNdLZhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/88ucOxvRqtrO8lVVhyXojBYM5BWO3tqoK26ja1UxT0=;
	b=Y0YjJ5aKJbcFqBapdi0Hjs5pxjyTOuRyQwzhlC+ZOQSbGOowMJb46eJvLGqxy5mZ/AAv
	 TCLUJg9yDKpEP6TRo10K8wkwxKp3iinfPRFrh+ps74d9ta16aYkSIgt6JMshl+zgj2rbz
	 AL3w4HvZfovxiqh+xoSgT+dsIEhOsh9FwsVMkYCG7RDApzSHIMurf6TVKrxaKEIhfOEhf
	 gO4/oFs4grm66BR6/WindJBNMG1AO7IZe6+d/ls6nnYExo5t20S6x80PipUIge26xhimg
	 0hLyHk9aW/WxnTUzFADzgEFJnbu7JcVxXIYEZbVC2FLWSxI8bozhmOBJF1Yj8uO0SGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SELKVjjy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="MSq/aQyh";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00BE606A333
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A00BE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SELKVjjy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSq/aQyh
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaJs0666124
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/88ucOxvRqtrO8lVVhyXojBYM5BWO3tqoK26ja1UxT0=; b=SELKVjjyGt8Q/wbL
	Z8dtIeFQm9/u4ne8hrPmAJWVZfpZyIdRn9atILUaRGKDpK/voP7dhsDhqFTU4yKq
	jjf682pg5TYer602jm7b7wW01ZTUV8Ah1cXteEwiXZy4HIz+X3Soun+u+v1KCIck
	x70QmC2x8R4arLMe9Pis1/Sam3wBO+9cBrNczdinCJkkRqKaLEmYVxRdPfpB2QGr
	ej/3Xv7KivsJ8WuhTFSvx4HBVBrjG8Ntm32uKnlJbv4fV+CASlBRt6QwuNX7jJ52
	mLZrXlgXWuqvgz92JUFT4LzkjODku6mYBMeFNAdBcY6Z7p9ys8AI2PsmNSkRPahD
	4CtNIQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww2rct-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:44 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95446817e16so269024585a.0
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985064; x=1798589864; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/88ucOxvRqtrO8lVVhyXojBYM5BWO3tqoK26ja1UxT0=;
        b=MSq/aQyhNt8/LUTPKzbrKaMW9Y1yGdChhCD2yhlWSbXRR9NaPkUFetR+Qq5Rsqojr8
         S7jamAN8i+SLBQF4Z3kJq1ir2nF4ZYEFowvbTEpStQdK98Gcf6QFwkc7/PmYDwRQ+5ko
         meiwjuuj90WET7+mUCAoKORLRAnSaAa22GnEc/cjDdnsKNyJcnPZnnKDXWHrV3dF45ko
         2cOL1aawxysB1Qaj8pzNsThu3Cagh4bJmc6WTz6TehimhrSFHpSUBdv4DshFPzggLGQ1
         U+Zc7Sv27QhcAQBB5wWWBEG5AZGsrubonPC6aGb9PWXyf+CKN0y00fmSr0Ynf/QQsA8A
         f9Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985064; x=1798589864;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/88ucOxvRqtrO8lVVhyXojBYM5BWO3tqoK26ja1UxT0=;
        b=RQbA15GKfZmHdNUV95c4Ahlp1t39NvRwi9JCQ21+Dr1wrItp11Du/s5eK5WqxIbJx+
         GJk0JD11h1fsN23e0RO6InR5RSulqaBK3yhAD1mDrCPCE1s3zkClxilK2RdBHHkX7mgX
         PJtFwIbUmreoXfx3uwnAlVoOlqIti1ZXYMOJmszs1uobpwaPuMawN6EJBWoJyldSJwrF
         u84cEQemWx/m7Lxq+8W7sQZJ9VWXaKvx/kX+JDz3BKTWUWwE7MoP+riREqL6hPUGM3HS
         PA+bMK2xRHODuwvju5QytqRA1J8BD89I0vrvxQ+DCvRXLlCVbEg88i2lAXhZ1eq2Lk2i
         C50A==
X-Gm-Message-State: AB4q+uHhFILwwaY9hu8ZnMZ9StlJyrCJJroI3KiuePXyHXbilk/1PKzy
	cFvYBUuBS/BrDwjMAi19W2AtD5g6Ah+klTmavwKW7+bujL4zTtwmO45n6UJBnXpGAr7v06yVVP3
	Fg6qlYXIDMz2IO3FHv/CB/i3H0VltuIpeX1uIX9bdCx1ZT7gehJrGFeV5Lg==
X-Gm-Gg: AZFdTZdG33NpzQqU1tZ106JSgdCTIuZG4PSdXMtY3bLEQdDgKMIrdlFfbGTFB3CHh30
	wFguGTcLRbXUagF6884Jp2R8QvAD2YUqGLKIEbsAcx7joJUenzHXlXh+FCpTSMJCoRgjr/erzWl
	GRR+C8hXuzW+B0hFso4J5ft2lnLbccKkNbQxhBLx59XTShZ0un4JAm4P7t/hsawT918EOA0/6bC
	cnLImPkgQ3pfq3gXPH7EYwnw5/i6FLDTwv0G6K1M88+T6jqe7cxiO3fJCv323ou9KhiVqopVDyN
	wRFPSwUq1uMRvLijwgOW/z50EaqbE0j5HTCn4nRLU8xy9dtoXcX0U967j1++bpKAEXidkHWIqc6
	gWEfadKBLtydVoIxTSpsINWRLMj3hkth/XaLX79Pj/8Qeba7y7ksu74hLndPk8Wxd5wabwZ3eT7
	j7JLdpdTPtXzmfSQxy3OLN3QZqbKpMAZ1h1vPRz7tSq29s2TI86/+4yRuL5G92PbyYhWF1js2d
X-Received: by 2002:a05:620a:198b:b0:94c:4b89:2e5b with SMTP id af79cd13be357-9562c002d8bmr692440385a.56.1797985064046;
        Tue, 22 Dec 2026 16:17:44 -0800 (PST)
X-Received: by 2002:a05:620a:198b:b0:94c:4b89:2e5b with SMTP id af79cd13be357-9562c002d8bmr692433785a.56.1797985063564;
        Tue, 22 Dec 2026 16:17:43 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:00 +0200
Subject: [PATCH v3 06/19] iommu/qcom: keep the driver data until the
 context banks are removed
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-6-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1276;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=CQqwn9Cyn/QEJQkDiJICVrXeiyXgT5VKyZE4oNUJoNU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL/9uyZ3LJP0yP1hCYhjpZ9zkIlDP5sRAmBj
 Tqx1N3Q8oqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS/wAKCRCLPIo+Aiko
 1SEzB/9Pranr9bZuFaph3AcM0gLqmAjTV/h09AhSBbuLg+2NSHJ10vB5v2/W6BtR2yXWROHuKza
 O49lM5rkDRr5JYJVsgi3kStQM6kC4Ems0/FXwJ9dEQYkB5QroU/FTKKjiHcJETNjfKjUUi8nzRA
 1c/chhshjh1v7w9vwc5yCC1+PwtL6XYwEpf41q6yqqY9FugyOMBqZmXujxHHS4trNysHdgYNMl9
 ROn2odeK0a0r5xxr89OJ3MrhMCuzOq3T0OyvGvOFjnvvloLyNE/PG0jbI8kE5gIg77/p+ppDKHt
 ojr4KUZPn3r8xcCI6sC8D5wBozRFCBxNTcdY79lM7QuYmP2L
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b1328 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=6ZCeNK5MqKdK-BKm:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ikV5Ti71GcHY-YUSzksA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: Jv_b8FtvKzaDNSMSUcv5vROFl9Z3NJXq
X-Proofpoint-ORIG-GUID: Jv_b8FtvKzaDNSMSUcv5vROFl9Z3NJXq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX2Q/BSC2SEDm4
 8JhrXky+rZCWp9xCXNAlKu4zJ/AywwfqvnpqvautHe2JagWFjiFHDOpFOhbtxibVgl+2yXCXHDM
 CPyE5ZCTdtAgPjhsMM3tRB7Ci98I2Bw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXxT1exYvqemaC
 pHn1GUyoUNS3Jx0gb0DZqgoLE7tcOYUsbm5NonNbTrE7rVkc6HrBIusVPkhyDwunHRuhtsSxXKp
 cML8ZsTrifKjxZh+LIphmmmaDkX0TNNBdpJMqIv8k3RyYjgb3e4C3YZNVZgAsPuX4k+Lx0d1JT/
 wgwzzMayfxD4CxSPIqjFbTcY0qT2g2C2OWvkE6ktzFNFYe2lOjFc0cUxDYIRFCtzM9lIrtsD7Cs
 ag4ClK7Qd9I3/4Xq3N4p9QpG7D8MU9BN9UG1hrj/KVDugOTFwqgnSzSj14dt8sXC6I6AV79J8p7
 TXzfzKTwqHHZ+IO/9fuKzLS56QK2bogaLF95Nm78Mn9vjA7TmR2t77SFgZZafIWivX6aS+fv26U
 qTm2m47soAuTuwev6RiDisAFiHkCigJB8kl6amroGiaou1UNiOqYxHsYeMCJoVc1WZ9vmoZTZ3d
 bSBPj1p4IsZtrEj6edw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

Unbinding the IOMMU oopses in qcom_iommu_ctx_remove(): the context bank
devices are children populated with devm_of_platform_populate(), so they
are only removed by devres after qcom_iommu_device_remove() has already
cleared the parent's driver data, and ctx_remove dereferences the NULL
it gets from dev_get_drvdata(pdev->dev.parent).

Drop the explicit platform_set_drvdata(pdev, NULL). The driver core
clears the driver data itself, after releasing the devres resources.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 2277ab8263fa..26a8a94c64b0 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -936,7 +936,6 @@ static void qcom_iommu_device_remove(struct platform_device *pdev)
 	struct qcom_iommu_dev *qcom_iommu = platform_get_drvdata(pdev);
 
 	pm_runtime_force_suspend(&pdev->dev);
-	platform_set_drvdata(pdev, NULL);
 	iommu_device_sysfs_remove(&qcom_iommu->iommu);
 	iommu_device_unregister(&qcom_iommu->iommu);
 }

-- 
2.47.3

