Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139216;
	b=uHMakrNOaTENBsiMhKF18SSJ0SsJV/2AC7HUrf4uJRFwVtul1CnjToPotsdvb31MAOvD
	 +Ck6aoPqtxRrypcTjtCwVCym5F5Lc7XbV0rI4OO6wi89EE0EJmJfQwXKWjN6MT7N+9WXp
	 Rx1imbHFYPeanqKL3+4TEIsjC4Ps4HP3lKhbMOSlXDm26/6/BI5lfoUZvQElx8zlvhSmx
	 /tiCC0Z1UaKS8aPhl4Q5JV8/DiyrX3TvgMcfjtQIVLuQ8ZZbA9DUG6yv11K5vAwo0BNZ5
	 ydcqWHm16FgR6zKUfy9xnI2aEPuyf85zY2J4Z60/kxC1ckwgXIxgoJdpUIWm56iPB8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139216;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=;
	b=3/IM/+vYVYbDn0m2KDqsR2pCxAp06GZCa2fDLqGAlX9k96fQVIZQL9d+gFMnxngLGIpf
	 KQ0v8uerKHDNSIBOG21OnfV6csPInsdvitUA33hOoHCcrLBHUdy+262o0/80uF57Yw4fx
	 eiK8sdCKCxGJUjAmaxyWXt2FUSXpEHDq8pjbThronduNWkUOXfUp+Jbf3uPVGDygmqPyn
	 RaCHlXaJYxnL9F4v44+PuEIXo8P2hbdORktUnAmkU7tebGYvHbflIExyMDJvCPeEAUWJm
	 HP3bwlwu4s3OvKKUQsz97WL05eLVLaa+aI7PYgZqIjheKWnUv//NW/J+TE22zDFBmvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JzGBAQt+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hf8Go3Pm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F7F606A327
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F7F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JzGBAQt+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hf8Go3Pm
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6jRL1996718
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:33:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=; b=JzGBAQt+lVFEUzQm
	IocVMNow5W3u+uqFt/KXi9jsRRN2Kw6hRxboZilSoiK+hbEafcu6zqmfU3nzvGei
	M/lFs/ybYG0ILvyaHKY3JOXKpw0lfj+P1wHJ98vhbT3r9Fy1XNWK5S2UCQaFkHlo
	8gsuywozVd+dl5ixxa4bv+bj59sW+spX/j0I670tG1hM+u/sIGJmrnKP8X8KjNnh
	Vk3NPbw2+Gil4LlH3SxZYUmCykUiVLNVZs+tJLB7pjdtssYGxIWQ+wPicybRvR5e
	dwh08q3g0nxbkOWV8C11tMKv3Bo/3dXxx849F8VE/3Idd51HIoH4/DnSNM0gTu5r
	l5MLNQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbm070-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:33:34 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-375bac6bd21so11284178eec.0
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139214; x=1796744014; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=;
        b=hf8Go3PmsUDnvR/9WtH5+r3uLUdYiNR/cf6sCd+tw47m/SAegLt67P32Vj8LJkl4eH
         qbEcbuXFxawYr5Cmeec1tC8GNt2fToxCbLP1w4r/KLhf93mkhhydMt9+n4KDpCZqO6pp
         A3GoJJAsWqzu6PSPwD7t5/YmuhK6Spe8Ykw8Vs8k+8yvxJ3xFHvdt18yCww2WmEgUcBy
         WeaDHI7vHXDr8jUZzUNnC/PfhndeAqikz+OqH1NXWMMtG1N324WslAF0PwYOud16GW5N
         CWDD0l5msA3/MLypLjzaapKhr5EAMPc62lm3Jj6Y23zzX4s4rPx+3jzbinraDZ+FF8oJ
         YTLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139214; x=1796744014;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=;
        b=c9e0vh/0il3WRb/5tBvWnXXQz6QXQbk3nQrRRzq+inSVQpAeVI9tvHhDpVAzxT6wte
         m2SgRlc5Z3fjmOj/LEYyTrjMWzFPU9UOtEDFosEy9qYP5Oq1vVNc1xW7Nu6LCK02QY75
         pNzUFW6AWF4zmem5M+rQRnRrBh78eZxjZyjs3wCw+QQ4hwPpZGJ/VW/BC+zBqBXa9E3y
         /RUWqScw2cGJDEIqS2XdS+8UCfYl1bnAA+QLrZ8uc5zWtSb5SZMwMIsdyIKR9TInmrRf
         +sYO/TrImlA4fPypnkC1Ym0s5ftA0K1dD2wZBvuZOsYKEZphHcNlhGMRx6OA67p4+rrs
         0j1w==
