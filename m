Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139261;
	b=g+G9JAiIsPSMW/L0xs4BWlh4zsePX7hdkOIekE2tji49Hv2fLhBVmvr1Cr/jDbx3CdkS
	 SigSVmdji40ld3VIFriB3Hyfh9pCrcP+9W/4pYgEOSv8Y4z13/G1T9gQpCUMsASxSpkK0
	 toh6DQFgOZX0HS1aUN4U7Q2uXBlY4kJGXFhc5r0Ba8i0p55FH21fZ0inDBJCCtyM9Zmqc
	 A8QxEPLALyJ2wiO09RbCXHf/eY6WA0xo8S5rr2K3c+avKlsk3UHm4kvu11gDJsyLT3GZv
	 xcYP7YFNWPGthJ48vimpSEjcDTYd119qIgLrk0LZ8Rn/jo7h8nyJ9BsTx7lWwvRmshQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=;
	b=hZ1+F7N6ADzjoda96Q8v78qvcJr1R+NhGAH6v4f7gfmM0nPh9jlSuEJcUdjo790cqOUG
	 Cr79AhyorM9UJsvlk9dYDa3xXzS1FvxPUhLMsJ9sxiziWb+VwVz5uEGCvwlUnE3UQcZRO
	 bgiSKW0EkYiaLhv7cXwoJgVbWCe1c6yA7wre86xnuPykD9OK/qA7BhD1RjtzSfvGmT891
	 +QJpT897Sr+6WbfaSPDhbyOa34ilj7dqDzKX+781zWRFc8HUg18zLkVVyY+gWjbsza0GB
	 K/yMhxmQYoioImy24b7mPXufWZE+zcVX6VhDvCp+jub7egrI/mR67YH99I/ccMn+Jww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1Jdcllf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bmgZgRYK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8199606A325
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8199606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1Jdcllf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bmgZgRYK
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6oQw1996827
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:34:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=; b=U1Jdcllfl9nLbESK
	wB9sZmo6NdzEyoDSeAWSLqHzqIaOe/ztjp3hIEXAQcBQJ7GHjT/YgDRTRnHFAk9s
	P2uR66gFjhCN/Bv56q9Kfw7ONGZ+mVvXlUBtuJ6zDQpxMPnzZF74l6u6nNYLd7Ee
	fP6yLb20j5UJqUb/t2ZkTRsr9ZrBQINKcncfrqF6lQ4Fo/p+6YqVbd0mJecfs141
	KqwSN8CWDGvXikJws1jqRtAy4KKBdq2LXrA3/adeU/ZpK6y4F+FqpSPdziSUBDTV
	fgd9fzqYvOHlCowpM4DQeo8UlgMxR/HGvapHHddY3KkURwDAXavh7sCiqXaL53Fi
	rPFx2Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbm0c2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:34:20 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso13857074eec.1
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139260; x=1796744060; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=;
        b=bmgZgRYKuCxOCuD+lORp20vazVcrTX68UsUSmu3MSi6vQV/gwLsemh0479wgLV3faL
         LLyOybCeUWQpKyvubHCJCM3hWv5zcn+5AKyR0qJHDs6yUm75cQvfU/Ufo8+cfu0bySWA
         lGVkbhgVbuYJgrR19Tx2Nt6o7mh1EUQH4GUkq4+5eGyJNHiGEMbTxY8t7m3IJZxksar9
         4suqvyGSoCR9pSRwFXkYOd46Y6pFRLjIr3sl0onbnW47hoUh/lCJUihYPyis187iUcT3
         hbv/QoUEJR0YjCXtZ2g4GeCPOIdLx1pU0/17OhUCQZuSLMWr940oZCE6wpcbol3tIhtG
         JZHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139260; x=1796744060;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=;
        b=u6UpOWfYPzpl6QnFY3QaQgqPhSxfkumerpvnUQq2F/E2m4QMrAIHblVIsvLC9YiXbI
         2w6cKwcpGrrupVj1QoGvSXxFJZ6tnLEMdvPS+uKCgEaPGrMNzZ7aBXxR6SQxgoBGWbJo
         F48ArBOt4saFpsrIRI34QqUlPaok8kRqJNohD3ikuXJvUfqmHbl6YN94nnRw95g8tZzU
         VpC9rD5zTrJCI+Zl2SmiWqYg+DmI407pmwoXDTW+yd705aFjtdW51TcX1CUpmSd3w4uT
         tvR3dEJWZNJymMvBS4N8hv4u43ASTySYfibL3Vpq9eSJ7Q25y42AAin9JG4NCp8AZXo4
         TnFA==
