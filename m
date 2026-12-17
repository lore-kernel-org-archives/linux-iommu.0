Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536744;
	b=oeJGKoM7rF57uxcZzAL0bUkp56Ig+WfYYY5w93mkVI2qYxCUGs6r7PSyQIbp1aqPCkeK
	 WL3yI27WEiOeoIRRZ6CfqmOzUAKWbP76h/E5jSq+Xu445u8zrU+04lUxWl/mmedk4H8Wf
	 2lPZcdKCaljxEpsxErpumSAkkle3EJV8a5WBSFsLFUVBcipfwxQR3QXaF9+IOQ3L22TRB
	 Fr7XyhyIPWb3p/sMo1aPy3dGUcQuN81H7zAn1axLBYa/JLslZW9PwfBo2updWJtmRgg/t
	 UOEKpcr3zTQVmNDsQZq5ftCLHEeViZ2abY28bV9kOUxtF/ldwwz70AbOK0H2KgPfL1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sl60gaXKf2S/omQ9OeiTibOiGyd2mDTKuPakxf5fkmk=;
	b=1AhZCmXKOZEWtcGPXSnnOqBIuObOCjDXzJLIEeHsVa4gWjNafxlJORh/3mgF0IzGCl1t
	 bZsxXDGNNQTSOwd0/DW+IvzX4P6x+P5c8/8ZecvUeNliWKscKqf3dyAndOoP5zGjwrzfq
	 A5fPR1+Ng9vNqAJTqKUqaM/c4l++wiu/qSy2kbZTP/ufw6XEgsDlGa2rytAcgIcMdjL7r
	 dtI+Fs6hzz9PI73TahYSwYuS8Dttyuco8y9K1vAg1BMzBzd9ckL3Zj8iVTBOx59nZ1CpM
	 AxJAucqSKmchtUu9S6A5uPXeUNmAydwQe9UKefky14qOyYaJZMzU4fh6iPK+oro/6TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O8uO7BiG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YYqLHLUr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FE2606A31D
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90FE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O8uO7BiG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YYqLHLUr
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJb1vB1017856
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:45:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sl60gaXKf2S/omQ9OeiTibOiGyd2mDTKuPakxf5fkmk=; b=O8uO7BiG9garU+UN
	zYWaYl8v7kcwdYFkHX7XfWiaPSWOz/8YCoqDZy46KySe2nEFCGJi0kk9PMuuAAmv
	Qv+6ybnAA75lAwj1NsWThJgbhZTcFMBBLMK6BNUpzbsm7zXdzyGh8igdLm4k+i0K
	bE1qydu0RE7fpxyXRJPJXMEck2RMHWuRU8urycmwo+BA1Xo2EIMC/7wwYQKhI2mt
	8CO3o3Wned+ECTboLw8DQ7KiPyGfs3bqmLJsL2Z8vHnqDKJ3VxpiNDUx3K0JvE4f
	BCB37nB2ZOdxDIS5m/hKFhOrgD1OuJGKUUdI881Ep7gSCl+etc3n1DtlZHgFIGqt
	U96kiw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdceaef0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:45:42 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37beso258866585a.1
        for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 11:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536742; x=1798141542; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sl60gaXKf2S/omQ9OeiTibOiGyd2mDTKuPakxf5fkmk=;
        b=YYqLHLUroIOSRl4AGU8VgvT7zrvdMUzLqEL4o0VlEXCPYNtaq/Phu7SqLpXK852pOn
         iZ7J2xfYzoCRWUjcsE4nSYvH5ZzTglkLv7uY1qulgmfi15db8xFqSXuEjV9LWZHH/Swu
         j4+RwqdmZ/8iTE01Dyc/TD6gj+t3Mxr39T/n1v6UzcUWEg1e5SMLxUvhlhjtlSQ4aNu6
         N+VvLyie2pg9R4bUr3D1XxngQYpGZyU3qCth5pYRtd6p+zeBbUqmr8zdIpGCfXBpS5dI
         kSrzsFe3G2giWrGQuimMUBN1DqSwatg1gB7CqBNHVL0w6d9s0YrXSbhoiBnmU/QaZ1/j
         gmNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536742; x=1798141542;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sl60gaXKf2S/omQ9OeiTibOiGyd2mDTKuPakxf5fkmk=;
        b=MsK+wPQrTKUgpwB1Ah2sRlSoLUH3pmD7/VlYcYAu6enWfCjSDDL2Op45LK9NmxZxEe
         ixwZjvIKbXWVjJmq9pklIq4hLdax3X3d69bRYJfI8dXVpb11xK7bo0gD1kExspQYSfLq
         tNh/c9uM0VN6yBe2JwZdcqyeLE3CS7YDIVIlGjMMIGpeEfS0dnzDTte3Frb4no1PvAzc
         ba+dVowqkBnWT4TXHBnWZadEemXXl9d0Mc4FlEVOXSi/ap4LWmwn1oPghzQTROYnMVZO
         79uoEN8dFKPM1gUV8YQj2srVnAMnVuxR6Wwu/RSjyNd9x7sgHIr+egaumOcyduxk4X1N
         hw8g==
