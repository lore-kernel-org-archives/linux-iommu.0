Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032200;
	b=dxNL1OpPrgtHGlckguOkuCzrS/RVuC2551wZojxXhtJz3Kn+fL6YYe6vk4G/2GagcR0E
	 /h+TZRRPK8VdAru7AHJ7OvDTNEc6baUceiXZmMvNS8ioByhZ32jkMd0a0O3swUn1JjaSo
	 2csUzCkpdPoj51gb49M/ekfrWIjgt0hojmV3b8wUuqzAuvykzPbx3eTeuDrQSh/rEb019
	 2tQL05C3R5XwDxMfxazjXl5RpT2v5Jj3K1CthhOy1rSaT2G0FevATQ5vURCEBIsFCnxCd
	 YA89NmkdyMoLt4bkpkmdnzBMbkMheBlTB6MDR1I5G5TWpT95TrbNRok8oM7QQKBTiqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=;
	b=ekaIuLr0G6ptZd4ytBgjZ4twioazelVL+d8vVnWQLpqRwXHoa7EuGtjok8XcpaKnf+7o
	 BM03rsSheO5gkow16pI9/g+0Ja6FHmSgUUQAOwjp/Vw6Myng4SG5PGqEVS5zKkxmdQ25J
	 FlFYcQ6kgtsRgNIMVoLpht4Co7ckeupg5m6Cz0iYfvZpGZxQmKK1s+25wAy/yEgOxTkA/
	 oaCYUDlsxJkUF2IPxvlEFy1gUW44/ak3vS7jk9S/VdPxImzXEQLZOs83TLWylWuyQ1tcE
	 bAb8mGHjpX2yBSGPhJb4xspLTwqYg40HRdYR0ZLyzpkoMkNzk3WJ1hJcJri7CR+VCFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OIEt0g9m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PKo9+LY3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DAF606A338
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32DAF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OIEt0g9m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PKo9+LY3
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V5wt2284186
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=; b=OIEt0g9mXnn2dJE4
	k3omR7l0urXU9VVwrFx/0zTPCGkunyrPXduDtHO+zSWd/NrXJQGDfAVL/pALjMXI
	3xiKlr9Lhgb5gI06M3iKOWQ4Znwl5Z7T4307Ci1+neAhhDBPuVTVhDcMB0mfop61
	kcUKm/6DZonXbAHGA2Gvjz3ADmLf5/5khjTtjbpJEAkUJROvUnsvvb57ESS7hnIX
	In7ykv3pe/QZINZiySBDugaBfCW8CQ0V8H1BuzHnU4htLy0kvYhCoQmM71QaaZP1
	ejrmKt3C9x5VQjHWlIeXaT4g59HxGhL3rzC/cJ+7OPlUecAJJLMk76bYgFQd7p3j
	3Emo9w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrbqm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:59 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc6fc65ebso10891281cf.3
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032198; x=1796636998; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=;
        b=PKo9+LY3SE0ZnKnPd+EXzC4NNw8uiJSaSarW4ioioiDOwJImnLkoD9ypFJDKsQlPli
         dQalXC2s3H3VKbIQh4nmR7jZeTSb8zlmUB8AwtS449FOddE0ajifJ+SnjZ+ykVIQFUeQ
         z1xwxE1B9DSQC87OtXVI4ETSTSo4DO/6SBnITnuA//d0HtadjCPEvmtZg/W7S/J14MJq
         zkjqdZJXsbfOKZ0Y7IAgpy7qLRMlzEoHR6wBOCxPpjK7ihiPRuGrPqDlPZWNSwq69pqA
         ZWCf57PXQiiogW+8zE237z+CDIeJbE7mXvcPZ4DUYj6UbBCkK1dFt3HV12SB3ndRoBUD
         do0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032198; x=1796636998;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=;
        b=xMaNk3tvJ94t6nX3HL5Oyc3ieKIuuPC10ecj+WqE6IRDCcZruHBTCrmCCtFf0JEfDB
         dqSPA0x4O90QxCpC2ZAqsBTKafMGymVbaPd5CA6UuuUECPlR76UqVEpkUQjU+N2FEGs9
         4/5KRl/oBOUrPn9F3cLW0oPrz67oKf8b26ekkao3+I5K0TZXrBQByCH8fBdsJ8HRPNEd
         G8/s8ig1K+8EmZ3bXv8Mtgyw3kuaeo1nBioyNpBQzf7Vhyj/2DsfJqN6ZyAtdKwy34K+
         s01AZFftOxFRMR7XZZByx9R8merbUpkVuG4ZKdhJ1QuroYfsBkIiNu0A6hJrcfQApOnM
         V0HA==
