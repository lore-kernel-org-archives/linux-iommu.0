Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588382;
	b=C3Lbyn+Wxqye2AqZ8m5Qjrpc8MBT1Bp9o4KZvwy5JkM3BTA38gM6Rh4HeJDHUcKEBEJc
	 4Lr+fTgbxFmqlkGHTw/HVg+8jsehT6PGEn0TF1DLORsWv5+R2TmVNju6O6jHBpC5smiHT
	 7UC5VM6hmRzKReFZ3f8EvHuwd9Axpgl4Owxm669yXSGf9p/sc7d3wC1a+ykAndeDGnFSC
	 pDXL+DujFtyju+PMEL7FguOh1T0YRmXG/lpXDWkcfoTpLP/3cu13UseRA2uIIe58g87vB
	 XJNDXkHkLYQi65+v/vX5Ql4r6IaqAm+K/CMugfmc5SMc77T9Urx1xClyioJquBdkW8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=;
	b=j11x3m3rGHfmRAUHh8w4Q7k19VAbWrqcGrxn+uczPCwiLhzvm801jigcdlXS5PNPKCG6
	 nsJy5MaOBPUqoEwg4nBLDX65N5dkWyK2+4llwkc0fVsMgN8y2n3Qa/vCuW7TvVJ1YKJov
	 MJW5ffyBsw0yh4jvTq+eCF22Ffe1/Qhf59lAZiJQyKHugz0VkKS6IJG3jYipTg7McoXWC
	 1eD5iKaAiltGJRy6a4PSihKbEgRu29pc7y3bYa58tn8Dj++6HgB7kRRPFdXxfNdVAFUo+
	 vhwDoNcmgtWzOowhYqraw33gzJhBXeNC7sr9DCzCVV7q8Q7TVHo0Eoz2O75W1kjQZrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gk1zfOxg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UDzju0/C";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E3F606A334
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 10:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E3F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gk1zfOxg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UDzju0/C
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5D03189071
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 10:06:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=; b=Gk1zfOxgAPj9cRBO
	OfW2R5mIOhQDTxkEH/13rxVAfCZlZKtLPDUeIGc7nUerCeSkSPypqggJqqYTLTFf
	Bru/rLnFFIatkf6yi+Z1tXsbY0x1B1P+yUepOJfVC1n5z5EHYwTTAH9WwNyvPVbx
	q7Hi+o+F/UYmakUIKABinYzVyIACGSow+S9GLA3/x0RTwgiGSwuvdT7oO0qp1KNR
	XYLzVvQ5CBrVe+AT771scYR9yZIXQ4rvGh7vCobhtk1uTLUmVdpc5WaF45MKWUvP
	NG2b5zUOrcMlTFEagwspKPn3HIgIAQjwNSbbh0+iyLA7K+6K7PJPxdePRmIK5WMK
	dOzC/Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313nv7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 10:06:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b036d5778so47533385a.2
        for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 02:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588380; x=1798193180; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=;
        b=UDzju0/CoMBKORpNpRo1HstpjIR0H99uHipZjXrNN8awG6NX6zQIdO+UtmIknJojrY
         yIn65VYRGFuZ8yOGC1oSABjvYNFs5V6pSAeCS5gVu4z7KhouOS3OdjjzKfh0h0zl925t
         5H1l4dqxz3QWcJ5fJZKx7f7QKer+qCpK/NzC8bD1bun90OhvEJGz4H3Cv5oa/7Z67PFb
         //K3ojhmeOjPMSCnZHQ5CrARbHgUnxYK1NQC5uNbJPIZSCw1VCU4AhsZW7eWU4mixvY8
         nPZ85m3RIyZdVpFji+QUX9FalWLtmo1nu+9IGoxdR2BGFEzDTNkgDlazeL1EAh8cyDQM
         VvAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588380; x=1798193180;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=;
        b=PsxhBWLfL5uqdUTwDYzYXNoDBM+4XkpMD3cH50eNVYu+9Xq1FghfYkgdlvfnAxxfeO
         mSjtpI8iF58ZPTjRXRfxRXQu0gka8iHAcgTOZWbI5GzD83XasFx24KUjYAyH8/25tp1K
         4lunJbRD51LVU8qaArIqdvnUuMKFFGfgzEueNbRTZhsvFXkE8tI39xR9qkmzxVLgdKxK
         /7wboLXdR5APYX5QCYPsEQKO8C8dlxbBJAKFWa7coU+9+h8EfTQ8gJYvGUJrTn8R7S4A
         2lqdaam9uk6Zd386fJvwKtS5MB1wHNaGJWAmGegyJCFexTRSUayzac0HXu9xUelDm8x1
         ve9g==
