Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117896;
	b=nHie+O558Qnsub28ZfZhRmJkIlmdji2kAo/PEk63kyHi+jXUxSkw61sAoYYN7RXbc4c2
	 xEa8MQfbeAExRX4qGwZt8Oz1HVE8i864K1KyS8MhpFWJQFfhcn2iDLvPutiUvkrpEvSAC
	 7oQ3ooe4Psfhuz7sxNIkfMYKzslTdizZ17zev67BVMO4qJR0rZwzH6C055Vkv780ZMQuk
	 nZMi7tOYPITdnt053/wOD5wgVvCj//vdxsRAB78TMI0qG7eSs15oy3fd77ZDP8kpSE6rQ
	 2bnZ9dfh1olSAuGFL2x921ssqL2Rn91WlSBGzZjU8iotbf0JQ+MB8DECesNojaLzw5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LvKMzeq4tV7kYBXFAb6bX+3z/BmbmaBVV1vFq7H/gKM=;
	b=OntZIodrsQlg9XvUfAMRbY4lu0Syb0I2Mfn1BYjyJzD3W5DyJrqveIi5OxAUKdPiohJE
	 vBpyHOs6CmmnhSTwOR+dcUl2IJlhATaFEPwrirhXM7R7gcnvOy6ukk+P2VToKe96K8nc8
	 hMTeWqMtXIFuw0VGa+nNcCixylul5y8M4oZyaxhT0ugbrpUsQyebXLbKedAahZ8RDpUnH
	 AeulFpuSn6PacFXVMtT3qds+RG6Yb++T27rhRO1kgHdY6OugQOtCDde5946L1eya7qV1j
	 3l9NNcUOVCIMkKJ6mlqVFo6Ho+xADk5/MM3rPzePK4WVpDbeUeOTPiqHRmdBTpwMA5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAiKfgUp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XbchjHqB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29454606A32D
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 09:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29454606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAiKfgUp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XbchjHqB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16nYIY1232552
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 09:38:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LvKMzeq4tV7kYBXFAb6bX+3z/BmbmaBVV1vFq7H/gKM=; b=KAiKfgUpQSrKe8mX
	KwVQ0qjA82GLIFJMqVnqVVF0oiUScnSz6tOMiJD7TEw7T77OWHJ9F+FXijHb+DfT
	AZR1mSM+I5bIGBakIQA6kAYjteXvzVv2I81fSJfcnCL6S+NpCrx8CeRQ0sfsYdD3
	wZuRUtwMWfQSH7hxaBvWJp+JStYZlH9MhD6knr54TRYwnt2Qyo0dgK9P59BS/csC
	3oTf602nIKqPQ/2Tb7FcntwGaDIm/w8uB/sw8Lcy1rqoAvQ3vxCFpClqW6KLUvmW
	npqQ5CAR8fXYwIXD3D3lsqJYQR9L6oBdmRVuh+iVMTc9+r82XGMnWUymL+3Mkn2e
	6n1IEA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadgq9f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 09:38:15 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso10019687a91.0
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 01:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117895; x=1796722695; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LvKMzeq4tV7kYBXFAb6bX+3z/BmbmaBVV1vFq7H/gKM=;
        b=XbchjHqB/VkTgF43L9U5UaJWVMs/OlVPo2lK4VsiK3LMn2AD+a/i+8maisltHIiVbJ
         yn36/RhL0oIUByF76hL6zI1nSpH0Gu5oPyUcvFZFd9d0M9uo31lBtxVGt+UiqtYZw2rA
         X1qMnCUYK+N9PRJdY6CqKqynkbah7PE8qU7nRN3MDR4iZJ1c8pvUoBTgt8O2rkrPLumz
         AmjwyHLcngNhIO9vsbM2P2TLHYpli8dC32qI+LIE8gOD/ZNEmKXZ3QFiaTSgTSTJoZY8
         Lq1NavcksUux81Queq1V0DKkVY5D5/7CxYXvN6Y0+AL8dyy/zMOT+auMCgoiCEt6ts7w
         wn8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117895; x=1796722695;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LvKMzeq4tV7kYBXFAb6bX+3z/BmbmaBVV1vFq7H/gKM=;
        b=sc8tMT1LuF7yEdHDeMbaxskDDaHdK7KRK/B/2A7Uhvxz5+E3hNM0i/jVXY4vOX1HgG
         A3qkET5eQKNrizK/ZF/UlASRF7RTkGo7qVxABdSsBgIjKxYyIgbN1AjQVIkFH17ppKSa
         jpTe0fbU8h9cvYpqWKoSZxyKOi++NmDHs8jD3nmgqoceETlhfoZxPAN0pj9URsvuklGF
         aoBZ66o0o+sJYq1MnJAtmwYVBeYNpFoctZOG3lMZkJ/kRVmpHdsTPl7sA82PNYKvc0Up
         NWwpHSciccUuMoSEghOBdihUlj2b+XbntvGrPHhG0xU0L8Zjui+i93ldvc+F9U2GVt8S
         3Efg==
X-Forwarded-Encrypted: i=1; AL+hErFF5qV/EH3I7z81D/atnF2HYKN+b6ZwNoWq3yCXqHQxhXjI8GhnPOeHT8ap/5ErONRLiwtccQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9pzE7Yl6fdoDTcl9Q/PeB4tmq+tgHOJQP6Fda4eNlGTZNExbzS
	1898D5t5m9peh3xykP0VQfAkq3osHUqgCnc0Wl5itJyEvM+Cw6CefxND4wi2gjLAtlrF8tPjCkb
	QILfMa5ySdH47RegwGstqyif2HQeSeeW6AfJf9dOv2iR9Xde70l1juQ8sdkQ45bk8RQ==
