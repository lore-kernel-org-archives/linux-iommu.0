Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139236;
	b=DiU6qNsKwJbc+pLQZ+fkH6T5xLFO4ANouNKfkzNJERs7ZljLoJjRGe06tVoLHnWgq33B
	 aD8jhERA1Z06bSDTpfVlVzuCFTeUF1BOpzMue2zDrWGOBRkRBgoJCHw3JMhytESO6T2V4
	 x7HPXg7/y9ZAbBcNvBIQhRFVgqA6D1pl7BcE5mhUT5MvXnPzzAvBXIguE4lA0UjiFmJiX
	 qCE3W6a6Rdpwa6F/sPKKBcDGXhzLhRsFURAzCZL/4Vg1jPPxnK/2xnyyyODFIuRDS5A8V
	 66wIjPwmTnuQT5yrTk0kjP03rparH1QUC8QjR41t73/5bZNR7yUh+qBrprTSv1VR3rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=;
	b=G5MlWaBk2Nl2L30/iCamdHPczCb/0hosZJkI8xhHJL+sL70gJJo9jEduke8LxwCw+PZ1
	 GDfDS+s/Cv6PgAZYAf1cjYZJDQxu0xXHnOn6LEaUrN2SIpmMj1M5jL3NNJVSiDQgpAewn
	 PPebcac+2p35k09Tn+KbJEg3FL2734ldQP6i/2JlZRMLqSVGth/zqd1CCJINpmTmMERgf
	 yR7lKDRzYC7aGaMv9vXRcammRmewZG7loNwr8AbrHMG2UkJZrVOl1uz8aiD3cSeT755G3
	 0QcCQx0LrrO81DfksmaLh0KfrlLeRDxLxL/bf8IG4vr1EcM2pKEgkU9m0ti9kWvjXHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UUIOb9PE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RoPdEg3Q;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DE5606A327
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81DE5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UUIOb9PE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RoPdEg3Q
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6mNt085556
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:33:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=; b=UUIOb9PEjBFR0Htt
	0QJ3a1Sz3lYw7rOaMO56KpIu+BzknDL+bG5nTDQsAyngmCTjM2wHnt22F7OzmPA/
	KKgcTQehBokZgwipVJCY9T9QMOZ2RKdQkR0cyPYN8qW0XkYAZ6Hhvfz1/xkjDOMb
	ibWNSyVw53jjiNHojYIy49u6WB0d28u9zj/Q9imE42wDc0S13c9Eccv81Wmiwn6/
	O9iYXtRLkGBWCXDgLbYG2Lwo78gpOh+ZvR90hdJlAVo9jLrpHMY/UEvJhZ0ssWlz
	H2SBY2KXyOh/YWa+9ban0HGbs2gHySlOLyIgo4PmigfP/myhgYITQ0xJAsTZvLah
	6V7J7g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw793ex-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:33:54 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869865a304so13700050eec.0
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139234; x=1796744034; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=;
        b=RoPdEg3QQHmgMHhaHhFNeOXWZWymqmASCAkinp51xsV3R3d38l1EPyz3Q8WvZjELw4
         DofvbqNq1EEkm9Fwkvc9FkFV1T31G/yxO5qgIJRCJcWNyXtmTN+fbXzEFcko4V+h5jPY
         mpmj3OARR3UDU9dPOWsuveuM+aJyF60/2PhdATXOhRgXuqY5aOhFCt+9K4y7tb7c8tmU
         V5hJJOZI4gBixTO5p7Mn0W/dfDv0plbRaS8LDZ9mm9JiISwmRJ1FoX586zAZZTD4LVJV
         ztrvrARh0dkmnE2DeBZfRt5m6Ea15f5Y1O0OCW3kDadPTGqGkQVmPDYPV1ty+tbmwFYY
         jnYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139234; x=1796744034;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=;
        b=qQm7o95vQg+qhRCYs/t/+Hc5NfDAQ2ajROq9LOP51nGqzcjU/ebBLgxQc4VOaDDub/
         4qcZMJW9dE4ay6mOxRSD5KeEhD1yL/5QsNTdIPZx5/njW5KCFFP4W8iJW2YJTq8PXmgQ
         yGMGr9u5dyuQSyLL56KUnIcM4Jf8EZjGMWV2OnfFz3QdMII5GI0SmaBMpBpSqYi6ZPgW
         a/yngA882EcMbOgmzYe+s63GozozFFWco5TKc88Sb2Y/t8TMhdWTeF5p2UouriQxv9e6
         sI93B4mxdOSU4GN/zOVsQN7fIiKnMoSw+JWmLXBJ2UDykadRsl8BPBOrj5DmOnHhUCDr
         WKRw==