X-Forwarded-Encrypted: i=1; AL+hErFtZ8klMUcKo5bM0B4tuaNLnfpkkiJ6fttj+u4So2Qotex4pGdXpm6vwC9BELV1g8etWuHb9Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uFiuZooNgtPE6Wkiotg6EC6daAAiydGt+qeh1TINRPYZ6L7B0bW
	jSUsRYkq2Qa2EpDHBHc2j1DrtLVSSDapEFw3hT+NnEQVjn0mUug7w/UdHHUR2lOwu9hpaWPBuFT
	X12QZST6T+J//KRginL3U43C+9AW0atgj0otWITp2K47KUZF7KN9AEaCkGA==
X-Gm-Gg: AZFdTZctRDUiG4ndwhU8opRhQoqd0nJoMuixwPCVUR2jBtasOTJHcI2YwvAhuvGdeiF
	t65/rJEUmiOsIXa+4Y9o44C11sBdzrr6heC4u70LxldlBnSgdDJWHkOb/ixGqghfqUO4QXxwUx2
	/R7ievPAIgr4pVkltrvbWH0lHyqtTxaSQvmKobJVcIAfzeg+z3TCeGl8WwWPX2CYpExdsu109eb
	triMouzIUyKLT61SsEGGXfs5+RVkf+5BfiDVGbpLFrIj8tCQgWDa4enqSsTc9WKp8xdxfM3cA06
	v623cGBAsFkfk2VgAcJcO0uV/QNICWrZQXGQxXacd1F+dTyTRWYrmMGuCrHPHGOse7RFO1ItJPS
	7F/KpPl7zC+5+hkDTXGgXAWxSWI2HHyw4zPSDxUpMdHSagNuzy8rxUdEIMFezmGomdzmp2tYl8m
	I4w4DVaRFiZZLJGYiIoZ3UbkNQ+VVxfgPmKkSOvicBwIMyupKme/kM/fh2q/yuMRH9i1kSHzCi
X-Received: by 2002:a05:620a:8009:b0:93f:3120:6c82 with SMTP id af79cd13be357-94f13b339a3mr458742085a.78.1797536741530;
        Thu, 17 Dec 2026 11:45:41 -0800 (PST)
X-Received: by 2002:a05:620a:8009:b0:93f:3120:6c82 with SMTP id af79cd13be357-94f13b339a3mr458736685a.78.1797536740965;
        Thu, 17 Dec 2026 11:45:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:29 +0200
