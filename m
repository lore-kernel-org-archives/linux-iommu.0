Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032209;
	b=HZ+UEI035DI+N51jJe6Sh2cR32xIAuLRE2lsVXbt5cO+8QPVanzSWxLbnr5HIX8xiTzC
	 t0AZFopU3I4pIl5OtXU1ltEDQh4YSM9i2L/clZ1OWgg2L68fJIlh623wt/3c89tj+MlKj
	 LzP34995zXX+KJ38aBlIjzRr0HhxIOW016OHvQqLJQ+1fySK27bghbggGrnuQ6LKHqMYq
	 ujFy/NaX3xlPU8xh+Acce1ALQxY6QAV/g7/3vJSqLMsIq/qUZoZ+GWeaz3IT36RnCpVKm
	 gwZ3/7jtYi1KP0oFmHnFYb8s1+eaCqWjvszihhMjIULaO7GA4RE8UjKLm1l4dnyn1yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=;
	b=NUZdbUyprEpaybcCaosDhGlcW9fNZb62sj9y3HsnFX1RfYv+UWWiPKwSy2EF877iaKtH
	 j81dHGrmTAVBgwbvQZQWpjH2+eX++2a8m5E3f2pKJWE2Hah4ioMMh5thG8x0fu6ubVWBu
	 du9Mri+CBYCY/i0kDe7hOHbxFFjFzYLpILbe9DBQ4F/dU4Y8KoQNnh6SpZmH1bNDgf5V4
	 TDBanw6nMozGJE+nHT1uxxIjAWjObPJsuJehBYnHFSAGQm0i+H3FhCwlTy2wYxYaQiZ/c
	 2mnrvU9mjahr2ahxgZevH8papupU8ulRkkbhi4oHOWuyyTOHgoxsyxImGge3rGZnSmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JpxtcJeV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8CvTNMs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73894606A686
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73894606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JpxtcJeV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8CvTNMs
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UruL2612601
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:50:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=; b=JpxtcJeVFYlvo/Wj
	yGDvHU3fi71A2toXbgkp/obbJTsYDkij6O2CNVMiyf90VkOI4WNNmviQ/bYDwgQJ
	7pJTpLl95sUpv8tjlHjnGaKFVNHeNVs+Z918vsVpQ4RHR89XtntWetRuPEiUPTem
	Uj/HeIrCuGU+8UqoIs+e17erSCSChEFAYlsEMmMoWgUj9nWUwrOPoPWG7NNd00E1
	3/mXpcKvLWlpI8fx8WNXxX0rAFRherV7UWE2loR2pUrZtNk6bD+HzX9a2+UfOfen
	YuHKyA5bxVCC5g7LM3Q0/9BgKpnAeTYLLKqH8HV3NZiBAiNtNoqzFCoFVGSh2nxr
	K98ssw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qus2fy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:50:08 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55cbd8c22b1so16790051cf.1
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032208; x=1796637008; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=;
        b=S8CvTNMs+tsU1MIsud2UPDvtKbVhUV3e8/YdUL/dI08pigvKjoC2WyCNvPs6YzMrR3
         WhgWJYskNo6Q2kwqQzWYWqiH772YAhtNkFDgcHDI0NlVP/8AJ+r4kpjQ4TxZjthEdwH9
         /ifyBeOUb0c5Wils6zNxuT6wsky5CGdfKijn/i8/nzxIOkVOU4xSCxDaTjmp+UpsxgMv
         2+/dVCWaavpe1RruR4pqyyezl2sSuMX5jeVP7nxEeIXirhcAOjNDVhYs9TPKff12y50p
         kqNrP9z1JnJ2cGjtqOUGyQIhPZNq4B7+lXi4MqCeDWU2SfsjGURWXSn7gEu2yogSV0S+
         CwtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032208; x=1796637008;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=;
        b=pHp9zlj1n+p6mLH1GcZ4V3CCNzxdE4GFpEqti5i/1muPoDO+VphmoY7CUp7pIeJTn6
         hvBhGVULXjFXPcUILi8sy9KXbRmj+kCqFadlqG8xMNwzzRHW7uYUD3Lil+RP6LOdDc7j
         zbwoGzdM/va1FWRNMFRB2UImdCbWNHJZOgc9JTD7KRK/kDj3fPxcOrZWqDbdKcrwX/Bg
         I7hnnTO6G0KzbuOu4uKw+N2/8VmX7ktqvljoyAFRoGxOduu4pm566t93CnFOB+DchPGr
         lec6DJqEkw7D+PaCzVmsIYIHCK0kMzti6QpgqAzGFX3DfOb2cXxJlCHl5bJR352iTpKR
         NVhg==
