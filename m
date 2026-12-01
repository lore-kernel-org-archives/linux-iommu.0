Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139174;
	b=fHsZOmHlPEiTu0Ift18Zq+JQCaRebG4AYR20DyTn0CHfqRDj2XXWsflK5rhOI1cXg/hi
	 LwVYpjd67NHjlVhWuEViUqUhUuHsuALphsSYEYUsayy7+ZgJK1EJC+gk12DaK9fhOh5+l
	 6PF4lQOTnPi7y5i4njW/IA8E1ofXqrubE5U4Ce8xxct+/SayQIMt7sayjhxerpoqAW4My
	 vFe3UJ97izHl3V1d3ow9O6f/g0rYEEYoJJwXZENlIu1zpBrbBJBKIitXPn7gdaIVV41ok
	 HvjuPL8j2QAqErJsvREtQXIyq0xaQydHwGgFMBxWO8WDtOHY0Z4K4NGSH1e2noyop2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139174;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0scP7WOHMoR2uqPU1jCV2/yH7AQF6QZQBtPWwc5mB9U=;
	b=xFq6uCoRCvI9ewuB7ycXIDoibueXe/26Flcry3/CXQBDFKxCDwL1FmK5ZclTE+9h8fUB
	 BVt7/mAsoVpZEMZunv4rTgPFsHN//ldmYNEwlkdgfD7H7exOqVsvG7ieArjpTzV/qtDa9
	 hQFqhCG2K99dx3yjnAbm4p+cLQYqU5baRZdfNm20RmI5IwnOvX6ARXXVYHhl6e9ZAIpoR
	 2zRzr1MEF2TFzd0yMQ6269hoIDPU1deubbNfK4/MCAHpMh2jZ3+HYssA81vdVOivCDH/9
	 gVdImh3Hncb2geQubz1q4zqTYINu01CVZ9MXvF453xfDfHnwf+BZoYovm4L7fUpPs2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="L/2/X+YP";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="X4td/w9u";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8603606A32C
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8603606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L/2/X+YP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X4td/w9u
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7mBF087744
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:32:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0scP7WOHMoR2uqPU1jCV2/yH7AQF6QZQBtPWwc5mB9U=; b=L/2/X+YPD8JJ+o7H
	ueh+KpguQUWn6pykUvkh2bJPC+S3GCaueXsBbiMFnFY3xcMe1+nTRxFj6taRHlyJ
	O9zJMBKHxIeOI1KLrwyK6bgZUpCqh9VSijPhs2gxHaxDtlnwAjwgQ4ctFkTh/NN4
	0x2oAdE9aGF6oTAFZHieVAobm57tItfQN4leOgDmNUK5iChVygOJ3whDDSxMJzZe
	Vt6z1Rw5dca4icmshLAFE/zLYt0bMCCjLW/UMUCe7GjbyWoh+8xe11/moTlK4aVL
	a+jOQ6/yMiFrOys+PFDa4AJ5ch+ad+mhBU1rx8Baw3ktf5qom4kn1PxfoUTyGj4q
	cc211w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw7937q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:32:52 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so11283743eec.0
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139172; x=1796743972; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0scP7WOHMoR2uqPU1jCV2/yH7AQF6QZQBtPWwc5mB9U=;
        b=X4td/w9uu78HPH/QmGNlLixZjwQzdM69mmzBS5MTJnKYcTwsagfuyny6HwfcbF2izE
         AVpldBYCKbEhY8sArKroYi0A5cbvPLDstZgU3vOR6y39H3DuZ5VNXKSQrdYphvuwEbWh
         8G7pa5EIOXxjmQ4PKtZ8K1Z0XuvGoA15djIO8Nt9/FADjy+7DHFVCmYKOWrL3cXCOexf
         cu5tfD06O/Mw1L7tJK6J3ySbvQVGRK4cUDMKuDGuvs4ljS4u/DSxE+z/i8j+j62gBvS7
         YJef2liTNhqo+iGc28kqML+FC85uHzxvipgYAYN0Zj4Lga5Ip5YIwe5hrzgmKigmBO34
         HYow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139172; x=1796743972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0scP7WOHMoR2uqPU1jCV2/yH7AQF6QZQBtPWwc5mB9U=;
        b=lNcYBTurkgtcqnvWuR0Knma5izCh/zVaJnB+2utonMsxwSirAPBVZo7QfLmeFH+cp3
         FP3RqPyfzdNxRE6Vrpm+nlxbpLnWcH2JG4LwrJYJrqj9TTBhfV26l9nU2CENnuJSlhTX
         9KAr8DIYn6TH+42OBe+8v1k9YudVqYlSF28w6nRUqR3kXMGSFrXuWrw1TJ0/i23Rwyfp
         cL19JGNmUZ+067klbuAVmcbU5J2l4D2nHTf0Vck8jFDfuQF71jP/zv3pMewekOO6oQwB
         30oovFe0M6qSP/OJS0ByqTNy/4G+N+5GrGG2DWxR+VtvHcjT7KQZdCbUQ6nMyImdwfQI
         62Aw==
