Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815118;
	b=PIMwfyS/+Xvl17uPiwcYZn62+IABgQZonjxm8jufzf89iz8We6Wru8ibcf5qZhJX/wbK
	 glwkqIB4QLomzMaV4BkVkNNpOIHl4a6iKz18jJC5gwSZc4n8wTHF2EPCsHmzpRu1xdDf/
	 2t6ZiyAjDpkXSi56xYZQ3J8rPIOyCixna/G1vM9XZ07+gac/4EKZWTTHZ/wLrHK/0LWN1
	 Jym8OFaO3lC9SsfYta2eqEDoO1f/nLLYyx4ZFe/3Y6lCOf6qzrWTy7V+OEEXmUf5VWIRg
	 tc3LIWquBLHpPOy6Y73k57oIohpUDRF+EoKih99CAbi46uWugWQ5RaNkf83FqFiYxqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQlI9TP1+7Q=;
	b=e8YoI+x6k4i4frjY++GTJQLLzs89nBezLbvZmSh361WMuUnbWW2XtHHCew9yL51HruJK
	 uyqkbHeLJMmZK0dYVtzujr+F/0AEhOY0Skt0C4PTmj8JdE04uqnuYI9dJSPjCJAZ5E96I
	 RL+uKE7ZK1EZjegRPVabua3zWNzpyyogWTC0XuCO+48wmBd619Yl9t5dnfpyIZGbLq6+B
	 JZfzF0QXpz8xv9actzZRCN7Ov5gTkks7nm9CeEIi8Nhfsk689uYq9CbaHgu5WTAM0gpwn
	 G5CjzLzATEBodFRZFFuQ7vicPQuahBo8wsdMNaXlP7kRZvpdnOi1DqLA9rTy7natCew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ImS0hR7j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Br8OTmnZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38C5606A336
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 11:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B38C5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ImS0hR7j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Br8OTmnZ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AT0L91499827
	for <iommu@lists.linux.dev>; Wed, 9 Dec 2026 11:18:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQl
	I9TP1+7Q=; b=ImS0hR7j3NhBDdlDJvWkfHWtX0rirBEx6SSVWjLOt0tt3jRYypQ
	GLCtTLglddHHEBpeTndBJ0khzT4yLTpFg4AV3f6nU1RzIKN+w64S9b0uVlK+PjMz
	vy2CHnhPlYbK/9hxr++nTaPccyBmxgS6mV9650hZDeaCs95C7qMsZPX8N4qcSji+
	fQeTlBuJgEmCfpP4IXeSfYFUZtlYqgxltdxp9EfCBQ5vvokaDvWwY6GpyNH7x6ne
	SG0HQWBARqbwuD7Be/UAPq84Ab2s8KovAEsRfXSmN5WqlW77ejTFygvtxrotYZjy
	XjB6E1hJKI1UrlvV1db+mAbKPuG6DKVmINg==
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1ba0w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 09 Dec 2026 11:18:36 +0000 (GMT)
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4ab90cdf747so2286146fac.1
        for <iommu@lists.linux.dev>; Wed, 09 Dec 2026 03:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815116; x=1797419916; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQlI9TP1+7Q=;
        b=Br8OTmnZy2NMZT82m3w0vXuss81NcufJMKMT0eYYEnCYiozL9BTMEUDPoyMqXoI5/I
         O0S9ZSd45PlHGL/zn3edr9XQMfc146w9avJhK/bbKhwGmFJjqF/uzSyvTZHwOb0+SMMf
         ZBtgPfNurwd+0Xxx8V1iFZaMFd3/su5T/AhDHd3wcPLnrIQioVsBVd3sIT0USwpH5L76
         HUa5w+BTS8TTNASpQtLXu1sjwFt1M7xFfhvosO3s/NWbt63/rjNGedAXs1XtQncqARHv
         ulygvUAiIhGBDAIY3jI/qn5hyiEowS6cIzqNoSGhEebE9Xz4yX2zQymkLJOkcWSeT3+a
         sL8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815116; x=1797419916;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQlI9TP1+7Q=;
        b=PiJcVnpzUpqFltA6zo5j2//qUMI1FOVbpzDLxtRAnt3NwI/SjG+XCIa+ofuuYaDEi8
         KheVtH7dYD6sNSbwLK5yu1/5yIG1d5rF98lkxjjEzB7IBiTK0lvx7VYNUkcKu/TvTWLl
         s2XghIhzkK6MNzoeelKhqnQ1AnSzmlsrNHF1dwYUqXuz+FVkxX9yRBTawiU9sgb5CrGm
         sjJG9ZdqRez7y67UT0spzya+6RAK0zX34xPNgMyBc9sS3Gczl+lzHQYhchybj/hvetZl
         AKjXZUBn0v+/zbSNAQH7BVBtyVv1+bJEDjmM/SCud1lVr0IOoqM519KAFFyCpygjKz6g
         VHvA==
