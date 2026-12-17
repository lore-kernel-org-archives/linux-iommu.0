Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521926;
	b=qkPZfTeusRvSybd6xxe+ASSbUN4Qlr8P+x9SyuVlp2EnIoX42Qlk7oVitOoEdigdT3s4
	 RHO3Fbb8mmTJ0XcI6uwILZE5ei7uxYkJkh9kgl72wzvT0sKzCb8HWstFL9djGGRdMbV4F
	 zQnhDVXkgIl0jbW9OLaxphEBsl1ym9Zr94bwi6mvFdW+ys0uquhxKqhPq26G0tKsGMADj
	 XibWJNzpviVcdHsUqXIp88zj6w7aGyTzCQquzjcNqxfwoSe/TXuzwux//3pOtxsKy2/qo
	 UtcQxrNLjOIQscpaJJ3uBNXVtrd8aK6qBaqhpUNtyRn9rhvopr77k3aDq/fdTKk7Ezw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521926;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Izm7BjTx8pvuGfcPmd0+BSHFQOGDLB5WG+egaIQ6Luo=;
	b=iXmeoKT93Bvx2YghQQPyJUAXUDyWB0d2tSehCdO0+qyCQfNplqtr6idVyjox91iYoAWx
	 yF9xSIyCMEqej+nLWiYfIWhN6KY0A+4GLdZhbormRfMMsbbR3PyfzFiO+cvTq0Ng8dsOZ
	 uBO0qOu2k+zwiUS39RiMZwubcuFnf/1WdUF/Op0vwyALSB6y7RG28JceJORznOXxulM1Y
	 F16m+k9FEum6VT9J4a9DF0c8RIHiy+FAXyCr5K93u4FKHPw1SBPmuEcTdhFRi3Lra2bXR
	 LaIH/3wlQbtl9GN119gW/Sf7fk+o5RH03Yng0gJVPk486+JSh70vhkZUWwo5jToWSbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jse6pXnP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QID+eHzq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432E2606A31D
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 15:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 432E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jse6pXnP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QID+eHzq
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcitY463756
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 15:38:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Izm7BjTx8pvuGfcPmd0+BS
	HFQOGDLB5WG+egaIQ6Luo=; b=Jse6pXnPjP8WhifqerCO+XMOohEk44IWVDE8wY
	xYGEv5zR8wcomtInD95Bf373lBsQlAzwhzxIjttp3XNcbNE0ORtqVr6T2CTjGOZz
	v9epGSNxfzbUXuCGWBhWy25uunhiVUvW2J2Ri0R66InHYUDMFoDn2i7L2gE7gODl
	mDEXKbvc7LGU0YfeXYeAb55FdGx8azM/Qp+j60NldxYOnjTeL2e0OtTiUZjS9zg2
	CVJydKR+S/SzwXnP3/veVCxiJj6ndA+ISHzS5a/iSC8sffywjtj2E7UdevOXM2Nt
	b+WsrN6Djb///MZ/UwoZq0+D7ZFpffkObEnCMK+EEcqWj4Lg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce9cf0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 15:38:44 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a17e2694ffso992411241.0
        for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 07:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797521920; x=1798126720; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Izm7BjTx8pvuGfcPmd0+BSHFQOGDLB5WG+egaIQ6Luo=;
        b=QID+eHzqSbetc0d6qZ9yoA2VOxF1asMSufrpPB6R0T15AcMFTuRzHj/BeKZhRaoA9Q
         Ps+oPBxKJLt9NQxLOiBZg8TYYyfZhWHZkGSKKYOrDyP6TnCBoYSQp/mz2YgH/n0X2UJQ
         feSJi/Ydpw9oHzMiDBbq8yK8bPsyz2mm4zF2mP6x4aYS2O84nL+D4pHHeGEcbRZaG0b0
         fJtGYFcn3X95YoVx2ull6bVkxZU/VVXeTACnmcyxSffKCgjd5YRbBIl01UO88CC0Gu/y
         JTs7cprPLkzsxAu5fPTm+6fDvS5LGKe/lZdU3UO0T9padHkrCRt5o+WNmdWYibWjZqc2
         7cPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521920; x=1798126720;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Izm7BjTx8pvuGfcPmd0+BSHFQOGDLB5WG+egaIQ6Luo=;
        b=o7AaKQVflgSblr2CQHQln8vD7x0e68QTAXA9AzSQF78JKwzvRJtXgIGtNJ+iYCnJ4q
         zj4VAvhatTzvnrY4YcIFxutnwL4RaPwWmnj4rkJgJU+MFHYfIzKqAWPBn8Hxf44/I60U
         qowjU/MCJmICoQAWR1iQKI6I6IFiio9M3CzSgzLhAdsR9ka0Ife8akc6qwBQ6rMJNWrc
         QIkRF6RNWirtmZwWKCVhmw+y6kuxd9iKD1VF8PVoS4GumRGbNic+bdYDZvdBf7/8FQAZ
         znokC7x0ZtaW4GI2Van2khwZs4qm/5m7DydkRjNn3bHcT7Oj1E54zg87X4Wl0H0/jQtY
         XM4g==
