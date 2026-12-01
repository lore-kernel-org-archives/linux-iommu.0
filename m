Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139139;
	b=0FGYdnLJ+JjE0dOsDLG/KCW3zj5MwOQuvqc+GIS2I5raz3hf1dpq4LfZ9/8TvwlhEAm/
	 QyaMn46PtwjWB1dx3qpYLVYNtvgb4WwMJlwXjhgFP/O8Mzo7nGSV2JdrOCmLRfLYihmnB
	 G3/kfVauRa0mgN9xfx+m9pV8WJhjjaa+9zSh2/oZG40+m32aF81ydohryt0RhW563d9PK
	 XPOuMMe/ALKOs7RwTPMyoc401NvfIMxVBxxh0u9Dqb8xQNeeN7b2/sY7twBVIX6OygLAN
	 kqBPWOdy8ezvklDgs2Vzbmi/QDf+OfvyZUbKI/tFU6pehlwYjC1iBKU5QnVLldOa3yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139139;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=;
	b=zrSDH+TO7LZab5ff2hdr/dI88D9DCz/wtS1+mZUdp7lZ3/sySvfXMd8PJC9LlW/rv7L1
	 K08jhELEyyl3OXmPDBVaJfcYLdsUrVhonrsi5nwb8IhwLKrXb5Ury+1zMtliDjdLT1ij6
	 +VT9HK5hpqMgNPc/iG2rM9pkiwSEINt/TGmYsF6wM4QjNXKD4EMQg3vpF8fnJkiU+DOIn
	 8UwZVXjIXTEzHeN124hQVhgiA+z1ZfKxxjUkuJPtgtmdIH8oaw/LSnabgvpHnxTsf3eaM
	 pgfX1iwN7h6cptDv90p5+92oCgCzVpcEuD626DGRBBZnKlgnHUg/Tj4vGeXMDYvAzcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckRaHDu8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XrJEkvQJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915B7606A32F
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 915B7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckRaHDu8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XrJEkvQJ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6iMt2347386
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:32:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=; b=ckRaHDu8Sd8fjWQU
	7VCpv6Fy4xmjRTuRuYWi3NvQNaH2m0ZukHjff5pwr2l/pHoE/HWEjJXE9q7GtCSf
	L63bAgzv/u5HKgPfnLmXu+ad9cy9b7NSwJ3H0UFVxEXAB+WXoixJ55+KrPVFeS+0
	q6TcIdA7ANBJNt1+Q3U553CgN2wewWuQTnTajaYDZZW5OQnF2NpQxkKKMniLj5oJ
	yq3CKmDYapY8+AfyrZB+ShwRv7TAg1hBMtyOreQP2/nk0Y7jhGZiwMJyIEZI2sqz
	1djHEW/vKkIwf0Xu2h0cRpBmpB5OWREp35aOsZ0eJtTZtahBP/pczbREownQ8FdZ
	1yQDAg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadj46h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:32:18 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-375bac6bd21so11283347eec.0
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139137; x=1796743937; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=;
        b=XrJEkvQJQBdiPTUSHsCOVH8beVP9+nyt5+9cplyrhHUKnN5SMTSOWDrNqhfrja268C
         9t2DEHRrjrgb2mMGNHe/ANfynBolpZH+HQUz2vQRj5mG6fiFl9Hjp5HKFXgO75f1nozp
         TydNYQ9/PQMhMqAS3yEQcGjMxWj0Wskc1x+M+mQ3xQ9Q2jGkhkkg42RlmjhJ04iEQpkx
         1g0rtNXfaTxeVq8jGK5oOAY9U6iPKxWlOKM+xW7+cURrYNLoHWlXh7bzd0Y/0ylss+lQ
         9SN+/82gQn5LDrb0WIfPmh9bMLnOgVKBACX5YlZvfCrM1IY1ZDcp8HruvhMkLE34RAay
         bqPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139137; x=1796743937;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=;
        b=JLv2BZAqhG12VD5UnT9/DPP5CLbgK1qSdGlf/ZmGEMAxno+xWSrzAW8v+NmhJxgmem
         /n+6x0YJHudC0u86IKKkCgTAWSvGbYIN/Uz8HuGdDyCsvS7YC5UEWFAWpAC+jt9uBRRw
         uGH/mdC1nCkRfW7PCqvXPu/NsK9WpFM8hMcML4fdmMPOVJJy9Edfw0MAeufUqz52QQgy
         trmVgGlQPBy1ebezY3pLZCxYHfVfQ6LTcM9qR1DzzVNwXFr09Ad2xdGff6w0dLHe9b43
         ahsRqRKfa+1AgEmAa0dclGNMK83AOaNAabulTQo0neOLXrpbtrFjtMCxbVYMp7ni/I8f
         kZFQ==