Subject: [PATCH v2 1/5] iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
 SDM845 and SM8150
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
Message-Id: <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7804;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2iZ145wiLeY2TWkYfwhdUfcR9ORCxXdUtUuG6yvZTwo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvdUwc3qN17KhcAHpcNwEjHy1wAoNovrrDYL
 hnJK1vmtjSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73QAKCRCLPIo+Aiko
 1bVDB/wJIqu7u5gZcm3Sq1xAjFrnoecfE1bXNYYfmFLxX4AWTVgqGRViHJf1a00q9iipEer1Rlh
 w7IXx/vogUtc+2e/xEjYueW8oM6Nq/bwiDJwTqcDhXugQmYkeKbhgp/vS8jfEB80g4/pZV73EtD
 8w4SkPfCF07HAaAUV+/1hBDFU5GeQdfqU/ctW5FsVqEec+ImBehO3C7P34bNmbWZlxln2jqoCTC
 51gRtyI68Rq0R8m7lbFxzWdSawWFfKQFSkDTIYGhArTganHQQoid6umqu8IX4wSWcBM37dkiB4W
 6In6ER+wh7y44kXysaDL83hyCs7DrRDwRSa6be32eXEDl3k5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b243be6 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=ZpuclY3ltSY_Chx0AGoA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 99w9r2mUXZOcag_0GLHuuEEJ6vi_EQCz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX93mbxdP6FxqE
 Is0hv4QQ8C7Q0WsvubdsZFnTHaaP3ks2K5XOwOOrRgO79ltQunwfw02sychDDhqjTqX9JPY8B5/
 CXnmlkSVHySlTuKhTbWotjBTn0txba4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfXyoYzPnD6g52v
 86Nycz/JdtrJH9w0q4cZkFudGHIAGuxh9Ec+rMNFRu69VodldBYuvjbHVFP+2RqOgxkJa94UdXg
 fQuqcA+MMmxMP78DS05FNIk+Le6YyeR5T/iVOSMjpSElH9wwUQHL6DNJ3VG8AtvcSCPyhXfE+Pe
 moMtdVz1wbZa4bECYunbB+K7ktu4W5xrDKz+kGxNY1Ypiu5mil+GU2Gl/cSZqnDw5HE9mQxw+OF
 OUGenpsdSWNsYHw4ykOwSoYOlXzNSiWZnEZPOLzyW0gN0PcMj5aLrcp8/fRjjWU+eA+otlkBJW9
 Svb5UF5D7fY0mLcSYDCucLFGY6rNg+GplkyLyxRLFetI+rpNisRM7Ijwr4JWcZbpwKl8uyQ6fAR
 RN1KoZ/bQj5wxIXqPZRW0DzlKnvvaiQjt6kxW8ckHvboOwFaarFIbBVncPhutbKEcNu1+0p/URO
 C+pGN+DL9ua02nyAazw==
X-Proofpoint-GUID: 99w9r2mUXZOcag_0GLHuuEEJ6vi_EQCz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170078

On SDM845 and SM8150 the SLPI picks the SMMU stream of a fastrpc session
from address bits 32-33, like the other DSPs, but unlike them it doesn't
strip those bits from the address it emits. The fastrpc driver maps the
session buffers below 4G and hands them to the DSP with the session ID
in bits 32 and up, so the SMMU looks them up at an address that has no
mapping, and every access from a translated SLPI session faults.

Give the domains of those streams an IOVA offset matching the bits the
SLPI leaves in place, and apply it whenever the page tables are used.
The DMA API keeps allocating ordinary IOVAs, while the mappings land at
the addresses the SLPI actually emits.

SC8180X uses the SM8150 SLPI streams but strips the bits, so it keeps
the plain SMMU-500 data.

Fixes: 81729330a70a ("arm64: dts: qcom: sm8150: Add fastrpc nodes")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 28 +++++++++++++++++++++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h |  2 ++
 drivers/iommu/arm/arm-smmu/arm-smmu.c      | 21 ++++++++++++++-------
 drivers/iommu/arm/arm-smmu/arm-smmu.h      |  1 +
 4 files changed, 44 insertions(+), 8 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 583bd58fc7b5..9b279ed7d381 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -454,6 +454,21 @@ static const char * const qcom_smmu_500_tlbival_errata[] = {
 	NULL,
 };
 
