Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139189;
	b=hlelhd2ijWJN861uB/z9zCftn436Ng6z92d29UC7y5EKTqyoI6pF5peBx09dF1WLg2jQ
	 AYNVe9kd2cBlh7j7iVUUtHq2z9YLi7gidsCZ1iuyq1kAqlqD2viAl73jJAMnyqvSCtNXJ
	 3E0+9OBl9IvPKThJJDpaYr3y4ET7FEWUY790vt7KVDDVO3FLHdQxHhU4W+WPJPJ/xHNx6
	 GYYAqrOOHrzkiR83bXyLxRg4rHhpK5jvEwUrHTk0fIDpLAG3Gn7yC3JjfK8X/5PpZea6M
	 h3bW39iEKID16QTKcKoJy7VLAmDFgV1RxLfM5WTnM6e9HikSle2Uo13GjX9t2wC8THg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=;
	b=FOTZzk36EKPboF4oDXNZvEM26CQcklalI2bKz6XSgWjXW2Li929JJByRz0liQbV754vE
	 5ZL1qmKRYRQpQ5L44XS3zzoPYYy5gcCdilVt4GuLa+Fi0pNq6dJl6ToSg9Msw3UpuRhPm
	 km0HoouYcPLAaEiHZbSndaISau18VqK48AsMP93KDUpII6HZ4kYpnu/r0ss45kjXmLZ3j
	 D5YAV4DB3Caj3UisIB63CJc+kXl+LB2D/FkCjzCp6CSDUi0gMK3Nnt8sCMuhC/rs9bE6X
	 5Lz6CzAN7hUreXMtftu8LGpA/TIMXbX1qIEPcBcsvuWueKb5DMBcDS8L4YKsv1LBpbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RGNB+EAI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IoonKlkP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B404606A33C
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B404606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RGNB+EAI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IoonKlkP
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6hFs1996641
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:33:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=; b=RGNB+EAIrRs3qkbq
	WSTC3vZFWKoln88MXTTqFhiJr6CHvK+8jxuJ+kbG/9tyQI/wqKvYNxp+0n4TlHAQ
	JS4DVgopFMFyavYuHWI2qx+eHGgChJJQWVamvX8jca+2EurLeXerMoQT8Fd7cmxj
	A04Xp7kvf4DglGMor/fAOkRiGAVjYEH8NGNqQZHdBPxTNvFvFS0oT5D/NrAs1Er3
	zLb859UHv7M4p5ymk3Xnu9irQDwprjNp/tvYKOv0kFF9Ptlkc0stQvCpsE8iMiAD
	gSFzr8Izkfc1cOZKtCGZ6FMfGsTaOTWo9bzlO9w0PnlWS/rLlGdzsExxXWpXTndG
	GnI8ww==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbm03q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:33:08 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so9432972eec.0
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139188; x=1796743988; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=;
        b=IoonKlkPxaB5cy0jrum5aB143Gs4y/CjCAESxoRcD5DlKqs9NTiAVrQWRgb+OFgfmG
         UjhKWoHe+OxT6GDIl643mqgAgnkot5wTgH8WgCy367NmZmQIA6Ag/syiZIMSqH9Bng6p
         5dks1BFbrZ9LXAWWouFNamLFu9Lbmb2620UdlprCJ0AdgKSY/0+Y19fwUfGCHyaagUnj
         FnOd0gNueXg2OFbYNqyansk5DCo1FQ9NDFvrZpBXSN+WgzclsxYwYY0fB86/8mssn4WH
         lWfcW/XwNb2zwcFZfyZDDhbklxfwQLwAFbBYIq24r/94iny3Z53UVV5t0DpHgZ/ax9Oz
         /jlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139188; x=1796743988;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=;
        b=qoRHS2Ek0VQeQ0/5PSSW8zOeZRKr+2kLeA8/kBtglEIrfgsmSHEXcVWkzjDeLaYQiw
         CzPv4l6MK2QcgsUBGWlS/1WeF4j8BGVYZer4F8NNv50z8KjQHXYwqddOm7QlPAZCfKv0
         J8PvxuKKuLZr5YZJ+/x601I3aCNNZD2V41Lo+SDO4A+5EOzGTquL/sQzTesH6MCKH1ed
         forSpwKpO9Pw0cmTRRR4RKC6684QCtSDJYuNJmFdvqqarSXrp2kf0LKZu/EjBZhkohKX
         MW0SqasL3gKrR72Xv8QsojoT29np0l+cz4FUvjFMGwoKwykkrJoH3FNtUUzo7Ie+chrU
         HHkA==