X-Forwarded-Encrypted: i=1; AL+hErF2a2HxKEjHKnpQ3wHQ1m2WzaZIy/aWiyyZUHDkou6+8U0I308LmX+MtW6tbWbQHB6+qkhSBw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Vn3GbR0sGX4l2aDE2cKUXSgwkRhdzOj+aAEX6entKSx2vo5oU
	NJ96SPN3aseh4noGk3s0vcmlkwlgoyzGLetYnMYoFhY0V/z7z8UnXgHtjkaMPmDGTGKDocuGRgv
	d7anYAPzxshnc9Z9sMnf+IHgbqS4hJFxHEHVkcheT4Yg0FQDRtyFRdjOUMg==
X-Gm-Gg: AZFdTZfriUeyzpEAPTLMIOfTe+9uMFktPYbKdwyt7we+1TtnaGSR4217RhXM/I4mYfK
	7/KnddNY9CaweFUyrdirTiitWHfCiBFe6Ck+8aCjdgMgEEvU244TFxSaxYFsB4AQzzF4PZ8Qk6y
	ggFemD8ELGfurrAMf0LgIV+mgO0cEVvJ/tPcL6OvL08You94XntnPGXjxJmY6Vyq/0GcgHlVKGg
	0gkGJ9BHvclUeqqcv7j+TpgjlHLiqx72vHLbDUpvNvcLfpfDvrAkap8ySWIM8u21k3SLJKnyrg9
	5J1HhQ7DO7leQrNaHy+GuwJ9FzBXn0KznjZwKbDwuhypUPIHjBqJNRYwdTGkf2QQ5PEs2yiNN8t
	ZR+HiM+NfVo0IHU8AszmBpWulYOqRHZ/CdxJsnhigaSGW/wrsjZY/TTAWMbX77dyhtbw1gxk=
X-Received: by 2002:a05:622a:e411:10b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55d769e8959mr553550631cf.3.1796032198521;
        Mon, 30 Nov 2026 01:49:58 -0800 (PST)
X-Received: by 2002:a05:622a:e411:10b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55d769e8959mr553550401cf.3.1796032198125;
        Mon, 30 Nov 2026 01:49:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm159169766b.32.2026.11.30.01.49.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:57 -0800 (PST)
Message-ID: <34b51907-f875-4445-ae33-ca4e1d4c8a46@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:54 +0100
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
Subject: Re: [PATCH RESEND v4 10/20] arm64: dts: qcom: sc8180x: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-10-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-10-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d46c7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=DZhV75aefbaiF617SlkA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: Kjzbij7r7fIsBeBAdRFztSDySuXyMylV
X-Proofpoint-ORIG-GUID: Kjzbij7r7fIsBeBAdRFztSDySuXyMylV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX/dyFIh/JzTJ6
 tLisOIaiGwPT9PPeG/A36rjfyBUtRThvp9t8Wa7hvMuA8kz7mh3QIInouYApIAkHSJJp5unVrvz
 HvzKY4odWaY14TGhE0w0QaRQSfiwpp4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX3yjASzsFuLvA
 xDvysQZXZM4Dsr9xub1xBu2zmd7aYaMLeu5qfgPiDQR7X2izZE0obY1GCuf3sVDiqkV34FcKtD3
 YDDETzHxYXgspYIbIlY8UVidqekjyYis/ONr1lzalqPEHyWYOWEuA0Z3t81c+eSEhIBLU3wUKiY
 o8EGurL2sfnEtV2nqB6/PP9wDlX+PmTQv9ZB3y/8zXXacwafYcAEY0ue0oKayhUcI628rBmDpnM
 UoVHaSM/R9UQc0pMbROlpL92YGwkheGRgQRLJsutOOKScyGZhHMdzFyDAFQp81GllXFpaJGD7gF
 2HN8lAIfvCXlvv+VoH2QwIQgkYKBVRhMuKFB9rLR8S10YGpOoVeJSj7viDr00JodFWD9QfmI8am
 whlkPmS1n95dIOL8W0/qjiJsHGIwA2T8yDL+LQwkNK6v2agFjMm8uKJuNZM8DRWQf2ZzapPPeb3
 EGOpPisrElI+AGYwhCQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SC8180x the Adreno SMMU GPU TCU is a separate hardware block with a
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