X-Forwarded-Encrypted: i=1; AL+hErGYrHFkKmF271xts8wtCLqH9ecT9XA3v3Ca7JTOz6mhuI7GwibBKUOHAZ+RONF5ErR9th7OFg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG5JCerzMyl2lXo+FjJSva+dF466Ev4vBOs3P6sgSjpgjEmpuS9
	hiMUZ0NsCryEwyijehrfxcmJy9mxbM4m0sEwVAda144F0gyhMs8PIdAeSzsoutfBWa/M/zfmpxN
	5fK7ILRe7xjah9YsuJZ4xIb5I/j28tpycUnLs6YX9+325ODjq/F2U4jjpEuqiB5ivxw==
X-Gm-Gg: AZFdTZcajjsqIs6rmhpXB/dB1Z1Lt+CtsKH8gcHIA9XZZAtsb1kDRrtR2wsHupjc39c
	JHvosbZ/Vyscd7OFtty1m5G63fpaJD7IGsPs+2QvcIUnidqnTO/MosGIAG1dzOZTtS834Rybh6l
	UcPiYu0400akKqPN/JlvZNIMr13ivF89RWIrSeAnjD7y8NcK4PbgHUdwUuTBE3HQiUI8T9jJHJD
	RgZ9MOwISMq823wFxvGcZrZpNRgFcZDgJdOSlICNS3VAmF0Y1fi8Gl3qmoUOZVo1IDdhrbtNKTL
	6UCQOAwI+L6ZICwCRH5Hhe216ZsaML7nCzSgBEhrqa10JFc8MtkvDYQvzmqIDzNFC0V6qcl2z9o
	2p9Mn+Ab5PtYGZf0Fl6zwlX0hAEgsFVmX/b2DbSj1+vEBYgXTrDA05x2Z90tGd5XdlhQ4vk/x6S
	pBshEk/Xsu65JY
X-Received: by 2002:a05:6102:c13:b0:7d2:edb9:f213 with SMTP id ada2fe7eead31-7dd5fb5c95dmr1305356137.24.1797521920054;
        Thu, 17 Dec 2026 07:38:40 -0800 (PST)
X-Received: by 2002:a05:6102:c13:b0:7d2:edb9:f213 with SMTP id ada2fe7eead31-7dd5fb5c95dmr1305349137.24.1797521919651;
        Thu, 17 Dec 2026 07:38:39 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm13608690f8f.58.2026.12.17.07.38.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:38:38 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:38:35 +0100
Subject: [PATCH] iommu/arm-smmu-qcom: apply the TLBIVAL workaround on Seca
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
Message-Id: <20261217-seca-tlbival-v1-1-9400c86cda15@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAPoBJGsC/y2N3YrCMBCFX6Xk2gQn7aS2LMu+h3iRTCY10J+1S
 UUR332j7s2B78D5zkMkXiMn0VcPsfI1prjMBWBXCTrbeWAZfWGh99qAhlYmJivz6OLVjpJDXaP
 HAzpCUSa/K4d4e+uOpw+vfNmKNX9K4WxiScs0xdxXM9+y/Deb137ilOz7s6++nHFUI7UNsW9C0
 2GHDTkfqKUAACa4wKSDU9B2RgMCGjXErO7Wb2oafpaU1GWz4+tNlfgWp+fzD2k5tbbxAAAA
