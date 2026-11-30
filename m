Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032134;
	b=D9IG56WRQgUlb7r4E+pkt0Hn4LA7FV+wJuaozR3QsrDI5MzMlH9B4P+Q4hHc/hwwE3Sx
	 TVN/eR+Qu3k+lE/Wfx5fxLS/rD/rKxp1recaM4bt2kLPeH9PRYg3eFMYt17As3+WJhDyH
	 X9aA3vUYcfSkhVQBzepV4g55ouvwceQpdvLk9D36yt5qTLrOrHvQO2fl5y6BAHg7g+Ida
	 OcfzcMn3TjqJFa73Fi55U8PtBNZH0w4cUB/YbmUBOVIRNiZps6VGUuOysBHn6o+5+8IqT
	 BrMXVjGoB0bsNUQx+lFxdj4NJokM2FPABJ+pzR4zMKjyc7vUN5gmbvgUfbCDPtysIQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032134;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=;
	b=vrUHiV+QVeeqyjHr9s2x/tpaOhiC00tU0c99SLDSAohX9/aCeckVTIuBIcW9Tvz0G9xD
	 D0cFfdRPvbrEpKw2P1DVFrhAtejo5y96YVzbW/e7VvXGpOW9U1rIZhsfs2u8Fu9AysquN
	 I5bD30VaYyWrpBsKcGeiv0Gp6QEbuuGnmesFA62KTend/DFALJuMV5+RUvYQ49rxi4NQS
	 i/k9a8hzfuv79faOVxyT/Hmf3PUZGspawv96Ffg6ZznPPxr+2eXVEkvvI4VQWaIdP6jmT
	 rJBV5kVOM007tczVZj3Cfhecwm0flE4papTgCloXs7Qd9k/IjbHN62R/7LORR8YqLfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBdzt7s4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MX9XTfJD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6030F606A329
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6030F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBdzt7s4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MX9XTfJD
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V8GT1866277
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:48:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=; b=eBdzt7s4RVTwFTKl
	M6BFTpvpQltbDkGm6nTXYq/c30socBoEIMQInJtYiRhoIggHEsnLvb92vPHwoMEd
	jKCVGchg9ogJs4IKlxBcBLtqVlhcjy6vnT2zUGwqvSFRuWc3zuv1URHSMDF5YPeo
	k7ILuwA94em3FGytueaTmcd7Ov6RoJY+6bD+w0ZY+1BKrbAI6OOAeECf2tTFSDoR
	TbIs/4EJo21fxTa3KZB9mFivILLykFVnDNHyiFFKPT77t/1zeZtSskw9FJjyiHhi
	u9G6nFMV96P7xk3XVrphNiJEGTxX72uKrxvDuTpSvd5FTBbvHGDCZLqq/ToLM9T/
	J43xAg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7dq59-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:48:53 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-91f2e2c3482so11086976d6.2
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032133; x=1796636933; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=;
        b=MX9XTfJDgHY2EPXfJWbUhHTSuJq4OvCPNxsxmOgIDBfnhoT1JF9knejUgvf96DWGdD
         2Kz8AFSww+c1uC1+MFQ6+C9xUIWbmVzynaAdNaP8Jlcnob25fCRYwK8RwmUzHAko6kk0
         HepSAgSRxwIyOkmLM+Ij01wAmgf96NINOMpN5wvsSJLTS+QUDqRsH3ME2ew6VBrtj3I/
         JTuD+p/CRvsh9+aGI9Jq6bkB64cB/Hhv0cmUYfe2lYSJiJNURxmbV9a2APsnbvyigJUy
         3nicWCBVOrI6FW7FVeCdBrZ+hEqwkKC8NdMbTHcJaJMVUwnJW4GzEaZ6riipaBt2e2NV
         7ygw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032133; x=1796636933;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PNHWRLiEAmWQQDgzEFzmFnX5Q1er/BhLQzIQPJu6WZg=;
        b=ZeLRKgd3vCZPBAyjS7/tnBGVXG/NZOW+PGX/mA+IDIewjIaLeGyIwh8wq02IojAOGj
         p8quqLCZ9VG4Xe7g0AP+zMyspBtZtsPPj/oh+r0H1J90STiC5kfo1jXfJUauYRib9bmP
         2zPqqLafx20Q5zaHsgs2VGjjzKtuVWzfXD7Y7Sx02qR/83/neNHxu9w559l6gVz6eAXt
         sP7w6FrLd1sSV9uDLyCFP0ERApwi8fnMdXP2BLUAgtT0HWJ6jr936OnGb5HL6YjU27xs
         aLEtWJbKqDwwuc1qcWk/heCkgBOJK4CGpgbARvxLgD+Fwoy0gxcaUdF5OxVluIczhhzJ
         Defg==