X-Forwarded-Encrypted: i=1; AL+hErF0XFzx7XiDDWExB+kF7Mi/NuC5u38EBG/jk+1c8qCoVBkx5/DiCQMG39PdlsGqS3dzTHBV7A==@lists.linux.dev
X-Gm-Message-State: APuU4Z8L9ud5Hb6AoJxrCYFSlIlOXoWQZNZMivceIgoYfN/RU5IuZzz6
	koNOUe5FGwClv8OaT5YPeZX/cHOmgATi/hXKh5VpaVLtM8q0h/XyWefqVXim5eOxl7Hhjbw6nv3
	Bsm7EmeNAO1d5yHSF7xwW0b6JcP1YLt9gmppUqPUqmN8Srb75leu8B5ODZ3VEn+wCoA==
X-Gm-Gg: AZFdTZeN1hLRG6fAfdF0NVnsyEXJB1EQNk6/QgDz7+LHXYQnvVdwezFeYy//nTCdkCK
	G+si2aNMTPqehf9ZNh2Re7qZvqjAYo8HxTqcaOngRZAtMheJTAMcM5sndDpvS9dkbDWgZB2axm0
	Khi78qwM+EQ0MTQNo+Kjoa/qRbpXM9FC7gLTw1jUEYGHxaJjpV7aAGWYqn8/zUcGqM8ATxeqDUx
	l1FNPiXFs6ySV+a9y4O5XpYllF/C/KoefxHsgELjVs8r9TJ58JzsS/te8ohXBT5ocFaEbCBs750
	IUnxhiwc2XUosA8Ar37qxnoP6uffa4EZccyfpT6UAKAeRYKsi0SMVtP6SAwb/P8L3KeC3cs70mI
	ROmYo1kCl5AJvijpJ2oWKHEl33uL5CY/vay1eMMEDGqeemzJ48ZuaTutdYIrdpKvMYuW3UYvlH3
	Rjc+FA
X-Received: by 2002:a05:7301:1a85:b0:36a:79cd:12df with SMTP id 5a478bee46e88-3856fe5ae43mr36595224eec.9.1796139171554;
        Tue, 01 Dec 2026 07:32:51 -0800 (PST)
X-Received: by 2002:a05:7301:1a85:b0:36a:79cd:12df with SMTP id 5a478bee46e88-3856fe5ae43mr36595196eec.9.1796139170826;
        Tue, 01 Dec 2026 07:32:50 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:50 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:38 +0530
Subject: [PATCH v5 08/21] arm64: dts: qcom: sm8250: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-8-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1147;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=GbBlFzcl0RbfTAgNexak/oyEDWu/ctyD5mqyQhwg3ko=;
 b=3RahCnBuYdgIbUKldEJGWwnWw7cHX+uTO5SHJSGNXbji+LTYjwAgO8ZsOfAtdzaKInyKP9C3w
 kF0XTfI3zaqBL62tl1ffzD9GnllOL6RyTNacA6EMtrOXfA9nAwqaE/s
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX5eUXuhJeGgRW
 jveqYqVsU2VgA9EEqmV2/PFG4AOwWp1hhKMm5fxNIWtVWI9Y9tXKbVZ8oqQMuoQe6bXfeiP0P6c
 luNe3nlBP39DfKBjZVHhLeDX30IhfN4FmtEIOjLY3w9WJkXr67VcmHr6rclH+wAEI6AjOfOHKkJ
 OlHByuer9Mr/U+4vCJwbABWPIHULa2uWV1MwQyozWPQPmAIDh2dWSm8AKwBUVTBzGsBkaGdrKd2
 z+qlJidg5aRynMo41n3YTJX0fwx++5SBjJ8oeaJM12fdmz8DKUa6r+JpkqNkYgWmQeI/KSjLcR2
 TIa+ROkcgsSkFOps6cCIYPBMJrx1WRUefNx8N6nnwAKf5JpXzhaVuHnzY88Bp3t9N0TxLyLQJ9m
 w5tvgjIwockx8f+YsFPqpmcbE5RvWhxAs3zO+Zla+JxKZTbPVlySzIG3rTi8q+sSiUU+N2R/Em1
 UMBoznrahLO89Zl/Tsw==
X-Proofpoint-ORIG-GUID: _7gotLz_JOxGR-rnsPg3qrqdI7c6xgBT
X-Proofpoint-GUID: _7gotLz_JOxGR-rnsPg3qrqdI7c6xgBT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX/R6MHbHxRlSt
 BUit4TlAekTRzzVgmPRnH0LEiJFT3x3ZRRRVeZQIMq6WWnbcFuxMA2q7SVAHgps7Vky1c7vM8zg
 VhwU1efbWr/EpLDGa/dPXAOqu53ybOU=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ee8a4 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=IeQ55TmpMpvzCWFLjAoA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SM8250 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..3a368ef7c22a 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -3089,6 +3089,8 @@ adreno_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		slpi: remoteproc@5c00000 {

-- 
2.34.1

