Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680978;
	b=IMdYn1vMMCqKdn/FohDh+u0xGoMieEVC8/y9aGxFAujIWbVsT8Zj7LEKmdfPk5FiaJ53
	 JXYopQxSBAoB3L7Yht0e2y7Eux5J6uhrMyXogS5OvjyYJDRDley5ogOzf81jTHwu1oE7a
	 TFV/QaLLGoYvnQCN7QNGiN7CBUWtrtOsmUb9OeNm8/OXd8siOW8eP3yUhsLFe2144StTU
	 o0ROq+Isuef9cP2fq41Ksk5dpLTR6KHTOiJ6jsTb6+i1JHKWDeAs/3Sj9U7TMxiutE1s8
	 mS8KU58P3VAL2LMiH3KIfNOT44APYXjQbpN5H0f26rYaFcDSLsWcL21udoE6zfV+/uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680978;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qcgMPFW+ibDq3+xOl1BRYv9IeQPwmRl8NAJE2c/63yQ=;
	b=F4iEJxgNEGcFhCgy9AGpSglcyLk4YBYiAdPVKR1jkIrtlMDRscHxUavCj0LRPuU/Pddw
	 hVHfA7oy9VMkbG34ibpPFe+GIW3KXq2Ft342XLt5b843oUM7FEODrOs9PONrx0jP1CHRO
	 s1aW/jbqPX/s6GB0jyhxp5zQdmDMa2Lu/3GdKAuwvWjD0MIvhnZwuyfftZ1M/JbuKhOOJ
	 Iti67iIEz3fmc1NTcaftCTWkwbFrIR9i9R+85YW+pz8HE0NF2wNt5oWF3jEx20dvCg905
	 qf/w1AXfjhx3GgjFFT+PwQIiNyddSMB/eIHll3iwqXWMRBbGTppNOw2JgDS+v3qBfDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yw3TZTE6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvGmRocg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E66606A333
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E66606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yw3TZTE6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvGmRocg
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u16g4062032
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qcgMPFW+ibDq3+xOl1BRYv9IeQPwmRl8NAJE2c/63yQ=; b=Yw3TZTE6ITLBDlb0
	iRpBws3I2cux2OnJXbuUdjCq+gnycnGcc485FzfrRvCOG8kyExFj3Ezpj8feXJd1
	+TSukYYDEa1MBVlqm2yaIGPRYguQ87uVi6q4KthueNA+yryEcYSLO9lRg1M1Zk4D
	BBY6zLzbmqlyXX0GZ3eGcM21sBIGDOBr49i+C/Cx9JShK/rOdHgElHWdUolxxJre
	RIoYLX6UxdbQrGbRGoocgG8T+phg7Agp5javIg3LzRem2roV6424Bg1kod2zwZvX
	pwniPJ7Px/dcoVyP7i9+57H7nzhZe2QcqxTBdyFQp3NkI8DrqNZJrrinLYF9irpt
	B48C4g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj540t2u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:36 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9493e89d4f9so483963685a.2
        for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 03:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680976; x=1798285776; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qcgMPFW+ibDq3+xOl1BRYv9IeQPwmRl8NAJE2c/63yQ=;
        b=VvGmRocg98OZ0bEzIV+4Hopra54dlMFSOkShoDkfLaAMy0SXr8Kz0V51w94PyD0qj9
         RGuZF/ulRKIsVfkyx7v/A7hJPn60j0rDMIg9WqXbsGkkqPGUKzOldL6iLJtjIunb+/J/
         ZG1xV9JDSnPQyHYQASRB9z72if5O4VsqXDbobR6D7OUPwHXdYIHaAULBB5x3R2amQltN
         iPPC2ThWFLFr4pS0+HG2d4J4+19g/ZnFvINniZ8SW6JnU8cxrGvdPP4SM5Wnc/KEi03r
         OV4wG7aKKsd3lIFdnIhLIOV/O5/r7Z3oAR5zsN7CS9XrDaYcOx6sYsRPyOCirkFfUEME
         loMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680976; x=1798285776;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qcgMPFW+ibDq3+xOl1BRYv9IeQPwmRl8NAJE2c/63yQ=;
        b=qfGq2twwJZMM6qZQGNXP5w8rjJt1iSxk02xUht7qUg08pmKXPwBLKQuJ2uWBToZQKf
         QBBNw8qa2BS8HpEPTIseLybpVi1C3FUYGeD2AAKJJifmKzg+dV0bfdFirSQT5cxsJ4za
         li/Pe+4xbZZvkeD0QEFxYDsR7/ZyY2l1Jqt6QF5MtJVMtD6y6Gpg3enYVM3S7HKIJRvV
         CKOMY4OIIQ+s00u3NtSNwY136k9txurEtG3o+ikKMtODOyKHOCqy5kQiT8MKgWKEommh
         6Xpi3wGWe6bY2Uvkx23IvaBZAKbJ6r7lpdXMQYky5AO3GBV7CnosGMkD0J0Rw2KvRK+l
         qc2A==