X-Forwarded-Encrypted: i=1; AL+hErHGSGMR2fa9vu874xvMF2r6uqneoYNi9km45AdaT3q6FbqFRdeGOD0TimXAO5efJ/0tH4dAiA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9WGUxR3oySj8fg3NksC51AHEF4OeMMhMPExIIbae5TWBuIpL9H
	xIHXW6RB3nWDDazeW/7K5Z5gPrRZVs87t2aPnJmh2jMmJECdpc0BhsgOwH6QcxOzuHWuZnUoqNC
	ie9FO+/kyN0ixphj8LOyQztjJySTyINEncUolsDv7YeHzK7rlbN2ANMj01w==
X-Gm-Gg: AZFdTZfijqP3MQ8DgLHRYvLgQeZW7TDlJ6RS8QeB23qhKbkHY51h7lN91z+bP0zgdWP
	YfnERHPgfOZPnzMSEesfrPCObQ4vKJaAt4mFZTuUI5GYY46WMRoSBQaA62MOsPtXxN/+tF0hAQv
	apyO1o1tpQf4Vm8ML7lO/VOZG18f4kYmd/x0o1DXUIHqSA07ICV3pnpx1kphRcKDOB+Dz3cPmtb
	2evyzqXapal8FaK9PC6StNv5k+7WGQGoWLdzWiwwWA85+HSS8xkzOiI+Y3qho6WAY7BCnlYn6zJ
	MbhKcxr99qJ7J8vxQH0HV4VdU+x9r2r+xDB/tEvXaI0B0HSH92iTku6icjJtQnfGhc8PMhUzBks
	4BHADbsSdV9nLB3BG94IootuzZ/+U5GzoOnADnYjfK307LtaL8oi7gVSzJL/LdPZvPPt24rQ=
X-Received: by 2002:a05:6214:8616:b0:921:2f88:41a2 with SMTP id 6a1803df08f44-92134aefa33mr804123886d6.4.1796032132716;
        Mon, 30 Nov 2026 01:48:52 -0800 (PST)
X-Received: by 2002:a05:6214:8616:b0:921:2f88:41a2 with SMTP id 6a1803df08f44-92134aefa33mr804123576d6.4.1796032132262;
        Mon, 30 Nov 2026 01:48:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aebe94fsm1119143466b.49.2026.11.30.01.48.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:48:51 -0800 (PST)
Message-ID: <999caa14-5fda-445a-8957-333f89985c86@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:48:49 +0100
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
Subject: Re: [PATCH RESEND v4 03/20] arm64: dts: qcom: kodiak: Add GEM_NOC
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
        linux-arm-msm@vger.kernel.org, Val Packett <val@packett.cool>
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-3-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-3-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: U-QkARLbjvL0YOYk4I53VF9X2QmvHnot
X-Proofpoint-GUID: U-QkARLbjvL0YOYk4I53VF9X2QmvHnot
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d4685 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=T-IcixKpUlyPSrJjbT0A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX2Zj37YGbYPQr
 ZYG5GIEnaAXwWhmpXlVME+cVTPwHtlcSWsXva6xzHrZFU+YxexJbXmncCOepjtMMp7p8KR3s4l5
 Sf2ZOZSfUuXKDLrZIBjPtU8Ji3h98MM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX+xQoQ4ymICo8
 JBcXPaIgihoqTSxiEkhnt0c/4JjhzoYOc97xaY7h8H2cJRBcYaU/+exSdfOSdFdD18YMITgBES8
 H2uf6R10w08wJV+OOGhHlahBZeDPvW3G7puaXfLGGpIBMeDWvZiv7Kds9QME07bWY4gRs3GcmJl
 AWWJNSbDkWJoAyn8tvEtT/8M7UZryA7kFVriEK+jZ1JD5bkcB8/PWGb+b7kKPN44tZiu134aSSw
 6ezjLcMaNvJydS4DU1z3+Ijoir3kmTz4DpyHWkk08ZdRLsaH5sE/E1qLKsy3W8sW6D/oeILwbqM
 qvz1r2watxYJnNI0wYh32GfGgu+xZkVGRC8TuGoe2eySTzcWuoEI+Yo6ePymuKXJMEk142ENmOs
 PbRBZheJs55L3VExN5Jlw8m43m4IGrS3Wuthlsn+YhSeh/Hj+jwlnEfSVObhRK2zmhSGm0TD2+3
 8oVKupukkgIFR2dyy4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Kodiak platforms, the Adreno SMMU requires a bandwidth vote on
> the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
> are accessible. Without this vote, the SMMU may become unreachable,
> leading to intermittent probe failures and runtime issues.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> Tested-by: Val Packett <val@packett.cool> # sm7325-motorola-dubai
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
