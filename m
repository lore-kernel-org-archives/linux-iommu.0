Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139272;
	b=uEcBQLGBbk64grqMNl+hx2d6Lc6/9EUp/QXkyU35TIY/+DcibzlPrGtp4DTgAASUL73V
	 r3Fgg0iR9bpF74R/rPofAHuxqSy5bZjN6YAGNKl2YJU2aqpM+qdxJJHxBOR/TBoX0hSbB
	 vQTuHrwYyc0deAyT9STzmLl27GbOQmjKi+l2JDCzpfa77AO7vGhXgNG9oVd/xHCvgpERq
	 OduH5aoZ1Lba5rMBUX/qjf0tJBqzeYNyMvYXdUUbZ7ds2v8B5F7h5Q61dY5QPg9Rk+EuW
	 RVO6znI+3HWraUhAwN/FgwjqF+MFhASdeGmYGNHrZvoxPuuJh82lUBbksy2ABNGFvlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139272;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=;
	b=JCWuXVm8646tSO9jPlYbpZ6ue8IfBGaYzGxVGAYpFpO+rp3NOD3+AY7Y2Oi344G002yb
	 8PJwdZ7UDjfwMTMtKVWayoOUsbwMeu7sasuUNkuoFBYu0xHIPUHGDmR9uKwZeQKSJXl4J
	 6X3ja3Gm4MYZdYeg+hxWLB6edieBDUHiW/8KELLQnX5/wowQCXVe3RTqWA/4azH3FXNW7
	 zPoasFK1n9JTxxc2c0M6aVQiUDcbxSL5qvMuYYEIbzf5iWancXMIzA75pXcbn9im4dImJ
	 0gYOkjyNMyy84pmdVbk5RdMucz9qHdehOZn/NxQ6DUfM0O3Id+PZcC+8/bTWFDntj5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NU0r9RA+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fCtyBCM1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE3D606A322
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE3D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NU0r9RA+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fCtyBCM1
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7m8W3650814
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:34:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=; b=NU0r9RA+KS8MuYVc
	LVvx9ffRNpd2ii/aF32NZX35QvC11tLhbJY4jpHrQ5m9XwgyUkAhhlLofDx6/s2x
	PydRGzW7qf4ozMLt4aPz+C8QWnqf6+yZXd+QTL9M8PQCQB+08LZGdV6NWiOTEbNT
	/lGZRBUdr6fNHSeJ/kKfx5QtCT6WfsNA2bNDDLKUPns1zQcbkN3QMFUY6CLe80G5
	S8TFZnL9tqDCDuzhajPgeeVfdd9LtaHqWV8xcF20zWWb/TaiWW70ViKe0frS9eLH
	J7jEKJxbz3Skbl+Wu7Eix3p+f9zsDrQ5aCUqTGYaWaNypgBkD4qmh5XEddu5Vm5Q
	ogXjhQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1hty9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:34:22 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386b8624cf7so7284360eec.1
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139227; x=1796744027; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=;
        b=fCtyBCM1+y3yVgvRBGNfCYRZs4dz2zsYzzR5ESPibNhZEChc/eWG1v1HCJmyayYFCL
         ryIFwgE38zGfVTy2T9+vAqm+Ox+XKSQukSQPXSPt2HGx0svXJHLp8oAkf6aHEu130zAz
         iva+qtRl5iWf5A6la72BnSUVwNHpL+kzj/DNSY+MT0BiSL8aPG4VJxX61f7YZAKJArgZ
         NW0PBercnznFxsBuR1q3XLtTzSggE5VOFd/cfrzLQHckcMgkv92MPehJveE7ijxoQwGw
         cVl6mFs3UPvwnXErvc+BqFRTyNM1SJDL66mfsUbCvnOCZHsGeZAKtEuIUQsqPdEMgsxY
         PLCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139227; x=1796744027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=;
        b=0YtvCI+bmU16Ftkd1CpZBIybdeThn225sf9/NUVxZMRFQ9XAWu2WY1ibabVVeR9hkm
         jdSqlJFGke83j7f1CT3a7gNe913tyEXnelW0Y9oQ+iKyKILE6KOuxkzHAa5o1YxeWslt
         pMUvHJpPlNEJOo785h1ohqnBgsNQFvWaPSHd1rIi0co88eCOkcqsU/sK7uZ79BtvAW44
         B7a+D2iTW0mu6g8RuvqfWSgAdjIWhb8FWVhKxYHUOxoHZOmqy+Nv1zGgf7AIQLdUbejG
         1grPYIBeuzE7JQgYU5rR5CkHLqwF+2TgwzJpDe3GQzQ2WKFzl/ZpHsSGIozfwE2F5D0H
         KdwA==
