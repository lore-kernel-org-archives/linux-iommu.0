Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121339;
	b=WWZJw/sSopOzluGZlPGA+oivE+BnUdo0HWWuJ/i5We8364bzAU0xInXLfclTx1BUQR/7
	 c1trwL8khGLoDdzkhRM2qGxuHRc28Xq6U5KDHYGPY00YQtHlCABr16zqGJ8cwk5h/6lsd
	 bK/+n0x3Bb9etnbZ7M8uYK1Xj+iit0XgLdM4uSwIMf5E8l1kwdXZyXme29JTRfXpTSDt+
	 VB+LR4rfswB9zmao482/4cldypTp+ZwOuH68+5U4aG7g4meMH9qaVT6/dzLfoFIAAWTYH
	 O3y/4r3JQp0nYYtJJSKII6oSOd8F3WSzYNQI28ol1+DZKvPizmYLt0Hbga2dJRitOsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X4Ld0eZkfGA4Mz4XcTQjqgKd9fPWsX5wk8ve1VkNVjI=;
	b=WU34DmDUjGPylRbiv6rul9Dt128D1ayejdIm5+ei4WPKyyOGVvuvgoPUl3JwFQYeG9Rc
	 c/cT6AY9J9IsdZ0zZPNleiR3IsCpePpXDyGSMW0ToyFEWBiTvdidy+WTg+dJRHsEXgZfi
	 4ilvBDoO9jNEn/S1vtUft3Jk6zJta5q/vTW/Qb/G+KfXcKLxq1/PwHgc/I60HU2kz2mtF
	 30I0X1CNNSDx7xAISEe11IzCJsJH/CL7XoUEtNC+VDaP3x4/s7lyAJ83+9z/QAxqNOhUn
	 /EYwYSkz+/gd6FQQ6r29qgwqKAJtJgdV5oIo6x9QwA4uBxSg6xbfS4HxbEnChbkqiYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hMt6GmGQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HNqJE6tp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D179C606A327
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 14:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D179C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hMt6GmGQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HNqJE6tp
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3EVQ473771
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 14:08:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=X4Ld0eZkfGA4Mz4XcTQjqgKd
	9fPWsX5wk8ve1VkNVjI=; b=hMt6GmGQItjPGHf4zHG+kzPjjwIdj8nF7x9pb47x
	dGfHQgl7cDKli+ab05E4igXtbe5vyouVLcelGvzYkDHTWbuw+RLZ9Uof3hC/DVbE
	H5BjrpQUzWEGBEWWgipBw2rZCrm6jysVyWB7X2ALohTgFQnRR6KrQot7LC4f6Lu0
	U5yRWPoBjIJz0wbOB1QcZXw5pQw/FYlEYAIQ3lCas0lKd3BKCg7hFrTEwUGf8fDK
	mhlTIKp9tADSgq4vEwlSd4JqWlwjVsrOrEYTQ1EN77VViUr/5F49goSln1ayQv3X
	+07oTvf7+QfpGKyku5RMy3rHyAaCgkFPcYO4m+G+q6FywQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1rnghnu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 14:08:57 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-952cd9b0194so572333185a.0
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 06:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121337; x=1798726137; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X4Ld0eZkfGA4Mz4XcTQjqgKd9fPWsX5wk8ve1VkNVjI=;
        b=HNqJE6tpE1wWapw3DDnixXwwDDxWbdHMS7nX/6/0Td9Q2mhSsukshnYtri+SdI4tAv
         i3PkI/K3WTSTneSD4qqu2C2imEYer90vxSjGil7tICACfr6z6Y5+t7+sYML/jYQRgImq
         QstM5vy8uicQDWNLph2fhF/XXROO3j5uz6lc0V2SaRt5qILq8dbxAOoKujxttDElVrzQ
         ztGUBSVddKq8ia/t2+V5pOX2QxWzLsVl/K94K+y6YNSBJCMLco9LQqDXN0C0wAAb7jCN
         LUKe2KwqATlUJemsNM3H+OWnw3Cti9yTbh9tEOUYA7hdn5fmnLAeIXCU1p6hYgaacY8b
         PmTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121337; x=1798726137;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X4Ld0eZkfGA4Mz4XcTQjqgKd9fPWsX5wk8ve1VkNVjI=;
        b=IWsaSF2dfC/b1hl8ssDf+Iaqgr8RIvIx1waQxFEzo7zXUBRwiwIadF6U3mttKIlWAR
         6UsJih4ukLVws8M9sb3NzJYstPyfX3qITaoPNWS2NQDROSPMRHDtsf3AwmhFOn1OZi5y
         DEZ1yH59+UFBAcGg0wzb2H2fvDn1xt1c+qHyO+E06Ycb16Xwi++gMwU5ROzo67PBcS1r
         t1Re67Vx9iEEAzBy6UMgBJ4NdSSC5rWpB50nFgoINmU52/nSweWgX4EAyF2PNkBiabeW
         tiFly5kaYepObOSsTcjuKnEM/LUrwdSzcnffsgoPjIFzsm+c8zmysA/Q9D3CSz5uS5eX
         sPxw==