X-Gm-Gg: AZFdTZcpqvBywwW+LwMqL/XLY02hcO7I6cmQ83mlx1f/GMLfGxck4R2/7gaoaGBnVkE
	022XQ/oxm6AwXl2L0Wz2AvhGzYHMPi+oyg+LxoAxVggPO86Uk7+vGUpKeer31gNdjqCssmXPLb6
	J0gA84xIo47bZhBhPPt2uLGJ9zXYmtNxC1ubIu4qB2doPa925IWHFyuNdchYl4+1bMhikwEdP+v
	UnLwrIWqtYl8Yu3JhxAM1+5PbxuFmpx3oza/jjNy5jevLRE+TG0Ubz4SzI2dg7mzym+QdjBFtlp
	Yq/klz45+anj6TcVUuclQ98SE0iuNyn2TTUGVKpwIRKx6P/WRNvTdR5LWN44MRJ6k1slFwvtZDt
	f5S8FZ2h+QLv3f7j5bKkIlwBo+/qvl/iERrkBNWnmlbNTJ3heSqWdIhSWA4lFgWY5tLQUmLfOKT
	tqySwzCSU=
X-Received: by 2002:a17:90b:1802:b0:3ab:de4:7fa5 with SMTP id 98e67ed59e1d1-3b41c95b11cmr34364601a91.56.1796117894740;
        Tue, 01 Dec 2026 01:38:14 -0800 (PST)
X-Received: by 2002:a17:90b:1802:b0:3ab:de4:7fa5 with SMTP id 98e67ed59e1d1-3b41c95b11cmr34364582a91.56.1796117894238;
        Tue, 01 Dec 2026 01:38:14 -0800 (PST)
Received: from hu-vjitta-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7c6513sm28361475a91.4.2026.12.01.01.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:38:13 -0800 (PST)
From: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 15:07:12 +0530
Subject: [PATCH v6 2/3] iommu/arm-smmu: Enable contiguous hints for LPAE
 page tables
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
Message-Id: <20261201-iommu_contig_hint-v6-2-674811c372d5@oss.qualcomm.com>
References: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
In-Reply-To: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796117884; l=1087;
 i=vijayanand.jitta@oss.qualcomm.com; s=20260301; h=from:subject:message-id;
 bh=0dTCZyn3KmGhOfTb/L9msZ3A7LqbRFYQK2yLu0PHZ+g=;
 b=8cA91RVWHcjPEdEU5BkdSF6+gmGF21UZfJl4aWsn5x3x09us3+zRKFjKSzSzaYQti/+r7C4Et
 Rl0XEHEDmxJCydNum1EDURm6IYsbcekwqNYHwjEKjUtDbnju3A6u9T2
X-Developer-Key: i=vijayanand.jitta@oss.qualcomm.com; a=ed25519;
 pk=Lpi7Cs3wHe8KZtqvyci7FTOLzsKpEHKGCaPNZw+1zRI=
X-Proofpoint-GUID: FAx76hWd64hXllaBzHuHRAT4AvDWzwT8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX5M2OWAwVIAio
 gFviwW1SDwUz1Zvqk4emaZ7erLPLBazm0jyUmrUossWiTIAFnhyGvTA+nq7dL1aA1Us6xe3Wd2O
 pNLvBppquwno1iR5kV2U42S+LDG0Oyi5Us/AgSluXYJsjjC2bKMErAKJZrctyHx3Ex0Hv+jf70r
 RNRSbkLe/sQBKE76XZtPhOPfOCAUotmln1ylWBFc8kWc2iZpRXHb5IRt6VM+2RkHAwkEBtAF9cA
 ptQdhxueAJjqnfBpcZztnO5m/JwLczVSgHLRvtiKozX5F2yXnRWFa1oSzDg2cTvPwGo9+AsOOlK
 OBKxUrhTL1VYclecoyZ4WFPa2INdED2OjlOL8ZhLF57S8ntfvTpRNFEXdDfjG4MTbFwdZARJ5WL
 6/dBtOS7WWgydTIANqqeb+4MBZC29xkto1t1M1XwV/LGWrwoaZgGXD2ySFQxbTennvIHBi9mXBg
 faztrG/ZRfdJRz8B7xQ==
X-Proofpoint-ORIG-GUID: FAx76hWd64hXllaBzHuHRAT4AvDWzwT8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX9gmzRopUp4Fw
 R63aeennwvTnFL8/4YtEJXaEYM5zp1A5b2xiP1BYgkMqGK9nq6VX29F+caF7lTNj4WPzLJEYrC5
 MyNmX5DaRjYL7oL1iusXKp9sPqc6kcE=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0e9587 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=KX8Zrc-ST58giZvJJAAA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010038

Enable the ARM LPAE contiguous hint for page tables used by ARM SMMU
v2. The LPAE allocator derives the effective CONT mapping sizes and
publishes them in the domain page-size bitmap.

Restrict the opt-in to v2 LPAE page tables, leaving SMMUv1 and ARMv7s
formats unchanged.

Signed-off-by: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
index 889a0966d36cd..070804139f8e7 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -822,6 +822,9 @@ static int arm_smmu_init_domain_context(struct arm_smmu_domain *smmu_domain,
 	if (smmu_domain->pgtbl_quirks)
 		pgtbl_cfg.quirks |= smmu_domain->pgtbl_quirks;
 
+	if (smmu->version == ARM_SMMU_V2 && fmt != ARM_V7S)
+		pgtbl_cfg.quirks |= IO_PGTABLE_QUIRK_ARM_CONT_HINT;
+
 	pgtbl_ops = alloc_io_pgtable_ops(fmt, &pgtbl_cfg, smmu_domain);
 	if (!pgtbl_ops) {
 		ret = -ENOMEM;

-- 
2.34.1

