Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139209;
	b=FHimZXkoprajlMETFWqybGU2HAlMxtXFRlgKCA/0EQLrC4lqWbU5f9VcEfElxirW6Axu
	 Aa10EKT8aOFZUh8TfS2gvqjzR3ijQ2t+MHFCODK5LfQv5JeU1/h3cOJRWwXzdeaifTr56
	 PdXUloLWK1CjNTRg8JcPdGPuLn5beLFcd+asytadq8OLCLDFGUKXSsSeWmJG7cJ4Vqwxi
	 Ma1wBLi9W23xFNMC6H2BgpAFOFEIin2So8bYNLvYvCStkjcS82tSXP3IErjZ9f1igwzl3
	 fYh2q/U0yKFVRcXAvwCkyf1sQTq0E4k9muIZfQWvKrsafKoYW41xqKN+fqeXgYgzoDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=;
	b=tnxdOr3F0Zeu0uUs15Z8yAIUT7MNJAzdhp9aCPxhEaccJwxXlxuAc22HM6LWxj5nf53X
	 o6DGolAxopLq8yoc8cSaiaCJ8hKCR7ociYSz4oli+lmQsyzx/feTSDvSm7xjKG5MkQYMX
	 V1qAkbAtUndQGXa4e7wgpHPQimox0NL+1cIRqY9Y6UahCIr5JXppF8nrfQrhjkr9UxTPG
	 HW/aS29rYEthCEomQR6YqPkq63mkzBo7hUHwt0s3RhqqYBNljyQopKSF3zmIEtXEkmblh
	 1oOxPfrsZGfA+BNvIxnuTavBvICYOYFSUj4/idOEoqDrbfJzXkhjc5mPF2aA0KsOfZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nqV06y6C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TOWcwtIz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB126606A338
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB126606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nqV06y6C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TOWcwtIz
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7VlX283839
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:33:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=; b=nqV06y6CbphY3Nl5
	cwyrD0mhF32cMGVycoR769uM8QwrmEBXcVSuPB29ZfRPG77L9u6nzpVPAelAXGHm
	JRvlNVcf1O4uPMLy+6fIMlnEjRaewHL4SBSelLABBgTY4NQnaKljXnOoySMKjV3I
	DPfXKmzYhG2vX0OlbvA/A9a3otxurKg0DpDdsPCbfhva3e/Svqd2gL/LthPKYkqV
	clsq+vu3kq8oYJVKAcGUlHE/49Y+9JYTpLlthFh+RU+Wrt3+OHhJt13jk/NlOrnb
	OFvf1RC8EZxzsc3NFmanXuc5lDHNrAc8rclEEkKI2lbxJ4AeSEgKmOumqbnAB5y1
	Y8N1ow==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1tgr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:33:28 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386b8624cf7so7283492eec.1
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139207; x=1796744007; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=;
        b=TOWcwtIzaCYk6iIrbZnLZNa13Zj8CO4H0YZkns59+/gA0YuZsNMaWCRRqv992JHeUY
         +maMta6Rr3lDZ1jH5yFPbO+Pr74MXDyR/n3Nbxgs3t4ZJc7VQLHeOlbymBRONpWSPhj7
         EBHYd8nltvt3xMfEuC4Ab2f/+Zv7Xf9F3RcJHD3/pkZlok1RtF8L9zOr1BUJjswbrf2a
         dH6TEf9JBt0POeFIPg+I6wcz4ikDSJDNdRRMZg3jhNcjIchT+F/RWggYqAIXpBFyhca9
         SeROmPnElXwAPGdc/ipasfATGiVUtqXGzY4OTyzDqBD4W+HyRWHZeAUgUyLrs4yUmvr7
         TalA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139207; x=1796744007;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=;
        b=bMDwEBTzXHHSjg+L1OR0vB65/wjGEdM9xQYlfSgD6dv8djTaQgNVgIjqPgeZuDTUOv
         feM+Tf9Rc6svEd4tNuFQw5fLJTOoUF99lUT1Wdh0rOyvtFXS9faiUvZ8dUVVrJGpn/4L
         ipT4ptRToRdydEBDr9mjLDUn6LLeWNW8zSIut027yxabcS54UJL2htwWr0+if/KZfnQd
         oSv3Yjy9TQT5Zlb+iv0tNCfW6yL7UXBtTh4nzOPaGdesMmJdb8dRvrkuP6rvyU2j03Om
         N/P+jXP/LsleJdQpuahSdAtoFM4CJkVRpwHcyMbdithFLLM6O/n4akD0YtoSkbtsGZh/
         50Ew==