X-Forwarded-Encrypted: i=1; AL+hErHkK78kB2Ij3bqta137nZsU3oi23EyX/YbSIgbdRgVRay2VfaIjePcomRzCGqyNfqagflfBWA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9qmSShQ65RtI5Z5hKByFAGJIl5vnf/adKeRkU0I8SlqEXBuAdT
	tEgEQebxn6b8hCssf/ySBJXgaL6GG6wjbnwDmy4YYNQizzdCiW678d/bUoED+h2vcRvAoasYk8N
	+DZO9WdF62XZ8w3AC1xQe9EEIj2DCgQjdOgb8WciEnxweEfWihpPbwYxhnA==
X-Gm-Gg: AZFdTZdHCLTtVABIMzGmt42/oJjjTYzxAZFxLnbGo29SeNy19WOiCpr8WtoQCipzwvA
	hDdKvT1Uhs2j+T2XZO/YuvZWfB4IbK8B/XyP4Xg3Iog6BShcz9I2xFC0vUQnMPTmwP0MRWt6XUW
	o7ykzAM78sq5aACC8lkgFsezvbI1y2YTXaHNwfbvEhqUUqmiey5vpYrHAy26AQxx+pykg2Dt5iJ
	BGnZI1pLdIrZq8NY5jNRovtLsuSkhD93Zih0ViYJYq2QWVvT/x9oxvEAz+INlJUCy2M2JbQqt9A
	Cj8oIfoOrIZ81cmPFxTyiRsTYlIke86aSHqIyWHEZdn7n1RBLA2ytBSumXsxAWsXbRQymfUAj/N
	Vo0yCXdNsgX15ztwJsSaA+ZZ5Me/4WdpeW0FuFNcYmYSklVkDt2Ot8Og3mq+Caa5U2HWH/Go=
X-Received: by 2002:a05:620a:a017:b0:949:7642:6de7 with SMTP id af79cd13be357-949ba85c0b3mr6379566885a.2.1796032207821;
        Mon, 30 Nov 2026 01:50:07 -0800 (PST)
X-Received: by 2002:a05:620a:a017:b0:949:7642:6de7 with SMTP id af79cd13be357-949ba85c0b3mr6379561485a.2.1796032207306;
        Mon, 30 Nov 2026 01:50:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba371072f6sm14317513a12.28.2026.11.30.01.50.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:50:06 -0800 (PST)
Message-ID: <11120c08-6e5c-4c59-8043-64e94e1cf6af@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:50:04 +0100
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 11/20] arm64: dts: qcom: sc8280xp: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-11-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-11-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: QQ2cajxGdU4YjtXVN3PkdnWanGFBTo7m
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d46d0 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=w7WIiO11R-0H0eekvWMA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX6OX5tc+/kx4s
 QBR6+NP7c7iNp3DgnxseqfEZQmPTNBDeJUzjRVKzcQcr4DeiV0Sld7HfmiWxYdg8SStitPfykCm
 F5ODHGzJ5JSjlK8EBMvG2PglINA6VNiioZ7tIHA7hueY21twLIpMJmmediKObV6wbarnCXNcc17
 yYBIpbyAFY9UuhJ3V5BJehiHGmjFG6PnrQiTn1W+arlMeVklUyiPkD+nR4EVvxjj/g255iItUg5
 bf1MYjbEGhxvX9MJ0VyhM0t9s9NfvLcbEtxessAl1fkXx2RTHVWJYBxBOnUEA/2HzgS6/cPRPTj
 hrUYqCL72lPF+WsjRxZSY7zFvoAe2vWe22PlWkD5GONjgOGpwSu58mqL4+UYkEOFQyiWl8pQOtb
 OQjbX4+qhD/CI2SLwtQPyvk536bga4avt+PNW2E8ZhSnIqJ2dIlVqV7uZ4WftV+CgXKsKjPo7kZ
 TzvCDxwx6jhewZavcfg==
X-Proofpoint-ORIG-GUID: QQ2cajxGdU4YjtXVN3PkdnWanGFBTo7m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXx8Or/c3OVMMu
 T4VwaWgEm4gKeOLN2ke1go+szeA6YS/iDw1sT4oqfBIYqBWSOQpp97q0bAe7LXdsSG/N7XxtaRP
 TDJ+Fahopd+WQW/3E9rzZTF/nzGu7Q4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SC8280xp the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