X-Forwarded-Encrypted: i=1; AL+hErG+upjq4gxA4TE6RG5OX3xIDM8yvJnJ64Y+dnAH0gk5Z2j0Ir0JfKMwwtXWhtJt38oFrSRtVw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Jz0NbgB3ykTSv2956D+kDB4L8RbWlPR2p01XbFMlyqLnQQIVZ
	Jf2QqAJWz+C9pHd+cCrYfzAyKlxcfb+q+iR9DmSTMyxyQvLfhLDPzFTzr3dF76LdsGIz+boXkg7
	OsgdTHLO8YoNIgc1qQnlWpymDr1vrTjRhgKM1tU91SLWo/M06/DaOTBwydtx6iJPo9A==
X-Gm-Gg: AZFdTZchdaAhDOjNQj5Thy1MCalvZ6ac7dYyZu3TeS+mZEA9bi7LGTaang0ZahdolHv
	5OM+RKAesjSHhDVdbaQ8UrLc8dDmq5X2zQuM+0Od+sGqwVdnsLXxQbB2pSI16tbHMOJojWwjdzr
	d2cubAv64pqbTaL7bp8mF8ANU8fsMsuvwgpwapqId01bsdqaRNlhXYWAA0uI08aZRT03kOxKKoU
	sEuipDLIooIRrd5l69MTpra3yRF9pj8rArwW6it5lLFs8H8y2EcP6bR2E6b0skqOln+xG4YRDNw
	JdISTB41MBOPGATCjIOwac35Py7+VThECWnuW/gy3ryfr+fuO7EBUHLU2TY0NkIl4/PvAmZgO1E
	+ChwybWZ7FS9okCBmbEzbMJWQL1LO7Ea/R4UFnrMq7E+ohek/FKHvGmOBGYT+J13US4s2M8Q9w2
	uqdk24
X-Received: by 2002:a05:693c:8642:20b0:386:9e22:ca4c with SMTP id 5a478bee46e88-3869e22cc7emr37740062eec.35.1796139258867;
        Tue, 01 Dec 2026 07:34:18 -0800 (PST)
X-Received: by 2002:a05:693c:8642:20b0:386:9e22:ca4c with SMTP id 5a478bee46e88-3869e22cc7emr37740003eec.35.1796139257989;
        Tue, 01 Dec 2026 07:34:17 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:34:17 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:51 +0530
Subject: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC interconnect
 for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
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
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1058;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=916HZkghFAP93rS+Z12/kp/2/Tf4T1g4q6fUmpx0J94=;
 b=BvmPZfGMQLawjI3b8xfo4+qAdPz6MuFanP0GZbDc2prxtF/TP/4i4tt/Gf/oDePMpWGAB6Xia
 2+1qXlOK4d8DcT+Tf7xQLqJMasJBswCKMWpirbOAScspxoo0+45ifYF
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ee8fc cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=kG0iW9uiJ9BVmnksB5QA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX62dY5ODk0VLt
 bzAgaQlW4a15DmAI7B2q1ign/hwYZarLkoqr+AE1ptDno0EPVFQ7utQzo7ZO26A2i1TWHcsiRjn
 lafsac4vRryv7LWjnBXxnLuoGq+htUU=
X-Proofpoint-GUID: jz6OS5wv3XbQ800f4dJPB53H_UKCCBBu
X-Proofpoint-ORIG-GUID: jz6OS5wv3XbQ800f4dJPB53H_UKCCBBu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzZjc8EeG1434
 HnLhrzjitAkdLzRwbRFF9NHQquBprU02mtXnAyGbA8KlJNoJ0iOzTZKHF4itHjBMEK7zZ6H9Imz
 pMQLk4ARtErnni0EojeJeESw95qBW8vroZHOZN5zRWnf/dz9OjlVXVBIgJNKvjdkTmnQeIZZgAp
 75QfiJQ0FcNFCVaVMeSpEG7Xm9VysXrM84UpE1Y7Nuqn8iBp08M95fQeywHU0Pn8mMPsegM24UM
 k1eD3Z1rhluYgq2frH3KG8Y2uXHHaydQdKC2u8+HyeS8IAzhjigwwaXWcIXCuRZl4WWZUNp1P+v
 00QGtMRbjHMUR1qoBVYCuG+jIfMRTEFK8fwyNpTc2Vr0jbCHhpf6NUJqXs7hf06I61PTmc8+lNP
 q8szjxeO8Lb+DyDH+GBZW6rGongVJnwGDF2fDn/m2zRASRjCy8fn1m+KfTFjm0Uqm15FQrFEnqb
 t2rJ9OaIqyvldJ6d6tA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..026de638ddcf 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -3410,6 +3410,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		gpucc: clock-controller@3d90000 {

-- 
2.34.1