X-Gm-Message-State: AB4q+uF17gh0ouTvA15WK5oVt0nKGWSFozw4IDCBBZFAuIn1tWScNrqw
	Vp8Av/XpV/BKXUVgh60LGIN8gKqgWqtMjjyydJ695WLGAIn65BA5x3Ei2bfXlJUbgkOTvDtTK4T
	6J3AtWjZ3nCdgtZ30p1m19ZZIebtqN6mbQBUXNk0zxIYhUeu+/Cg7/Ag6QA==
X-Gm-Gg: AZFdTZeXlpA6eM3gd1yh+y4CxwOl4ptav6vxl9vgx4TNuC5tEAlnw+LpVraeOQZCAlV
	xowZ0iK8jWIT8I+vc8BqtXixoFCn40cJ4f2qj3f2eO0ikY7KTgWUizVtLajpZCesSsomwmV/xg9
	FYl0qocGR3Gw/OcVUiXk87l412wDoP7p5F6hxe97du2/kSqvXn3Qw8+WfjHz+zVJUoD/0FQYNz1
	X4Z8gYumCMtoUZMczFEDSCnkZBvyEYElK11Mzub40vhVPX8Mzc6i7f8bSzAeY45upgQBQCU7I1z
	BKqTUqRV2abpPiHBHZ4jO/vAJka9bwYpK+c+vP+gcRyqyLgyCji5nWNVSvV6IFvKKMsTLsF4d3Q
	kkWbqgkd+gaOvN0Z6b5EiS12zXgZAZGWdkTb6ZhdfLF3Q41/c4FY2kEQpTglfDBII5HykNlW79U
	fOI5+ouJ/XA6TLqKxVb5ofRu6ywfVcHkPNH8uszYJ0dPdgHA6+aBw3Gwd/DjtXgExRPcySf3+o
X-Received: by 2002:a05:620a:28c7:b0:94c:9c7b:914 with SMTP id af79cd13be357-951dd4c0f95mr255752585a.13.1797680975590;
        Sat, 19 Dec 2026 03:49:35 -0800 (PST)
X-Received: by 2002:a05:620a:28c7:b0:94c:9c7b:914 with SMTP id af79cd13be357-951dd4c0f95mr255749885a.13.1797680975132;
        Sat, 19 Dec 2026 03:49:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:49:00 +0200