X-Change-ID: 20261217-seca-tlbival-ef335d585bc5
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1501;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=j/OGyXzvgZWODI/lbUq5eo8CqyRGTp3xWogg2MD6xKI=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJAH96Rr43kROsFQB++z8iO31JQ6q2CpoygsXj
 /lS9mxAoYiJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayQB/QAKCRAFnS7L/zaE
 w1qyD/0SVlde1RqpRJga506i9eZg7u22UvwkL2R1Zw2omIjdh/1w9JWGkPA7+MFGR7xdZxKPdCm
 2VdF0m9cXhXVqPlQgbdIy8CSt+pCg4pT65il074cWRjPGnPSe7LTPRJzkM8wiwD6/nCDFK6MDbL
 Tg8EK1KA3hur8IUNi9tbgo6EZlZyE+Myn6rxJJg4vWq1qLIqpujy93CtxJWRsmhqDfwxK9IMWK6
 3kjNOiI9WjReIC/qO+yEQCZWkXhtAZqK25OCZp7plVNQm4SJQdtFoQinXKRccEbdqkrhTzSiD7H
 APcAj0Z1rjP3ADlb3BTle7z3jPduB7HAnzEnNkGL/o/IyZ57ZeG7MsbxkMfihyvPV1NEmk3BMEP
 R5izHP3HsPHQaqTNJqzZ7jd28B1lV1+SUxCC7l52lF99x73Q1VVp79pCk/7KOWho22YLl0/2Ra4
 /yjlmh6UI59xhc9rCIBPB3KHbB3E4ynUpioy8IkcGR6WpG76fN29NvHMQ5YiA8lxrz2Je2uBPl0
 KnKVZAlQdUNx6upq3C/NLKTPLSyWNdiOSvJPrsZrh/R30MgXBMEks1vYGxaqx2+zTbI+em+iHmg
 f1BWCQ2nBF05V0gqjpoDJvkK2W4eYTc8rcNjEfAhcJk1XhkOFeJgRkCXKMs7NHVHuWdSuNxSwpD
 qtJiANAzTi6cQ5g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b240204 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ZpJayKKz_VCL80pxO8QA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: cVyvhxcIohBWqAZzU-S0UiMIrKTCvY0b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MiBTYWx0ZWRfX+Nu9Joua90Ne
 ae2Dsg0uno7aMxwAPj0Fr6aP4EBUhZzh7O8f4HBKOUkkNHz2+KmO+RVhQUnLaO69hoYRG5Bhq8H
 MpMIq8oe6cXlcxhD/+K94wouJt2ZNQo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MiBTYWx0ZWRfXw/r7vUgAMZyw
 JQ6FWvlLjeFJLLhymz6pzELhI3o/n1NYXuJBrsSinPIW8j1zigxEAfBy6iqZgr+YRaUgz8ZVjQU
 KGGzarc6aCjLNRwXTo1F2n8sbtrbZoZjD85YYbP/u+GvrsvJaiED9IWMG6qb5x1BfgbxdxcV3rK
 +GL1pt2DXKIyjPmbpbPtcDHgMT+4HV+5BxW7u4tsSP6t58jFQvpW1wqKVKmWAikyKih8eBwr7w2
 6024HqppiR9pY34gBEQz4K/7i2us0i47SrpLIzO17+K8BULt6D5IKk4ADGBbKbouYZZ64CnmTax
 Y5YUh5vayFcVKRZfNitonSARd4xs6w/MOQ7cp/sdLshfjeUvnUeTp9nUjTuU53D/obBV1ttRfmI
 OjK4pM40PqVYL93OzDzro0e5f4PQJBjnAFASS/zkkMgRr0sydtJuhXQNoBihGf3Oyf0vyygdEIA
 aLff5+i8ZMWAr1CqD9A==
X-Proofpoint-GUID: cVyvhxcIohBWqAZzU-S0UiMIrKTCvY0b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1011 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170062

The Seca SMMU-500 is the same r2p4 revision as the one on Nord, which
needs the TLBIVAL granule workaround. Without it, unmapping a large
buffer leaves stale TLB entries behind.

Add Seca to the list of SoCs that need it.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
This change depends on the DT binding patch sent by Yadu:
  https://lore.kernel.org/all/b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com/
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 583bd58fc7b5c37bdb881cb55e7187ba605b67c5..5cd18e2011b0169957fceddaa517919348c1b042 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -446,6 +446,7 @@ static const char * const qcom_smmu_500_tlbival_errata[] = {
 	"qcom,milos-smmu-500",
 	"qcom,nord-smmu-500",
 	"qcom,sdx75-smmu-500",
+	"qcom,seca-smmu-500",
 	"qcom,shikra-smmu-500",
 	"qcom,sm8550-smmu-500",
 	"qcom,sm8650-smmu-500",

---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261217-seca-tlbival-ef335d585bc5
prerequisite-message-id: <b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: 0c65b3171a0b021e90c4e564867baeffe972de90

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