X-Forwarded-Encrypted: i=1; AL+hErENNLkM8tplfuTrEiLDQz8jLp70aE0mBVyPiKtL3vpilTywHgqOQ8fW/rQV+9gAOeza83vfeg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFZYHNdeaYVYSatDvQUmdrUGESieGRHFFIGQzdA5h1lNxtwidtw
	oeabLQ9YGIMyuXM2tq2RWll7/jVj497UYCrU8sGqHAIyvofLczRLaCUrLDeD/sg8yCKTa/rzjXI
	oyX/DEDIo6AMZaKKVoius0s4QELZRHxm0UFH1nA2tNxRtQOEkLzZwBna+2Q==
X-Gm-Gg: AZFdTZdfExGz6Jks3Rss98she136v2/ceVOcfJ6YL7VSCtfMNQOCEyp1IGzEAWu8qb+
	W35P9WVzDUf1ZlxFzOv/4vb5ZdWq8HNzKyEOIQbIl54Ta3x31xeSRBr08OCcN5FUibEvLy68d9J
	3bK6t6fwlXZM2sP797ZxAnfjZb6L9Oc03CasRCu72ir0Q0lxaRrpbGAFDAP31p/iT58s0aAASjX
	buZRJHbAz1TDBK6XWlhLLQpeXnkI8MOeu8IbcJl0+Do2uDDnytVDgkU63QUPIbUlS38sRDRZyLH
	vzPhsEfRF07d9XJxeAuBzwzOV+T2oh45Hpou7f4Pbp3qHwzzJ0IWpt6hEJqx0nUSdBvfoZKfEPa
	T6lC1Bmp/myapZGVTPzR4WgUr6vSqtREQxsA+uGOLAdQgq2bciZDet0GAFGEFyDnXpeBH74/yCs
	kD
X-Received: by 2002:a05:620a:31a9:b0:953:72f6:2be0 with SMTP id af79cd13be357-9562c004425mr1592160885a.15.1798121336845;
        Thu, 24 Dec 2026 06:08:56 -0800 (PST)
X-Received: by 2002:a05:620a:31a9:b0:953:72f6:2be0 with SMTP id af79cd13be357-9562c004425mr1592149685a.15.1798121336218;
        Thu, 24 Dec 2026 06:08:56 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cceeb6sm35636948f8f.49.2026.12.24.06.08.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:08:55 -0800 (PST)
Date: Thu, 24 Dec 2026 16:08:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC
 interconnect for adreno SMMU
Message-ID: <sqbeys24ikuyrpziukaag6yyhdybexdg6lravmm4i7kaewz2et@n5tgmmgdy3ta>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
 <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX9SdQuO64Krmw
 D+Zch8AEQAYCGPyMUiVotcm4gXQ1XRD5TlLq8Qc7mVgVHw1spiXkEGe8YHEFZHvX00ayZfX8xIj
 gFPrCXDSR37HijconbMJKlX5BdPJHF5lx1DqesTEVGGHo8m2WS4KU74fdCVAAl6gFI7QMeGCb44
 RYbm16f4ZLlxb1FlsoU5WR2WUdAcl4WfwPF9RQbeQfIw/2IeyRE2hocl/vbff7zqBtiF6MboBIP
 V4zSw6yQHkeEka/WEilMaSfmHIlSvarheLpPr8HG/37UyxWqzbNJQmCYWXcqhD2X9AJsnfTvP+9
 MvfqCKafUD+Oex5e78mzGRBhYwuYPLJTOXg9ljuWsd/QoDw0oPiJn7OPQ6Se8fSKwLu/RFIhdoz
 hHdy5/c0KvTe7qn/qkZyjUT0hrPxe5jmccvb8ZFhHiwdzLc04qP2Tgc32bAKRfPK2BgpD46fsee
 reimbjHgoVfMK34l+Sg==
X-Proofpoint-GUID: Y0KVLIVEeG-T7pkr5q_wLzNELQfjsrwq
X-Proofpoint-ORIG-GUID: Y0KVLIVEeG-T7pkr5q_wLzNELQfjsrwq
X-Authority-Analysis: v=2.4 cv=FPiOVOos c=1 sm=1 tr=0 ts=6b2d2779 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=jAy75CqWmSRsgNc4pWAA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX0UDgsZNmFNQO
 qwKBA6LwZsR9+fGD+DYHQViBk/RcYZ2tbFfPwiGjfD7Yt7Pp5frotsk9saQN/GKys+25x0j1Me4
 M70kAeIswheJgMFSyP7HIbg257pkgXA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 lowpriorityscore=0 phishscore=0 suspectscore=0 impostorscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240056

On 26-12-01 21:01:51, Bibek Kumar Patro wrote:
> On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