X-Forwarded-Encrypted: i=1; AL+hErGgRY/InSVK771Dh96bzo0Dp1Mstp7ahWMBrr72iEhVkwI/yZz0UMJYnkkZY1CSDLQEzRqSyw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8qZ7YHB2XM1xeyamDPWJgEFHJgQyqUfDqnDceMtRT4Ptbv4B2S
	CwWXq9O9t+8PjSLwK3WYWmudVotMhr5+Kmu1AERiHamoyDO+HqBPkV934XvvQ6ezmb7ClCl16jt
	khPS/2jcsukrP31mknyBTOnfUn9MYPyCw2oJnBg7FZGUC/DYCAN0nEKkr7dUF+bRLoA==
X-Gm-Gg: AZFdTZeLR8v+eUStiaF1Va9lgAVb58E7R/qg2VNXUngPEurWlE3iE9MtaDWwWRPsXWq
	jZ4dwd7eHK/pNqH8vuhwZ7kgVJZ9H2ReuPQig6Zy7LtXzY+DoYDJbtXkpILm8dU3/LvLH2cDED5
	nWGdqx+AkpWDN11xyDSLsd54MKPhyaGLlBk6zHaKQs6a3/N/HR+vY+z6M/kgkW5duoY6zl5/T7q
	vzEOYIV9WfcmiyEfMgQqhlOCgRXYGQA+3CiJQDp40nIrHpQxfFekplQCwO8gI6cV88olzanTKM8
	QUF5b2UoIVWB5fxOoUBSMNIfy6EUPW0ryL2rm6+OuyAkZtVKDa6ZHw6OxMMQaBV3tyAZ0EsSTWE
	wWhJ2DLn5EZZjqBRs92gLeHrhBLy/BNXUAhqB2vKV/bCV5JIdnKhaETz28DeoaRAjj1yT03svQH
	DMrOC1
X-Received: by 2002:a05:7300:d08a:b0:386:240c:19dd with SMTP id 5a478bee46e88-386241b6dc4mr33029291eec.9.1796139187392;
        Tue, 01 Dec 2026 07:33:07 -0800 (PST)
X-Received: by 2002:a05:7300:d08a:b0:386:240c:19dd with SMTP id 5a478bee46e88-386241b6dc4mr33029256eec.9.1796139186728;
        Tue, 01 Dec 2026 07:33:06 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:03 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:40 +0530
Subject: [PATCH v5 10/21] arm64: dts: qcom: sc8180x: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-10-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1173;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=KCcMjr1u5LE3+jEq63xfrpSFdmElofczmGLFTFvjT8k=;
 b=vwFbzvNQAKWVRaaI9LG9n+K5iyD4Tj3dgIwt6yjrb+IiHF1zUCsXFsNjk2BdA10lzKKqx3cpJ
 iC/c0DWzM19BywDCnCPuQNbbjZh33oKmJQiZuNB3CibKE1GejAxD59U
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ee8b4 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=THzGGTBd8XYxRjXI8TEA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXxkP5LLcbHzmc
 lA0PDoQddkaBHZDDM6BzinJbxZ+neqZzmqKpIq0WTCujkyXBhkfcIC0nplpbEpQhgt5QAOpyMGL
 bygZtFWkqD3Di+89nobw3KsvekifRRY=
X-Proofpoint-GUID: IhH3ssMMHNBEguIgcFi04fv8RVEQvIUP
X-Proofpoint-ORIG-GUID: IhH3ssMMHNBEguIgcFi04fv8RVEQvIUP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX9tsIXoq5Q6As
 fZnjGdBMfnkHFJvCjH5V7U39tKFMpVB7etE+H6T3LsKEKVP2LKiSvEiPkuJcQRXOShAoOaao3K6
 wt9rw/foMCUoQ/L4VnunNHOHp7MM6Gy1j0HYZB/UluPKQF73qxzSPoCrcvROWPkh9tqZlRZh0Xw
 /pd339g6Mwja1Tjs8Wo6Yy8w0ATPlzKneISpa7pFm9Qf1v0UQzvrhoGuI+LWOEj2kkbyRfUxiQY
 GQSMuyK6PgBqPyi7sh4BMoYHlZyQWUaJ9W8YRlZy6hEK/kBlvhgFPwkMWiflblW+Vg29UVNMsCJ
 hqsMO6KOS61IlQ3o4fpVy6fICHehcUnU2Dsg5UKQ/W7W+97PjsADpCZ6J80NwVb03cGgjK52cYj
 ArKa1N4Ht4gywTgsozNQidmcSuSvZcktAXMFDQTmWcIUIxSBE94osK8Ji0tGFj3Xvb4xo3rbRQS
 0qtT11vLPFhHXyuCB6A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On SC8180x the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index be79608b7161..acd05eac700c 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -2410,6 +2410,8 @@ adreno_smmu: iommu@2ca0000 {
 			clock-names = "ahb", "bus", "iface";
 
 			power-domains = <&gpucc GPU_CX_GDSC>;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		tlmm: pinctrl@3100000 {

-- 
2.34.1

