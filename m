Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032301;
	b=wpDNGYA0SDJ/zJwFZr0Z9OaEKokrbfBwPJ2y+UzMdxIprcCDosGHePmOeTVSqQvVCOk4
	 DwORXy2yf4dY2Yv2pBgmvjh5SPMZ+H4QYUmFYrGiYU6pJFUEeVSOgCww+arJrwirjfSfy
	 av3433Jh1HxHxkiOkAE95OVgWUnlmreo+LSplwVI69ZrsBGYlONeNMq5VTLs6D3ODbk5K
	 6PmamvCyw4GtdwEuDu739oVAWIb8yBhbho39qE1FvP3e0fqA9XYy6NDe2lCF7BVCLkocu
	 njs0QbTPT8c98EHT+Goou3R6P6AQcNS27qG29CqOposBZp7Qt7094D1R9inRr9dqU0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032301;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=;
	b=SvzWcP0onil0vGAJLFfHCX8mo9ommzTN0CMk6cRrrEgEABk92/9xv/ym4pyvZrWDZec3
	 wCqbtXwbiZV1f8C15T9Ksf+ASqgcNVxkT5WtMMmg1pfIM/OjqU+yuAVmleNkZJ7eE5wHn
	 ZYeYGye2+toarNeq2Hloit4ooq7EyPlBl04Z2a6nJqQdTBANgy1W5QmWD+DLVM8eagXAU
	 INBfsWNxKfxAANCkXx8ReIkXKZ5hJeP30gmvSm3xT8WaauHZPjC68l/RVPUc3A4Iea3c7
	 eUj0FrhF/zHVsMREPo9ZCjqByCYDXPi7Ey7buBZUXK5DzTWWqGx8L/xeQWub8M5xNyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LwkAD5tD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RES6+e02;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20987606A684
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20987606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LwkAD5tD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RES6+e02
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UroK2375762
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=; b=LwkAD5tDIhkpvi4h
	wvfxEefBUihk8ci/75IE4XwDJIi38ZHp+60Qb0Lbk1g/TdBEFNSBrpmIF51b/tva
	V6nIWB4nnBWRVcjFNIw/0rsOwCcGvxNlyrhlsL+hzrOu/au2oXJTTXnexjCGC+dT
	o7vfMOZ42D3TK7unnDKuIYFf2bT0a74ysPhDc3182t0YqK7E8tvPiKIjBdd0ktnk
	JAOoW5L3VwddkEci+BCqoGLpu0mvee7KoWC2Z5hMtSVpiYj5sR0K4vXFRyhOXzkJ
	dmlVr+dRU2hAdhsGgs/9KtbQu9tsyTJWW4EYgxAJBruwfRWE258HA37u8S9RriYl
	Y2sZOA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0r51j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:40 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dc507006bso10156021cf.1
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032300; x=1796637100; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=;
        b=RES6+e02pMmKkvuvTjLG1KNQPsqL8n1ZCtl1oA3XgoBdlcHXaZEkaWVRNI+5TQL5z9
         UvuenazmuEBtB7VgHFSLsZ+kUo26a4AlVRD6oozKdYMU5oQJuVBs0BUUdDa0ynb9c0fq
         kugC6W0eDjhWMra2shgX4TbKm5Md1BDtpU+BUwvr2Gasz7tTRRHTKLsVvAHxYu18R9qq
         3sVOyfuSJn3sxrcT+VRcfFkvftiMjNSkVVYRzUE0d81O8+TErniYDFUXcgRVwXY3hZWb
         rn4BdXENjKxWHbmzAC4xYdjMKj7adgsDISORU+pPrcPNaTsNQ6fr0ipazB2hLQCp366U
         Z3Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032300; x=1796637100;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=;
        b=f/7wT0eCBpPsjbcdIH6gSA2icqU6kuQ/b642gWrXG8xpIkd90hzybw+3ixRh87dWES
         6YBkxVcu6t+jlgYEwqZnofyfHSa3BOzh7htgJyVzQc5PovUrLILMBWN4093u+xby6Nek
         3rwbEwThzOsdMtsgreFuWpUYi3m0tV4ivLmbxTZD/BeKK/AEGV9ZuWHZ/7jH+LASPyMi
         NUSimE5dF6WSWavSuXFByuSDHVfk15G+uSIbz9il4d3ClPyOiZBA+nbRKbGBgRaY7dqi
         touQPlneD9LO5xjxJlu52ecGM0Bd/VsgnCBLPSaGTLTL7flmMHtqhuA1vnZdDYVyrhpF
         /kZQ==