+static u64 qcom_smmu_iova_offset(struct qcom_smmu *qsmmu, struct device *dev)
+{
+	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
+	u16 sid;
+
+	if (!qsmmu->data->slpi_sid || !fwspec || !fwspec->num_ids)
+		return 0;
+
+	sid = FIELD_GET(ARM_SMMU_SMR_ID, fwspec->ids[0]);
+	if ((sid & ~0x3) != qsmmu->data->slpi_sid)
+		return 0;
+
+	return (u64)(sid & 0x3) << 32;
+}
+
 static int qcom_smmu_init_context(struct arm_smmu_domain *smmu_domain,
 		struct io_pgtable_cfg *pgtbl_cfg, struct device *dev)
 {
@@ -463,6 +478,7 @@ static int qcom_smmu_init_context(struct arm_smmu_domain *smmu_domain,
 	int cbndx = smmu_domain->cfg.cbndx;
 
 	smmu_domain->cfg.flush_walk_prefer_tlbiasid = true;
+	smmu_domain->iova_offset = qcom_smmu_iova_offset(qsmmu, dev);
 
 	/*
 	 * Qualcomm SMMU-500 has an issue with TLBIVA/TLBIVAL where only
@@ -809,6 +825,7 @@ static const struct qcom_smmu_match_data qcom_smmu_v2_data = {
 
 static const struct qcom_smmu_match_data sdm845_smmu_500_data = {
 	.impl = &sdm845_smmu_500_impl,
+	.slpi_sid = 0x7a0,
 	/*
 	 * No need for adreno impl here. On sdm845 the Adreno SMMU is handled
 	 * by the separate sdm845-smmu-v2 device.
@@ -824,6 +841,15 @@ static const struct qcom_smmu_match_data qcom_smmu_500_impl0_data = {
 	.icc_init = qcom_adreno_smmu_icc_init,
 };
 
+static const struct qcom_smmu_match_data sm8150_smmu_500_data = {
+	.impl = &qcom_smmu_500_impl,
+	.adreno_impl = &qcom_adreno_smmu_500_impl,
+	.cfg = &qcom_smmu_impl0_cfg,
+	.client_match = qcom_smmu_actlr_client_of_match,
+	.slpi_sid = 0x5a0,
+	.icc_init = qcom_adreno_smmu_icc_init,
+};
+
 /*
  * Do not add any more qcom,SOC-smmu-500 entries to this list, unless they need
  * special handling and can not be covered by the qcom,smmu-500 entry.
@@ -849,7 +875,7 @@ static const struct of_device_id __maybe_unused qcom_smmu_impl_of_match[] = {
 	{ .compatible = "qcom,sm6375-smmu-v2", .data = &qcom_smmu_v2_data },
 	{ .compatible = "qcom,sm6375-smmu-500", .data = &qcom_smmu_500_impl0_data },
 	{ .compatible = "qcom,sm7150-smmu-v2", .data = &qcom_smmu_v2_data },
-	{ .compatible = "qcom,sm8150-smmu-500", .data = &qcom_smmu_500_impl0_data },
+	{ .compatible = "qcom,sm8150-smmu-500", .data = &sm8150_smmu_500_data },
 	{ .compatible = "qcom,sm8250-smmu-500", .data = &qcom_smmu_500_impl0_data },
 	{ .compatible = "qcom,sm8350-smmu-500", .data = &qcom_smmu_500_impl0_data },
 	{ .compatible = "qcom,sm8450-smmu-500", .data = &qcom_smmu_500_impl0_data },
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
index 12c3eda780dc..880ebec7438a 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
@@ -32,6 +32,8 @@ struct qcom_smmu_match_data {
 	const struct arm_smmu_impl *impl;
 	const struct arm_smmu_impl *adreno_impl;
 	const struct of_device_id * const client_match;
+	/* SLPI SID base; the SLPI leaves the session (SID bits 0-1) in address bits 32-33 */
+	u16 slpi_sid;
 	int (*icc_init)(struct arm_smmu_device *smmu);
 };
 
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
index d233781dfa22..0a6f03ad45ad 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -835,7 +835,8 @@ static int arm_smmu_init_domain_context(struct arm_smmu_domain *smmu_domain,
 		domain->geometry.aperture_start = ~0UL << ias;
 		domain->geometry.aperture_end = ~0UL;
 	} else {
-		domain->geometry.aperture_end = (1UL << ias) - 1;
+		domain->geometry.aperture_end = (1UL << ias) - 1 -
+						smmu_domain->iova_offset;
 	}
 
 	domain->geometry.force_aperture = true;
@@ -1267,15 +1268,17 @@ static int arm_smmu_map_pages(struct iommu_domain *domain, unsigned long iova,
 			      phys_addr_t paddr, size_t pgsize, size_t pgcount,
 			      int prot, gfp_t gfp, size_t *mapped)
 {
-	struct io_pgtable_ops *ops = to_smmu_domain(domain)->pgtbl_ops;
-	struct arm_smmu_device *smmu = to_smmu_domain(domain)->smmu;
+	struct arm_smmu_domain *smmu_domain = to_smmu_domain(domain);
+	struct io_pgtable_ops *ops = smmu_domain->pgtbl_ops;
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
 	int ret;
 
 	if (!ops)
 		return -ENODEV;
 
 	arm_smmu_rpm_get(smmu);
-	ret = ops->map_pages(ops, iova, paddr, pgsize, pgcount, prot, gfp, mapped);
+	ret = ops->map_pages(ops, iova + smmu_domain->iova_offset, paddr, pgsize,
+			     pgcount, prot, gfp, mapped);
 	arm_smmu_rpm_put(smmu);
 
 	return ret;
@@ -1285,15 +1288,17 @@ static size_t arm_smmu_unmap_pages(struct iommu_domain *domain, unsigned long io
 				   size_t pgsize, size_t pgcount,
 				   struct iommu_iotlb_gather *iotlb_gather)
 {
-	struct io_pgtable_ops *ops = to_smmu_domain(domain)->pgtbl_ops;
-	struct arm_smmu_device *smmu = to_smmu_domain(domain)->smmu;
+	struct arm_smmu_domain *smmu_domain = to_smmu_domain(domain);
+	struct io_pgtable_ops *ops = smmu_domain->pgtbl_ops;
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
 	size_t ret;
 
 	if (!ops)
 		return 0;
 
 	arm_smmu_rpm_get(smmu);
-	ret = ops->unmap_pages(ops, iova, pgsize, pgcount, iotlb_gather);
+	ret = ops->unmap_pages(ops, iova + smmu_domain->iova_offset, pgsize,
+			       pgcount, iotlb_gather);
 	arm_smmu_rpm_put(smmu);
 
 	return ret;
@@ -1390,6 +1395,8 @@ static phys_addr_t arm_smmu_iova_to_phys(struct iommu_domain *domain,
 	if (!ops)
 		return 0;
 
+	iova += smmu_domain->iova_offset;
+
 	if (smmu_domain->smmu->features & ARM_SMMU_FEAT_TRANS_OPS &&
 			smmu_domain->stage == ARM_SMMU_DOMAIN_S1)
 		return arm_smmu_iova_to_phys_hard(domain, iova);
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.h b/drivers/iommu/arm/arm-smmu/arm-smmu.h
index b9d0cbb94b63..d499d413ebee 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.h
@@ -380,6 +380,7 @@ struct arm_smmu_domain {
 	struct arm_smmu_device		*smmu;
 	struct io_pgtable_ops		*pgtbl_ops;
 	unsigned long			pgtbl_quirks;
+	u64				iova_offset;
 	const struct iommu_flush_ops	*flush_ops;
 	struct arm_smmu_cfg		cfg;
 	enum arm_smmu_domain_stage	stage;

-- 
2.47.3