X-Forwarded-Encrypted: i=1; AL+hErGHbv2f6RK3X9XvLa28p/PJg18diZSWpP77msyKv/bDCAAKMcYuTvX2d3rJlUt3wikZnytLHQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+9FBdVRfiOgB3suE8UPkYVNJWFe/XMJP5llRTRl0ZtEat30Jgc
	ebf4BTjMgxGX54P5VVQVpStHqFBQfpu3enPUz2UGuq6XFOdd8YDyHe9wwHLVlPJxTNAMw6hd91s
	LK3oTunQJXgBNDIJFA8A0v7Ch5pHaoHbMZ1jv87bCDvKP3nQd4iGj8bhrJXXQtogm2Q==
X-Gm-Gg: AZFdTZd6tKOHO9wjhQtncGz79AfT/hXtXZC1mhg9CAeyCZKq6CLmU2J/qerlS0Flkzl
	2PcXDZxn7AQJXJKF4paze2DUjanINKGSgXh1DM3pH3iLmWYRsLETHh+71QXfddZ6L8tuEJ0q2wL
	DfKlupsT3yjx42sxSVYTud61z3OG3SrD+U7W2wEpoXCA4VsUvxPjqlqLufPgVErRAg3Ll+UQlSP
	WGC4az9t02hs5ADB3hwj59xMYjmkzSBe60cYhlfBKrEBjswWGE3zQ9fL4fxfaCTedCJtV8OarHr
	h4jaKbMo47mRS2zYl0Un5wLnzYYWzTxP1DlaUI3v223BUmb8rlsXzbrNASpcVwzozZ8crKjSOrF
	Iq7waKtZYN91ksPqZLow5sNJ7ZgMGCMpicsFCPLHylwvdB7Y/fqPHHCIW89HahLbywq2VGJvCpS
	c2tJC/
X-Received: by 2002:a05:7300:c695:b0:37f:73f9:aee7 with SMTP id 5a478bee46e88-3856c9a6408mr39102557eec.5.1796139233225;
        Tue, 01 Dec 2026 07:33:53 -0800 (PST)
X-Received: by 2002:a05:7300:c695:b0:37f:73f9:aee7 with SMTP id 5a478bee46e88-3856c9a6408mr39102519eec.5.1796139232574;
        Tue, 01 Dec 2026 07:33:52 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:52 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:47 +0530
Subject: [PATCH v5 17/21] arm64: dts: qcom: glymur: Add HSC_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-17-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1168;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=MH67vGYtZeDG4vbmozWQuzLgZKpDjlsggFoLfYwvIrM=;
 b=4khh46gv4+cAPCguP5E1f6V8IhBIenffTHQzt4XBFCPKnsfkPPt84G4LQ5Vp0Wa6mY/hPpwjM
 AX2Z0zTDPYhAVIt+BksK4zsHt3bvj3bl0Mf6OUVOiyD8L5n5bdZp1I/
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX+fEHBze32H2J
 vppJdK3oQ/la8AOxof+I5co7hRRUySRYCMaCgF7uFVB43FKh9m5aHEMFmDXFyKAuiBI/BRVpiR/
 H7hsWm2W/juUZf1aEnBhL5CF5t9vlUK8kYSdnQ1oXD6oTUvOhXe9WXFsRyrRzgovj3Y+zkZ3JCw
 /TcxDBWMD4tvvb5p311QylmPw58dLDh8FlPemKo22sGtNhGgsPT4lJHIYigaGJZjttcoxNos/1N
 b40p4UvjL4+aLkI/wJgTt2ZsNJoZbL4Dmt6dWervJX+ksPW303rL89p0z92Rpskvi2YcGON+ZWC
 M2TpbBsdtu71krPL5ysagPr6uGAwsGWo0UIFMDgo7/50IyAZwY54t+rsqJYs8mLr1KZAE2Auzqk
 VYIfCjnirvkOiWiZ2Nf1MQLmXGtmigaYX7lyBMa05WEJOJpVmLpeJt0GcQzGLycm0YssLnRHqtU
 GRwXbXB4VWddZE9Bf/g==
X-Proofpoint-ORIG-GUID: FBy5Q_W7AKi9JOCOdTzYlVrd9ZXK36Hx
X-Proofpoint-GUID: FBy5Q_W7AKi9JOCOdTzYlVrd9ZXK36Hx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzZ0vGaZwx3wm
 0WflYG5zlJp/QM/Ph2pG7I6F/eEaBkhjEL7PW2yZgzX1o4d4hLvSwC1bpxkGDI3NpmcAeMfr0L1
 tenvqUIcT1asrPj1Xh728YV5+QXSELM=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ee8e2 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=a6KFA2mGowSrcUvabvcA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Glymur the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on HSC_NOC. Without an explicit
interconnect bandwidth vote, the HSC_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 165dfa11f17f..eef46433f674 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -4497,6 +4497,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&hsc_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		ipcc: mailbox@3e04000 {

-- 
2.34.1