X-Forwarded-Encrypted: i=1; AL+hErEKdAPqp3xlFdxQ02bxyIGC2tS71oXZ31XmECJjRngybfPJ0gZf8eHu58CEcmNzZt8Ox9mRDQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+Co9e8m5xKbg/3zs2phxKzrFS/x4Zx9pFyRkIWta1L7GAwVvRq
	3nIICBkiB6NlD1Qn3UkCMbnsopeE2O3lHUxFt/fT0Ziw1lKCjEvu5SvOb+FOo3qjYYIeK/WbhX3
	RCk1EAnwLRZkwDnbgP2LnvL1xuzQleyeTJTH2ctYpNcfrn8yw6VzM9ZquSw==
X-Gm-Gg: AZFdTZeQI9Qpjovvv4R8sRp8SaD223wyKu/6jOIBxzNaoOB8OpKErfxmWlDXPVMYpV4
	p3pYjyRn7fXsW15Pjx7OG64yN08SMwZ7TcA+xMxl2avrOZk3Siwx56DXzwx3Hofswl44lEwSTJr
	jxQ3k6YufJXTVTUIDiQULqAfogUPelKWlcAgkXWa5PDZxiEsFz/36G+CkyTI53RWhIegZTwaazi
	zyTEp4MZw71UQzwAUqoJOExDo3L8Z4uouXmJnUXqAMz1zZsxXnAgO5lenKd4ROakEUAaMDvm53m
	rMHu4HDR7NKjs6V/HxBLogPun78XSl3Jj7GDpYRJVCLJxoV6Cv/ahUyvDvyUOMo3BrZh/ogotC5
	/sAmn+szN9PBQEQLcXaoVPS+X4cApzHC03xJlwSMZnP2xaiwUPEh/f1bkbT6Iflm+GzCRA94QPq
	s+YCnlw/PmNEYy0/A6piu2GpXouBJYMGBSc9HHlg==
X-Received: by 2002:a05:6808:199f:b0:4f1:5068:b93b with SMTP id 5614622812f47-57f7ade736dmr4309203b6e.14.1796815115908;
        Wed, 09 Dec 2026 03:18:35 -0800 (PST)
X-Received: by 2002:a05:6808:199f:b0:4f1:5068:b93b with SMTP id 5614622812f47-57f7ade736dmr4309180b6e.14.1796815115462;
        Wed, 09 Dec 2026 03:18:35 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f96097180sm1368324b6e.13.2026.12.09.03.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:18:35 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: thierry.reding@kernel.org, will@kernel.org, joro@8bytes.org,
        robin.clark@oss.qualcomm.com, konrad.dybcio@oss.qualcomm.com,
        dmitry.baryshkov@oss.qualcomm.com
Cc: vdumpa@nvidia.com, robin.murphy@arm.com, m.szyprowski@samsung.com,
        sibi.sankar@oss.qualcomm.com, linux-tegra@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] iommu/arm-smmu: Zero the extended implementation structure