Subject: [PATCH v2 13/18] iommu/qcom: allow faulting transactions to
 terminate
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-13-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2237;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=WfwAxu6+2TT5RP+7H/cA1YgGzY+nZqjWrzSNAXXRL/E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8tTyNwNCV/Ra7v0VkptZhU2gz3GHNH3/J3V
 tO0HcuUsbOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLQAKCRCLPIo+Aiko
 1YZRCACkGbFzxxxrzxEWSIR/ZVruSgn+7ySE/l2fccfsdVKxpXdZ4KBCpf4heYD3/lx4vOGDYjZ
 vJocoLn9dfe9Mayx3qybo0eohpo9e8PRYxJKnU6Skh5rHTpHaRsE7QTsOkmOPfcXO3pi8eCbAd1
 J6PnyT/IyV+Qott2Zwl6MhFocXNRNmF1EwA5A3WYs7YynfwXf+QxgoXDtJFCJOvx2efCl3IN3L6
 dJLR47i7qOMaSclxXPpK3uK51o70suecpRq2i2btpzdYDF3dHVswySZSO/wgFxylGMsJMRzhx6g
 mDkJdcy3VITFrDabl9gTBJ+RcGak88dUL4ernEbjxpJNt6+2
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXwUq3lR740NmO
 o8oifnWkovLMEb6mTRrOQ7v1jyy/aPmPhqj9V62A0Tr9nBywdYzmRIaWzeQdF6TSyih5fUbfE1t
 GGeUFPONgFvgfWgLv7b3P2R26Fq55K5h5D6Rsm3/gbVXYSu6BlqC2zalsddoohJeoIVxY/wo1Dz
 P8oWRB+e5/YTb2B+njCS0aiZoNxMBpM/QnXS2QY2wyRZhHNFPT1rJEbtWb0S6m817iuC3T0aHw7
 aqvx5DNr5jv1AfZfmow+YyQC2CXgXQdGkZzeVB3bau2pG122ei2kW14BBfV01ety+d3agkvtSWu
 DvXi0amQ0hAeRvZa42xsAVPYcDkwKFo2Qmwp5SIiM7C6zfCIjfWMRChM2OPskB65UEQtrZHZsqF
 FCy5gOukt6T/6PFM9lQNN7jkd9bLjrWFuxgqXMRO7H71h4ANoMAah3kOsgmSsEt4ZGilQ9dptgL
 bb21JI3Xj5ecar0UxEA==
X-Proofpoint-ORIG-GUID: qJCvTDutCxGo1KPweSGebJprlQZLoKYw
X-Proofpoint-GUID: qJCvTDutCxGo1KPweSGebJprlQZLoKYw
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b266f50 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=HrhGixQSWnQlPW_KxSEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX8McsNrZkpUWp
 ysjN5ReKk9eDr5JFl2XsdFsfXmM/8otiE7DQQrA2w0aFGN66m6a9EWZbaXM0GyW0zuUtgCHyc9a
 Dwbgwpqlh7gcHVEvWsEWPyMRkBHL0Fk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

Context banks are programmed with SCTLR.CFCFG, which selects the stall
model: rather than terminating, a faulting transaction is held pending a
write to CB_RESUME. Held transactions stop the micro-MMU draining, and
anything that waits for the front-end to quiesce - the halt handshake, and
TLBSYNC - waits on exactly that.

Not every instance wants the stall model, and some cannot tolerate it.
Add a per-instance no_stall flag that clears CFCFG so faults terminate
instead. CFRE and CFIE are untouched, so faults are still reported
through the existing interrupt handler; only the stall goes away.
Writing CB_RESUME without a stalled transaction is not allowed, so make
the handler write it only if FSR.SS reports one.

No instance sets the flag yet.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 2b0c53d73d8b..5000899053d3 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -61,6 +61,8 @@ struct qcom_iommu_cfg {
 	bool				 ctx_restore;
 	/* the micro-MMU must be halted while its registers are programmed */
 	bool				 halt;
+	/* faulting transactions must terminate rather than stall */
+	bool				 no_stall;
 };
 
 struct qcom_iommu_dev {
@@ -250,7 +252,8 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	}
 
 	iommu_writel(ctx, ARM_SMMU_CB_FSR, fsr);
-	iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
+	if (fsr & ARM_SMMU_CB_FSR_SS)
+		iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
 
 	ret = IRQ_HANDLED;
 
@@ -412,6 +415,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (qcom_iommu->cfg && qcom_iommu->cfg->no_afe)
 			reg &= ~ARM_SMMU_SCTLR_AFE;
 
+		if (qcom_iommu->cfg && qcom_iommu->cfg->no_stall)
+			reg &= ~ARM_SMMU_SCTLR_CFCFG;
+
 		ctx->sctlr = reg;
 
 		qcom_iommu_program_ctx(qcom_iommu, ctx);

-- 
2.47.3

