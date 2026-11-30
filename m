Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032217;
	b=BLZeE/kHtNCyWmB4LQd1M1asyFi0gSq/eQYQPod4vhmzgbfmG4Eym+61QQjvAtwHOiDw
	 3NbJ50iES7DXEpZdiuvtpe5dtBeRApLq4qbfzWUU6fwjhI9AKQX3xC5XvKr7XLFRJ576v
	 gzlQwnlcNd2injKVrkCVzLVzEn21ZYmohscbCk9yFxW14bzWKXRlJZ4Sy1//1CfXBnbp/
	 Af3VncQBc1tUmtCLMxFxLE5XjytH6UFUGiVMePWruGSb/sWf86ckb/3M1OEzTzSZRM25t
	 i+iTIYNJt1srDuCJn2+/m65im3IeKJBhe0IWE4PhxYoXg4g7Mwyjkryv0eFZfpK+yiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=;
	b=FBFtmPOuTUI9vaajcUm7Jv9ML+z1Gkawz4MIPSueJwuVpEOuQus85tueO/nxsDYF6Ror
	 Sghr84NwGLdiAI4v8lvonR82XKrezsfdOEjo9N3ERMJnPFbpqGTfMQQjUS6d9y3oUw+gS
	 W+LiqHoCkw1zYiO0lSuwxRSuA6DafSqtCPq3Yij2R6Pjk+brc84jBLtEaObw9rDKeSD41
	 Rl6Fv/Pfb8wJunACjKe47a2q+LZrxhjmmEG5OQdhQnflgB9Yj4GpKqR6/YNwY7djVyDd3
	 HT0l3a+6G5iJRDC5MMYzpRqN5Ko/+QSr95qHLWvN5kmJ7ppWF7z18080O9LLDE9EzQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q4R8wtGI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DPyDE4w6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5F3606A329
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC5F3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q4R8wtGI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DPyDE4w6
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Xf8J3935104
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:50:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=; b=Q4R8wtGIt1qYrtZd
	IUw1BXcWLZXz9XixFaLeNoXZQCjq68171H8wZD0hTyoEYywAgKFWKVshd1s5J/+J
	3vZD4JJhAF4phIAuqJU4HnsocgNqeloA5uNWorbqzHld3BPCtf66dUkJFRof57Ap
	xG5BSQ4KTZjpT1LW7jxesCJ/KFb5miMC01LX06T4KMpNH41002ilbW0D0YdbuW4C
	llL+boznebQ0j8P1MC2s6xhzC1wgL31SlGFi4xNm2Z/+oviunGgUS3w7ZWgrC3Ti
	WHjkn4CZ6qAvme6HLdsN8uqiNRDFoMgE2W+sr3ZjMqe5CDzZKeJyg2+DkPDP5ROj
	DUiPOg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyj690-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:50:15 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-91f2e2c3482so11090466d6.2
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032215; x=1796637015; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=;
        b=DPyDE4w625TnO5Bdea2FDwafGiq+DTNgpHj/IlKiRXOvFByAKTYmxAugXCw0Z0r+1J
         nzlkxPq2kn+DRFjcU4junM05NWSnYn+KlE/HZVC3cTNLbXqahQ8rVj7FSRmkrwWbuE1+
         PxyhmJEwHZZGnEfTlV5QVIpZG7VhfipwiuMdAFYqabbNqL7pN5Sx3LadC7eyCEx6G6U2
         XTqwGWw3k3DIYJ3qAsfuWY9oqKxjmbkfNniUrvQI0tD1Z2c0y/XyMqDrYIQtMtAabuQG
         O44gj8IM8z6H2QbNpucfKw18DBBNeqiAUYVRimIgqKyNZNtTBcFDFb6szqe3L27h7cxu
         4ypQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032215; x=1796637015;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=;
        b=X4edgLZynxGzsWOm4xIuaheQwVKpxbxxkqQTw8B90k+IF9U0GIotiXV/XoibgxrIyP
         z1qWLegZSjPaN3iQQLUNW82UJbev+hwIttHuF1p4eQOt8vTTuv6xFUIGQBo7JyanknD1
         BkFq2/2eThTavacPNJIex4ZlPdXdFDqoFsgohKa/5D/ib+j4iFRxC5M4TNI9LX2DDpOy
         aEilkgPvoeaS2HL5hBVo4L1tiWz9/BUHULrGFWNWGFY74lD54bctTbM/zbAi1ExAfBoL
         OgoLL19WRTEiO/VMaMmxtkA6sqByXhVW/SX4ZTZNTfy5magNnW5px55eikIGLOt4wbY7
         571g==