X-Forwarded-Encrypted: i=1; AL+hErFsG8MwdHBYheuQeCHBVaDog7h8oOuaoedQJvjmqOj4RgiM6vkutsOy4gxZKodQJFjIAOJngA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8usSe6KxIGIY3PUBYMdwwZEZM8KS1OuCNhO94xJumPHr16zOjf
	4Nd63wUQtTiwapvnvXLWnBRqj+6TZ1Nf92fd0IVcE9pZ712OiCa8b2JFjthIKy1rzD4WfKt3m63
	38O217CpTAaCP1gM+CAivcHd/b1/SL1SjCmzldOav8FpQ4Ligkn7X7wHjzyLHbx2tcw==
X-Gm-Gg: AZFdTZexs45CdWAstpdam2RqFWRkaXHKMS1r6qA3BtQslANwIPLix4zlKG+9tuNmvsh
	KkuY226LAvBv9w9B8pukEmnxf27JsGJY73OWdcTryjpw+u8p9mZpmPTlpBRrCeJakV38k43AoSz
	aHgDjXP1rD63B6HB4o+VPKN0e3KMc7o2Zn9+dULdcg/dP1DrKpYsT+wn2FFnC29ubj2zORGJF0d
	P9km8JyK1MBrk5eFJPl0IAquAId8cEPMkz+6FsChR1T53fuEin2h/OqiMTRY6tUXRoW+27gnZdE
	+KDm5Dwd/x6eItR1zX5C6u1Kpv6H8QRypzLTK7qC7zxoq4nrwsZAa582wJK+lxYn45uVAgn+p7+
	jG3epoMzY8KwYSWiCSyg4bmZsUmXO/7fJ34A2tt0eVmBQPNT+mK/TV2hCO0xIPtsPLPThE5exDa
	loCMUv
X-Received: by 2002:a05:693c:8859:b0:386:b826:3f9 with SMTP id 5a478bee46e88-386b82605b9mr25810284eec.7.1796139207259;
        Tue, 01 Dec 2026 07:33:27 -0800 (PST)
X-Received: by 2002:a05:693c:8859:b0:386:b826:3f9 with SMTP id 5a478bee46e88-386b82605b9mr25810245eec.7.1796139206620;
        Tue, 01 Dec 2026 07:33:26 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:26 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:43 +0530
Subject: [PATCH v5 13/21] arm64: dts: qcom: sm8550: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-13-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1155;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=fW1xWJ4X6yPDFZqXWkIcoQtyceU7eS8fGCbg0j1UR4A=;
 b=L5SR48oMOnxRA7m5AZLmRPjHjzmQkuwIgKhTP/FAv89zmZ6sLy4qtpbIxfLCyrRm88yY6znkv
 ltopNyadausCKeNwJfGq2eSUA4rltKm4tRZeUBjR6i9loWdinwrAn+H
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: XBvz5HkuJ1hKAusCejjLgwF2YBHpt6AP
X-Proofpoint-GUID: XBvz5HkuJ1hKAusCejjLgwF2YBHpt6AP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX76+0gLo3fsD1
 9pdzHYoaJETlK4EByRM97Nzsf0RvDmRj+gc3YITnHuSx0HvTsWohJW/0eTcn5+8ySfDjH35hud2
 3rrVmkVN+7a3mstFO6it8mCh7ESUSFgHZ2F2I4tSYkfEDQc7XNnoh/bmxuTO1MEfyl5IkIlqJYO
 0VFb6Z8SayPWFEPIQGpo/360clS7zyTfFgOk3pYMRv3dOFqcvPSwqKzYMuE3CgMrM+C8koUS7Hl
 5yyqknMo3OMsnys7nNNd64lE2x/ydKGdjmskYqT50uFg1HjSCAYGZH4iIPMVXh3rUbtTc0YnrES
 y3bScw4IS57UnD9YsQU2i3YmQU3ESUxyi/z6TO3Gh0axOL7PFawIOK+61Ac/aJgPyIr/76o48tE
 vbIvavy5o/qV8yqFoMbhQ//Leh1PUEh+UOrwSima25xre/kk0rhN7PlsYO5dgE5NWPRZ/ip6o/C
 OaqxrWTYMgKo99FaCCA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX4O2mnRHRkkUR
 K/lPYF6tGKiA0CdQRPkzv3QVcr7FfxgXjH8CucwQmNRz7dBcvsWYMbO4J2saEHWiSBivBbr/cpI
 sDHoe7FLUiehMiP3HinKNjxZjmXCLA4=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ee8c8 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=JoDS-ckYLr40ggPBIxEA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SM8550 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8550.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/qcom/sm8550.dtsi
index 98deb7198ff8..88175f084598 100644
--- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
@@ -3073,6 +3073,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		ipa: ipa@3f40000 {

-- 
2.34.1