X-Forwarded-Encrypted: i=1; AL+hErGUNGfiS66rddwn+RhWO72zVgURaR5yzgoPRVtohpKk+CMc85jtDuH2ICN1HeiHGf20NEnhwQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9zQO5gJ/SAsqnz3W+9NCkwBUo/RMRNksybtUab3ptGgi/ei9Cu
	6x4FvjE7Z5/gbZE4jBJcUmyqGl4BNH213/HbPyI4Nj/B0DURPoz5S4bnU3lzFczJoi7mUzVSaRq
	2W4VhMGKZ+9WikS8Dq24HW7Nj0/y/+P7RAApYUciLOWzciheyPhfUUXpiOw==
X-Gm-Gg: AZFdTZdc+B3g/Ka/U5/41zhS5tcKy1fyJmlvx0icLmFE+jZtDpS7IGkdX5GnaoIaa79
	mgKg8KqFxspGZ2Xbhq7R4VJvvu40E9xqj0oTVkDs0n7WdZ+W0p4lPWpOBzbZ36/uEHDQ/qfpVOy
	xYwFU9MZR5MGTVqk1FakTmWrh0Whgugr6sZXj2l48a35sz6XgWHYbKdE48E7DhMISq+iG5qFmSp
	tP7fyClftqxrzqkpxW3W9i7uLPOpR587vxUtMXYFjeZRVdD0yF4IUzXH16b7fI/p51PJZSJYxwe
	UbSZjk0FNygnFXtCQwvdNF0EpYYH4eRq9QP0CETznWVr8LWrFG17dK8B/TJl2btt7yYLd1HzIPh
	lXaSY55R9TC9hGt3EaxF5nEfzjc6sQsACYrOs08LEUw5IjuE42wecY0obeztqpnS7Bnf7huaSHx
	gNi0HO
X-Received: by 2002:a05:7300:d58c:b0:387:1587:67c3 with SMTP id 5a478bee46e88-38715876cb7mr4353924eec.7.1796139137235;
        Tue, 01 Dec 2026 07:32:17 -0800 (PST)
X-Received: by 2002:a05:7300:d58c:b0:387:1587:67c3 with SMTP id 5a478bee46e88-38715876cb7mr4353882eec.7.1796139136484;
        Tue, 01 Dec 2026 07:32:16 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:16 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:33 +0530
Subject: [PATCH v5 03/21] arm64: dts: qcom: kodiak: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-3-4d22c4b85e30@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>, Val Packett <val@packett.cool>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1179;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=FKUHukCpObT0gY+pOR42ZSULE/0KsOTRS/Z8Ul+SS7Y=;
 b=GqAdpTDUxVc+fLTYBPhXfOju2xcVyhvRbp5gzLU5eHB4zJaISAX5LQylp7FYN+umeaVb3YAhh
 h//hGziI+WBAAgrUOWWJRAX8C37RHdDrydvXjNpCmiwK1mSFi5Kzj2i
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-GUID: l-9NYAYLO23COlSQKPj4d4fPBupwlsXG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX6NcWa3h0gZ/O
 pp1aW/VHtF05sgGFcHoh1sKGI5YaC1LIcqHEZPIHGYP1FbUsKx4NXsHKSV2SWATAPP+yDjhlvUJ
 XhJCHRNSgV9+jOkCqsXiTnWwpU+WB2/dKl74tl2cOdzmAI9SN8FrJBxOR3vs/94xTyBNrPVEeFE
 M+mTz+929p78ss53Jm5Dy3vTr6blPg+WFHCMVr6FUNBgB4+s971piayrZsfhFuyTYgx+6oeT+Xq
 2O+KZOhW44F73rjrbu6gtXFisvEBYv2x9KxfLPtlU2Ym845taqL2qsW5m5sVs/vX3PgdLOIB8Ta
 q46seEM6eWifhmUPzst/cNFObaU5ml6AnI7YEs9MYRwfhIoCT8dd8IgLx42XND2YsIauYYrCuBm
 +Fxzw0SkN4yCbjFE3fQ6vi3EtW1upjtr9h/G0cKmrotMmfsUP36NOj6xmYPmK7ESAr37jWx+3mp
 +tQnDnTpiyRO/Ug3ptA==
X-Proofpoint-ORIG-GUID: l-9NYAYLO23COlSQKPj4d4fPBupwlsXG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX5RKxcPN25u3r
 eQdkPcDkL98pZNw5p9k4mFSzbmE/TOheLMmc+ToLaJxCOAd0hqXZvNnslIkDWpiuLkJ7ilsRXeJ
 xtH+snDOmu0RIjslHQ+AyrXPfjrcPls=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ee882 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=wmxX9RSyIuGEu2EnybwA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Kodiak platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Tested-by: Val Packett <val@packett.cool> # sm7325-motorola-dubai
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 10e9a5279ed6..c142c7cb509f 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -3413,6 +3413,8 @@ adreno_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		gfx_0_tbu: tbu@3dd9000 {

-- 
2.34.1