X-Forwarded-Encrypted: i=1; AL+hErEpavb6d+6bzVdS40GcKdA0QsAbWHNQCvQvSZXCmY19SeiIRFHH2bg8yhRp1AtkaSiYoVbIDw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGWXSwCYcK37p9aipgUrL4UURtcD3SOtArY/RqXM3mARpQK7ruG
	nvLU1KCqkNqPLu4G6pOq8smbXWEJYzweCVbnKicQ1ZCLT6h/G+nPvufmIKXyupLX7JSn4QDpsZY
	BDoGkeyKkAhX4Q1NbzX9v40iUVKx5BZyYbL6WKVuJUcfOiRSOqkKXVkuFBw==
X-Gm-Gg: AZFdTZdfDSojMo326PD3d8UPhIJg5MaIQMY+p4Ct3IOcyFvxDVD9TuWArML1AalSSdL
	VgepZ1LezVS+1CSQWy2qpfHwuw2uup4P6amLxdMqIax0Mr9Wv9h2MCUNDy/k/sLN8yFdgrqzDOq
	qf/50cXKzHaVAhTrHFFwRWWzfp/R/zwj7FjHUp0CwTMVmqx0Uf8YSnPWhlwteWR2PWXndOnTQU1
	Fx7eK6vD4aeFmgV4kf2Gh0muae72e4m+vUkkM3trgIL7p0QUTsT5k/FEH9MA+kVWudm0e5zIBSX
	KJvTnnhRQ3dq2gvilN5R6wczEq4BUvqDNjqZZsSoQiM+yxhRVo20g7dtUDSY6jrV/Lhb7AyM43y
	RQXhoRwHs5/vrv9IqHlP+tNbhH0W+QOeu6kjTBiHBgvzB/6Mev4urcT36IG4o+Hl7XZ93RYSNv4
	dgz6eIdA==
X-Received: by 2002:a05:620a:a196:10b0:94e:6396:45 with SMTP id af79cd13be357-94f12f8619cmr781560685a.5.1797588380190;
        Fri, 18 Dec 2026 02:06:20 -0800 (PST)
X-Received: by 2002:a05:620a:a196:10b0:94e:6396:45 with SMTP id af79cd13be357-94f12f8619cmr781553085a.5.1797588379266;
        Fri, 18 Dec 2026 02:06:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb4d93sm251622666b.48.2026.12.18.02.06.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:06:18 -0800 (PST)
Message-ID: <5fcefaa9-a2da-4f6b-8121-4db7704099ed@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:06:15 +0100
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
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXzuzTn5rydqoo
 hCjGqMPcQ04dxvzqIMukosv9uzKO4HVmYiIuSKQvKo+KvvXXdxqgfCIVlGDRTq44r5yCyGurJjV
 Wx26BAK6dzlPJuNbzgulQrztmfuQ5ts=
X-Proofpoint-GUID: 5tyanlnkUMffPKHY-J9ON08ex_bn49k0
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b25059d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=V3JOME3gzvYMhgVGtCQA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX+0f+Zj6WQWo9
 /+j6R6llUs8V7fahsPNZxnhK5SQEPXfxC4K39QK2mxRoSLeQpYrh2h2pXjo7ZclQEsXEx8Iu4BC
 r1F+ggj5oajJJmmL138xH86hLsl69Cj4YhIJ10x0oK6MHolKYgmjJn/9fNu6KjdgvgcvmFjQHf0
 O/r1fKGTC8QnALpm6zSFZLjU0LpKD6LXY7GreTLBZCGyYcXZI4QAkea3iaBVjnSnfhH0JV002+C
 gxoDewvPEgqYm7MfQsGt36ZRe9gADO7SfthWmnSrXFsaxEQQXlod7dvdULLhHEbHRFJg2Xoz//d
 0/TsMR7kp5rrXm9hUWVBwLw7Uzl4gp94TsyPBX0ghZooBfUpfQ+wt/TnpJKGR9FezRdTTDs5+BB
 ypaXKAMvBpFSSmtE4JmI8hJLeWCG10ZtQay9uw1NzRFTic7YLkIIK6iQ5ddMnldyHxBrDjhnqj/
 Q9nXsNwaQsCKKm0z1lQ==
X-Proofpoint-ORIG-GUID: 5tyanlnkUMffPKHY-J9ON08ex_bn49k0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> Enable the SLPI on Primus. It needs a memory carveout, but the firmware
> is relocatable and the Windows packages only ask for a 20 MiB region
> with 1 MiB alignment, so place it in the free space after the GPU
> region.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/sc8180x-primus.dts | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> index 2311c5fb44e4..d6c09e351d4a 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> +++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> @@ -162,6 +162,11 @@ gpu_mem: gpu-region@98a00000 {
>  			no-map;
>  		};
>  
> +		slpi_mem: slpi-region@98c00000 {
> +			reg = <0x0 0x98c00000 0x0 0x1400000>;

The reference memory map suggests base=0x9730_0000 size=20MiB

But since you say it's relocatable, can we just make it dynamically
allocated?

Konrad