X-Forwarded-Encrypted: i=1; AL+hErGcncI8Z9R9wrhrafrSlGeP76pLi3Gop9TND2N6FJ3s/EbJh6PI2rZz7otNzCdum8FphXD71Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z/7FS4O/MbT1b5BY6FNnLgHY5TJjREVfzdavRxBRjDlv1bY6Xa2
	1vqX65+D/CR2/Qq0x9fE6LKC5d1GxlIqnEHk3r9tle/AbeIvRCGmQEzXChYLMxIRivLlZSBWA1o
	iO5hS0+enbQlfVg9Hsxi4p/RFkMmqkgIC/m+Pb/sAUEgabrzvoGHUYBK/pnSyeFitGQ==
X-Gm-Gg: AZFdTZczqKf/eow0J/bw12dwHr7LBHjvc1uEXewiNlvNu3Cag6bNqLhui67lyb4a90a
	HHTmA1e/v3TxyNmP4szVc8VTQVe7IbEcmsJAFK72/HzvvWI9hMix4JZwgdId0VvvCufbNqS+Jag
	kmFh6d1Az17BFM9I8FodirPaENkWiYPKb8O4d6+gAflb3WlOjRPm2ikZQYJJInp8/sMzhGaAKwm
	aY6KHz0elWLkUDhKq0YWiWb8z5HqCwrmwjPiaad33h6pTSGSNu8gSOCWZ/GX/5P/zh6IHvYVrza
	FBKR9qcmsVioFj3dGMz/dChbzV2ig1BoCyhrvi502QZxyCI9/CuyJPFkHav2kqkuT0r/bYE0Xu9
	4VG4aMPtG0E8Yer2g0oRCxXyy427b0VEexJc4W4UQcaZyoaf7QWs0AB5fZe5X2EP14IC1+vnElo
	SQr5cv
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr52176263eec.5.1796139213817;
        Tue, 01 Dec 2026 07:33:33 -0800 (PST)
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr52176208eec.5.1796139213095;
        Tue, 01 Dec 2026 07:33:33 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:32 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:44 +0530
Subject: [PATCH v5 14/21] arm64: dts: qcom: sm8650: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-14-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1152;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=sdwPxWmUJeooZGoKjgEuXb+B6GU9FTvyWXYbHS7tH60=;
 b=rqGyDVin80T2xulMuOAKbPyniG19D5NmK7ZO6s/w2Mqum2GMrJl2NdYvdKXzUorApbZa6itVA
 sP2ynNdHDbhDZvbmKPI8SaIHk1J0SftkCDd7fHOUcjTJdHpjAQ17Pjk
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ee8ce cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=LWIT_UWqXYlThNCXQxwA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX1M8l9qBi1PP9
 oLqdWMr2j8/e8JYQRI+IrngPoVAHS5SK+WSBksnhL0aSwPBZfpFQA8HnUlju8R4/Z460/WYhYQm
 U7W6DHxtdc+b0vF4WnzFb76LpknfJ4I=
X-Proofpoint-GUID: N3BBMgImRTKXQQsD21ebgvGsQ3TChFHC
X-Proofpoint-ORIG-GUID: N3BBMgImRTKXQQsD21ebgvGsQ3TChFHC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX2CX6pB9GJF8a
 kIZTgKaBiIqP09lI987W/f/nt54icCI0gUmKLs1gp86gd4PMa9Pv/K45iEVEvnnwXr5MxAgpt8y
 ZL/Mxrk8zE4UjqB/xaMskhb6CbdgLXwdFCmGhN0rcPTsobui/8uD03d4b5Y8pW/ed2uEkgrfrdd
 jxMFLqt2luzZaRkxw4XcSz60SGo7cTVa43TcnluMzQgUCL4acr83tPCD6NJo/m+ISkaOu+3s7IL
 x1tx6UDlTA8abHgBasOA4R61+Uo+czKP+1bAiiH41zEbX7ZLb1dGNwAhNwKc6Kocg7RSYPE6vhi
 MI3JESilhisG7f42VX1imQTREPkJm0ZlUR0MYWdegU/Pfc6cHms3j+AMHZCi4YQRGU6JP8CkPdO
 kqo1Rcy2WgQohq6fk/Wu9xK//GmG3urAtfwtXG9HRQmlqre0jooePMH1+yb+6jzsLryoeVuNqVx
 Alr/3kGX8h0r2KOIDiA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On SM8650 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index 5a030f9646c8..ecd051ecd680 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -4413,6 +4413,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		ipa: ipa@3f40000 {

-- 
2.34.1