Date: Wed,  9 Dec 2026 03:18:24 -0800
Message-Id: <20261209111824.3059787-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: buuVRmDVrQRzS-n4oWTRZ-AClSanN7wd
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b19390c cx=c_pps
 a=zPxD6eHSjdtQ/OcAcrOFGw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=MvQxESXISQyttu3FnhAA:9 a=y8BKWJGFn5sdPF1Y92-H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX6GFxj2CZPJm6
 8MPSVL5kFmeVJl8VsqlYjRkCJjeSTTXqtLxxSHo1MrYs3ct8t6dqH6lYXfFzZsYvNs8DAPcxNnR
 yQKbrrtdPwM8ugSeh17CBLS5cbC2YK2ZRsU29DY1dvZNDJJ+IuBVOOFDm+sudkFSHl2xZOHrRFI
 9JvjjJgOVqx9JiUqQSAIL8SisgOQxla5vQM3qHS+4lX0KzRuRTp4rdg0a4j2d/YR6v4EZMZRP0I
 1c3YziUMaknTQSXduVQGjq8GRVwXeT0iPJoS1VEUtkaEB5xEY1jGoJwlOYQ6/8ceRCr5PCr3f7l
 yuqWHbvKTH4SucnU1G6z6dtJ560gxscM7wALbqWd9O8tEJ8d8ItZBqoCYPM/o2QtK7GIpl1KjcS
 kStiAOxheULf3kfallp4e7hDsZkKzwysd1wZ3IF8HeMgkQm/qYjDvajXOY1yeEpKRlFXXrDw3ZI
 rHUaCtkttlUWVvXrYEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfXxvzsihqeTSXx
 xPGfnFqanp/FoMpGv8ujyQTO0ZMdDkQVdX/5xxomAGF1IbzWDaiZYbHQTaot41OYA8lq6vQ9nd5
 fASGwMYW758hOnJfMZXb01Ms7nVsSns=
X-Proofpoint-GUID: buuVRmDVrQRzS-n4oWTRZ-AClSanN7wd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090041

arm_smmu_impl_init() implementations grow the arm_smmu_device that the
core driver allocated with devm_kzalloc() into a larger private
structure with devm_krealloc(dev, smmu, sizeof(*priv), GFP_KERNEL).
krealloc() semantics only preserve the old contents, the added bytes
are not cleared unless __GFP_ZERO is passed.

For the Qualcomm implementation this leaves bypass_quirk, bypass_cbndx
and stall_enabled uninitialised. bypass_quirk is only ever set, never
cleared, so stale slab contents can enable the S2CR bypass quirk on a
SoC that doesn't need it and rewrite every bypass/fault S2CR entry.
Garbage in stall_enabled can set CFCFG on arbitrary context banks.
Whether it triggers depends on the slab contents and size class slack,
and init_on_alloc=1 hides it.

Pass __GFP_ZERO so the new part of the structure starts zeroed. Do the
same for the NVIDIA implementation, which follows the same pattern.

Fixes: af9da91493e5 ("iommu/arm-smmu: Use new devm_krealloc()")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c | 3 ++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c   | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c b/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c
index 2fce4f6d4e1b..818807e46cf1 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c
@@ -310,7 +310,8 @@ struct arm_smmu_device *nvidia_smmu_impl_init(struct arm_smmu_device *smmu)
 	struct platform_device *pdev = to_platform_device(dev);
 	unsigned int i;
 
-	nvidia_smmu = devm_krealloc(dev, smmu, sizeof(*nvidia_smmu), GFP_KERNEL);
+	nvidia_smmu = devm_krealloc(dev, smmu, sizeof(*nvidia_smmu),
+				    GFP_KERNEL | __GFP_ZERO);
 	if (!nvidia_smmu)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 795e8ec7e8fa..a369d0a1578a 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -685,7 +685,8 @@ static struct arm_smmu_device *qcom_smmu_create(struct arm_smmu_device *smmu,
 		return ERR_PTR(dev_err_probe(smmu->dev, -EPROBE_DEFER,
 			"qcom_scm not ready\n"));
 
-	qsmmu = devm_krealloc(smmu->dev, smmu, sizeof(*qsmmu), GFP_KERNEL);
+	qsmmu = devm_krealloc(smmu->dev, smmu, sizeof(*qsmmu),
+			      GFP_KERNEL | __GFP_ZERO);
 	if (!qsmmu)
 		return ERR_PTR(-ENOMEM);
 
-- 
2.34.1

