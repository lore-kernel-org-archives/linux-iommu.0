Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032285;
	b=0N26M2Xulm3R5f5DERSet72YKsvb925dolBsB7HvDo2eSyRG3Y/ogF4vdMw3C02ntEro
	 opo9+S9CH5HdrDP0jHEs6QjL6BG/u7CCcuB7gIidgr2x13AaML+j3ZRtM06yBBcMgWL2v
	 a24j31SQuU8iMdHFUlmLHDYqcfHEsr1qRcAJyK+xudeKHpEZquQ2OFrrRHKpSmnpQIXdA
	 AmnkERmXssN09c63sRIWk9UpK3TL5R+Js9jjzGT7XCAHGbnCZatUcSxGGUhPzpzEc7/R0
	 pYEs+Xh+O4WPb2toZPUxDFh25FAOo26O+YCWfm8yMsjgBwcVPkhznGo524EEBtGk88g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=;
	b=TOHdStgn8R8wVLUSfZbxSNt2OSLoZfJU80gIVgvOYqpJHVcrK3Fm6vfSWmh7HUFfjYl/
	 Um8yAdgp+Kq5m6qSbbX/+qTmdUln5BFCMH/uagKsJvzEtDwLc9VUtazfjGhbHuFXYoGo0
	 m4NgVp6iXn+Q3BK6GP1h3tUueCMZGG+pAFORtKchSKz9K6tpvvJopaK2x2o7n8RbwCEwq
	 YXvlxdt4TuAGPXFHy/FQlx/m/88ZOUrvBfYpbJcGkljfzTZ1ksGUG3ZJq47hs89fy11OY
	 jeezIlXgGoOnfJ2NfViZShA0ktg/BxvJ370x41c8K2zu5YzzB7OJx4Uu44F5AAbhRvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aQE4kYiz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="PQ/hdJ4Y";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA7C1606A6B1
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA7C1606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aQE4kYiz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PQ/hdJ4Y
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Xlm23935663
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=; b=aQE4kYizhQ/qPdf8
	vDBUYQHdKJu8D/ciuAACBQkyA/L5vf1DxX15RgKb3yyGC7fp694pvxabuZMXAO9J
	DuBUZiReeVl0zuDYLhy0UbjxI29qkRYMd3sq91dKGdll9wEvvnJwxQz+/kTSbKPy
	n1WzNnF8ZF15ePiLp4CrDacGr+hKq5NrKKiEIq5kgGrA6QtdefeK8ZtDKF/MhAdx
	+SO73VhMFpdm+/pmBzz6rIloTipm3edCUEbhtuT6RsAr9AW8UM8F/ZjSS/w0/5tX
	qQbMuBJ/PZPf9mIMB1gd6DNh//EZ7riLs2eCGEelp4/xgbg9OpqKbnnqcwk5012X
	Ycok5g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyj6eh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:23 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5360b8cf8f5so22398831cf.3
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032283; x=1796637083; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=;
        b=PQ/hdJ4YNu4I6KoIactDwTX2piL/Zps4e5JiCJKjTsGbTjNOitsugtSU+SjmMIU+Oy
         eI3oIf2pjZs2ywrYaVxm+tnzRvbczNQA3TM6gyHI8Kqi8sROIolHGJJgkqgkobmu6HEz
         8j3XjTw0T6urUjkvm8Vw+nhWXQAJTF7wD5kZdL7uuP0/dbAjKEWoUL/DmS/ov5xK90pN
         Dp1aR2r3PEOccoe8tbc0frMNssGPrxXJ4CgjiJU7e65JFlyAE0GDYo+Vn5E8eXhviU+E
         Am/WZlJH72ju+v4n5BDR8CLfuVt1q2JubmCHwDLeTnybaps0R45duX4ZH8olSGiy5ULK
         qfNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032283; x=1796637083;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GHx49C6cTOP4ZuSjVl3uhZ+k0IKSNAOnggTG6vB3Hms=;
        b=CzJDLWru/7N2qltScoZ134FPcSiUXUozpmUorIaJxz781sZiaXvdZ+TCXT0KHM3Ksi
         wbzfELE55RcEiJ28Pg4zTYP4WL7Z7W0ZFgpz2xaUS7sqTF53tKhDUlP6Leu4mYmCIqgL
         jcKo7C5vmvUp15YWNgo2eUv5kCwUUzxOILbIyIZZeZxpNWjtMRMwZztQsD5YUmVJGYcD
         gr8sAHR9QzEAUga03aV/XMLkzSKZOIjgIAlloyRKoCkTu7MW/ij/ipA9GM/9SRPVIdUJ
         rqkz/TfxLM+Hah+nyF1KyrL+vGvkKH8LeUSBwuJPiu+J4+Uo596YI5ovZjpqLX3Tli7d
         YfaQ==