X-Forwarded-Encrypted: i=1; AL+hErF26PE7xcCgTmdtRsP6Zlgb+R5xkDoFXNOngD6qJT0wSoxwbfcZG8x/rFYm9jpfLLocwfbVyA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8UOAglN7+JezqYoyoOT9AL2Pb8MjcxEaw+ur+lp4hoCQJbdv3e
	8Th4fMxDzTDPXUXHUvtHb4GsxkXP5kitBwBXZ6UjCqdKzhJCLlItL5Q7ZYdbguV3Jz2nZj/fxep
	8brH6Dj0k4462csiJsl9BVTuVElFiMys7fe81C2X+gi4PwC8DVwpiBOekD85RuRHx7A==
X-Gm-Gg: AZFdTZfDdfEXyNoxwXSDen7HMSBcAV/QYT8Q8hu2WHf1clSCd5yka4hG+VvxIeoqspc
	966K1ePnTncAJpxH7wrXxYoq3xJdUvOUJn6YK+Xy/GHYiUmJvRbYawriSzV+KJCe2bs6gzIauH3
	KwKqTc+qE0QUz3N0Jq5PWILWi/T4BgefhtX4T/AGJNyrVoUwfAd4ph3mnW/ajz0hdQxaHy44Wkx
	LN2z6wJmvRNsrB5fqe/MKGLFRWBELLLX5pc6mI0TpAPCQwKhQYrhtISdt/4prqWvDh4VJtb6wep
	7zRAniuZOiEAmAXmdFe5ivzobKuZ8L8bBSBFigNLupdwJjrrqAxpdSTdpxSI3VXgOLiZtpBxmuz
	Qv9NP/8g2yEmIL6SKBo72QaXLuKRYUh3W6QXGrpZZRaYfUK9VkWXIqTZPelr+tmWBnMFtbwuKRD
	x5GIT+
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr29862621eec.37.1796139226701;
        Tue, 01 Dec 2026 07:33:46 -0800 (PST)
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr29862590eec.37.1796139226171;
        Tue, 01 Dec 2026 07:33:46 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:45 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:46 +0530
Subject: [PATCH v5 16/21] arm64: dts: qcom: kaanapali: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-16-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1200;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=jNVcJkR2usr8FPA9I+RxLzPLOvphenty9BLbgp1mGVA=;
 b=xP+AtDtJsHoeD9yAM95+L0hsEk4iTT+Vvy87pweocMiV+6iVJBorAnx6CYSq48r8+5jaYVqTS
 3+vnKWa7G4+AUh/eNLWS1D/1T/kvSiYo7j/qkPzhBAzhXtKtVD9U08J
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: pBvSYT-M8-zfkl6nZzKBRnwGyJZiAkSQ
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0ee903 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=iVAGZxyPhfMzDMBdamgA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXwfGkpJVKX9P8
 vZg4FSFH4Vt2TknhPfs/kqRUyQGh7jNCpJkysadJlX8FuqJKuW7/Qk7wH7M5fh2tCZ0kX8Uc/5Q
 Wp0sjrDQ2bdUwUqbJ16HnO6rAJFB3Yo=
X-Proofpoint-GUID: pBvSYT-M8-zfkl6nZzKBRnwGyJZiAkSQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX6+Ql+hXPS3gb
 hOvfnUGF1dh2s9/zsvQLO0x18bzTchZK6mwPvDqieqT8/ldbI73CbGyWnzF4Kc129ATWpheGiEU
 TSNcO2xwokqiJiAIv6YK/LZJzrKbTiDP3tBrWIMbV2d5m62xZm4/7+hud81i4qB1TRw0cojXWcH
 06it8Oj5gbiIe1KowZx0i38RyjYNvZJLQ5NnAv/pRZRlomjEn+4vO0/vxQqctq9Nhvvaf8w9Vo4
 sllYYbGTx7orCo4a3EQ/87Sj633fLFRS7dPHvvwZ/ze7xhQ2H2X1A7QFP+QNZkQtOumVaFxgxVA
 cDaFlUjnjfz7HfdlVW2/pNM8MH8hk3U9N+ZrkFc3XG3lstHnWbK1wnuWnYRSxQVOblsOAQGTgC4
 VFCXpzfFdw2l3fzm4+gAnePvQQP+ifpcwHEKTGZUbLNUULIfKCBOM9DwH4vKekdFFnULwbDgW36
 jdIY3+qF+MKZUpyrMVQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Kaanapali the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 132577d540bf..994be9006c13 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -2997,6 +2997,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		remoteproc_adsp: remoteproc@6800000 {

-- 
2.34.1