X-Forwarded-Encrypted: i=1; AL+hErGmGTatnt4LHHnAJx88EhRiECxzOuhjPO8qZFuO2OloyKyvejti3vGbs5DVdg/5shzY58gfmw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8JdLFgsQfF1TcfooAJ0Jmg2ri4Tuq542777VEjF7yZ6cH4uj1s
	ez+dn6WBuqsaVWLbETbkuPmhhNqM7F4vf9LbbiNYjqGFiDJ0vLONu3o3aDkLYJlv6albG7RTfrZ
	W6be9kMWlXzQQ8Vz+P/hRb8h2xA6VwmqHbj4cHb6c+fHWwFU1lSDGhHekPg==
X-Gm-Gg: AZFdTZeQxs/aTEJqCts2UbTjLhziGNTI7Bv3CJydaCcr8lx5Q5kc0Lo85vE0pYgoU91
	LgEqfWdUV5+q2D+6Oa6CrWtxfK3hMmBRiNULuPBB14vHEOC7ohV31BGSKeAU4cZDZ95BIs4/NfI
	e69n1adSKbdZ0MpcEtVi4teNlGeI1Klel1g85aOo6VWl7q3bHaIDAfW2GV3JzMKi0l7fO+K2ROQ
	EausZ1Cj9oBkwyKqhGcNOiMH0Opi5JuwsXa8M9pd0D/Yry7cTfvUkJn7bwP15JJVOKjTsshTWoD
	Pz7SvdV713dnmCzN+effrH3JXwS3WA+Q7pOXUlI78HaY3GAe9yfA2ZYwRtFlv1uTZ2nUEGv1wlF
	D0YZU9n3mxHCu0rRBqQ8SmPwYAVDIz2Z5lalIYz+PXn+7ooCIdo/YZptDViOK/WO1cC35r0Y=
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55d76aba659mr656874541cf.5.1796032299511;
        Mon, 30 Nov 2026 01:51:39 -0800 (PST)
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55d76aba659mr656874101cf.5.1796032299005;
        Mon, 30 Nov 2026 01:51:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1124342566b.37.2026.11.30.01.51.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:38 -0800 (PST)
Message-ID: <e0db4580-d196-4eab-a454-93ca1ec71dfa@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:35 +0100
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
Subject: Re: [PATCH RESEND v4 18/20] arm64: dts: qcom: milos: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-18-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-18-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: X6oak6T_V7ye2NCGyfWVfyK5gOeAYxA5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX1NERMlyU9TPn
 HY3O9EYM5jTmCF1CHTt6KBidj316JOD3SpjeHEtjm5zicEIGtGp5o7Q9D9y3vByru+5jS/Zdh0y
 fdla8VM+doEmzYvgVgmmus33UR3fdNk=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d472c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=baR97Tkt6JAtNK7mSfgA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX2TxNiJzvYlr4
 BOzx+jVoCmJ/zPtERpZFNliCjf0uMA0wcuUM7alBpQ3o+YTcyWCyELMoFGiVyShJsqKMYvzQn9I
 i0Zea1ZE+0F7h1Ttgs0RF0Hvhe7sFSpd6lCNdlUb4cYrPOpQ3NblbL8990vaoYEr4R2DTjsxrQI
 m/1JYW5+kJaeTgVDtdLc6Is96QaI4UBNq6AX/c3uaHHBrjxDLIAFGtY5A5K5OoWRDHJwGsxAHZ+
 H4aadmNZGpwhrbdUpsylJAP73NJP2WZDvaWSFbz6sO3AITvwbyXXhTM4DGG5UR9eIDA8OQH2+GP
 Cs6bd4NV2PTnTFgVCap1EoEa3ffleKWrUCdGzpys5TFpaYXm7XgGOoOZJF/r7Q9bdtRD1jw5q5k
 2z4EGrd2lhbAAWJwxHxuuTZudP6Wd834I1sFEIbr0SRp21fwbZDnI7vl+FJechWoFU2E3FlNZLx
 Y9iyE5JuYCSt9HSCqfQ==
X-Proofpoint-ORIG-GUID: X6oak6T_V7ye2NCGyfWVfyK5gOeAYxA5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Milos the Adreno SMMU GPU TCU is a separate hardware block with a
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