X-Forwarded-Encrypted: i=1; AL+hErFptEF/emp4TbsV9Q1YWMhwXMHvcQGcrGBUdMFIBSpjQAMwtCqFXF2WlopoS8llKMpzU19hbA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8DRgWiVzcsDtZ0qMpAuC09P6gQ36SapSdNDTaykDTKBXZodRxg
	611HHxHb03Q3kZBRV0VsI19n908vWsi8IJ1e+g8TCf1vFpS88X7EuAMyeaI0bri3VS0fvKJcdDb
	gUrvcNiAWfcBCYGdjjlcllvdZGqrqrfXl738sVazHK2kEHsDo5ej9JtYH0g==
X-Gm-Gg: AZFdTZf3nHOf/iLrzPbO8+sk26Jg+ic5FSm+dtySgh0zDLiOnKu1GM7NaQQ1oMT0Q/i
	XmJs9Vd78l3EPPFAu4NT0efxVHEqlwHV9p9BUmBKzkZ6UfUigIJepSeEgDW6rKTnaLtCaX9Sc6x
	fEHfFELtGRSFoh7IWX/khDOuBOh4SNSQVhXutnZUTO0DBYcPVaD35o2SqiBqdAGcFXJAT3/px6Z
	ZGEL2NeG4Ttger7CtmgsYF79tnGCMKEyv9f78AMytbgbUYFVS1qux+42rqsNOHA0yp35XPMCpye
	pQuVubg49BWjskfgCajHHO1P1nK19lfcylxZmdxLI2wh6g6xrst8IHgTGIYzQvK0CAlQM/i3lzV
	6L05wLnTyZBj53M+lzJ5PfNXlMZa9iaYr/4hqHY9/fR80rvq7g1THQp1VorTz7vhKNLSbc1U=
X-Received: by 2002:a05:622a:ab01:10b0:55c:ce7f:400d with SMTP id d75a77b69052e-55d769e9f70mr554658511cf.3.1796032283080;
        Mon, 30 Nov 2026 01:51:23 -0800 (PST)
X-Received: by 2002:a05:622a:ab01:10b0:55c:ce7f:400d with SMTP id d75a77b69052e-55d769e9f70mr554658261cf.3.1796032282655;
        Mon, 30 Nov 2026 01:51:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:21 -0800 (PST)
Message-ID: <5f304030-1904-4618-92e3-72bcd00167d1@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:19 +0100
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
Subject: Re: [PATCH RESEND v4 16/20] arm64: dts: qcom: kaanapali: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-16-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-16-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX9Kdj5wTTKwqC
 KtbOjTDuOd3Qj0WQywP4K76eGC7HK0JccUr3UvBgiZnaCPTZyNz1z6VlWThdEI34yzDSQDalNqv
 lY96z8M5Gab2tRntCmgFPdxcvrv+kYmhWFkAvvpcZiyu9p8c+Id2333UwAfCQCpFwOYvTRxEhV4
 ST2KTbeHDVOkrr6kAmd8Ipu/dgAGWkHX7OVjx5hCMjIyKCCtCyhWVGNkWrvKxpJNvXa/ky80tGm
 BOmrh5x/vVMYqxmVqEuHKkDTwDGtaUoRF+CC4yVrDP4Syd1RADCHTItgO+L7Kuljp9fgSXjrkWY
 bXpuvyQa1wXCkTrL9H54JA/ZY+BUu2+u8Muuw2Zt/o9y4J5ki/zOVqSNG1xY9avjTMYtIUNZMbl
 xfM3V3FMnT+qkwgVy2VOdkwuneZ3RpzCc5qQthvr1zK/VIfAi/CpXSjX+0bQxlS9efSEqS3w6TQ
 qS6gtGKKwEZkVDaS/Og==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX9ffeufyEZsAP
 mQ0PnhqUAOHTPX1QSMzlY0fUTUcbugXDt+Q3rxlqKUREycxUs+LO7Bk6m5Dy1HW0rRQG/MzMVze
 kOyWm7hnoecA/mG7HaTK92BpBEh/m3M=
X-Proofpoint-ORIG-GUID: rS-14VVMrVadDAbni8n_aY6DFQgb3gFY
X-Proofpoint-GUID: rS-14VVMrVadDAbni8n_aY6DFQgb3gFY
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d471b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Ft5VuHfyEHqlg6qq-A0A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Kaanapali the Adreno SMMU GPU TCU is a separate hardware block with a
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