X-Forwarded-Encrypted: i=1; AL+hErE18GfRTwkza/T1qJVt2sHYS2tCl93+eJK4fgL0RUOO1DrxQWNCvYei34Li0xClX7AkdelO+g==@lists.linux.dev
X-Gm-Message-State: APuU4Z/Hw1kRNXHhacNYSjQjNyQWbILuhx3o42xmiQ6zjyCTheiKfvyU
	6Gb+jBQN7lDq++n7dky+WURtCSRf1ySQoiOn1AB+cj0z5F9OjHhH3lfzTpHYTxB8yAQPCCIE3nn
	4qoeo7YNeorhaUAaViYVkGf5nN6nDfOcSk7mmkwoh2ccdGKkmadRJ+dTc6A==
X-Gm-Gg: AZFdTZdQpZKCzJxA6x1SCVAqaYe66UXIW7rP+jIE5hO6L06Ny9mwY5mIYub2/IRenHn
	VPM+/8jZaaTTinJuhDb1OPHTVnMZ6tM/HzSNpyDGxh+DF1ZMoHDspIMi94Kzf9eGEEsGaVUzz2P
	gj8YJzdb/3pvpFM8bsaqG5FoC2eJUfO3Ob5pEupd433oHs4EGm3Kiui2HzOYkOaAFt58nlfsB/M
	VLh82cHCersiohV+2rRqFIhNKEdXXiKKuKi+tAL8mBotWWqSY5Z7y3hROnxvRA2XsrA2EGC347X
	MVZ9/yvUZ4Ajt4kUDMHiTyTbJskhsjksORzNB5AIkLmqff1X0rKybhKklQ7JlrfnZcH/svdKTeF
	EombJtNoKqBXEopT3F9KGrNeAtAQxQ0670609gVboGFr6S15xejebIO3uBWTRbmqu9JffD4w=
X-Received: by 2002:a05:6214:226b:b0:921:320c:bdf0 with SMTP id 6a1803df08f44-92134b88e8emr784986616d6.5.1796032214969;
        Mon, 30 Nov 2026 01:50:14 -0800 (PST)
X-Received: by 2002:a05:6214:226b:b0:921:320c:bdf0 with SMTP id 6a1803df08f44-92134b88e8emr784986346d6.5.1796032214589;
        Mon, 30 Nov 2026 01:50:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba371072f6sm14317513a12.28.2026.11.30.01.50.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:50:13 -0800 (PST)
Message-ID: <7cc58e6b-4628-48c4-a72d-845bbb272f18@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:50:11 +0100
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
Subject: Re: [PATCH RESEND v4 12/20] arm64: dts: qcom: sm8450: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-12-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-12-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfX5fWJyZbqFlpy
 lIk7W6ZnWwpS4I9Uy0CfdyKY8gWyN/NRlOjHph7rwjuXsfjFBGX5OOeJj+yRHvzrhYAIt3XNPso
 qidpBen/Hyvmjv/eH6G/iASDI26vJVH+Au44xXiakNV+/1Tkw9iBQNct4dkhCR4j9jFHg3rbNw9
 89Bp/pmrG43a6HQ2TVEyQbIwVX49gf6SgjnIZ1j3H/f6eol8quHaKtVYCNd2Gqtx6x328zodK48
 od0iqKOPmiPtGt0jE5YevW61Qagp0CLu8ScMH/YqWw6jYpthhtvG0YsxQp3yI/CLPI6DNbdv3bu
 FLH42AsJfyyQcZo/cuUvTFRLZOJPI78x1OaOMHbw3UpPJYWEganpgcVW+rWhmaenEhUfr+XLny5
 n6j6A16k54NX1dqtuGOV8qtKpG5qSYWYEUVeBwHMDiqCXg0EISe+65Kol2ugkUrFey57BMfn2Pn
 iQOlC9mXUq5Fl7raB5Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfXwZ7TOy19bvr8
 ZsK0yKlVkmtnQJ4YBZUpmhI5eap69bGXDrH+aZPyyTZP51ajadcZt4gDGL5wLa4KcowQYyJobGA
 NPbNLVE6kjr/JXtfU7Vijup/+M+JAp8=
X-Proofpoint-ORIG-GUID: KZz2x_bwR3zq9zjStnRkG81PAbTIgmbt
X-Proofpoint-GUID: KZz2x_bwR3zq9zjStnRkG81PAbTIgmbt
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d46d7 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=tqgAClBdF32E8GTgv3IA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300037

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8450 the Adreno SMMU GPU TCU is a separate hardware block with a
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
