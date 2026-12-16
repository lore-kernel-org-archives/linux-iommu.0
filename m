Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420385;
	b=4JlKvMIY+xhrpnDXeoRLCWBYAEIc5aHyPoPtlbKNxDt3fivGBp+SoenwAeK7so833VVG
	 zvADmRrrv1iRPfF2lme3KoSygehzVifej98F8NNJ11TEr0j9VP6mSwe6By3YErAObCEAN
	 4AUM5TaquJmJjtR6zajSK+MWwsf/Vv0okbtcJrx3GctlXzuhBR/iXKxLXyK/dMj2KEZjc
	 3/+LhB4jY543ehv36U8OpEK4Pz1BgzvoqbIn5kUfElGv7RE7UvfDKw+7AnGwAZubolswU
	 V4ssH3WgYTxD8ZOFiw7YPXNXEYYWosSNFZMI7m96BivNZpS1p7SjH+E6lz65AT6fZWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420385;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=;
	b=eFkpkX7fL67hQYe+jsWVZPGvCnXpowWupFIYPVFMQFO4opObC+983yRX4jsfFU77n4Uo
	 2/lL3fXWp5gTV2UpuVulWADjS8HtpvoW7IluroOiLyjl5ojzkoRnJuVkkjgO+B/maysvX
	 zewAfoKqLxOTnoLlByFpwVq4D6IJN/D9BUslO1GUZycEGROSbQctyzCil/OOk5mXuDx7W
	 HYQAI1AOWh8rYWPtXeg9h7Jo4rshPkZxilcNXdeJ7zlq325j+m7trrm9r9oA42BKNxryu
	 09iIZ7dAmbgvka8uCkbTZN4pXiz3+Vidhn1FAxGkzS7aAxgQ9w68NVPSMeGR5cyrA0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Mf/2Vyno";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DuGS2ato;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1876B606A326
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 11:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1876B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mf/2Vyno;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DuGS2ato
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9qH8O009179
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 11:26:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=; b=Mf/2VynolSQDF6gE
	zkMxwLIwOptMQfcfV3UMKAg5QtpeEiBoBze/Zryj5++A4VM0yxnqIxfu+LGGtMEO
	QYTByRynwhRJZ+BuCCNekxka8ZEYoa8t+iaGWXcFeRvOyqLNm4Vs1PzP8zw+jmDX
	RvJPs2RaT8qgPyVezgPTEty1spyscCHdFugN5b3IcbLxZRJjzUhrd8MK9SkVU17A
	DdMY+MEHD9V1YdMJie/D6oiOArudBQjM5WALoHtU6qQXZS/yzDNUkS19PlpGEjQJ
	H2vb4J8xNoEvHPV1tWO2GAwrQfVwcMJvi0gBl9PrDnvZCz2RDLq7+JGhDxIvecjR
	X6yc8g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gfw3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 11:26:24 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so2519701cf.0
        for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 03:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420383; x=1798025183; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=;
        b=DuGS2atoxXoVxQ+SMzhR0TA2fivIYkweEYWAiKDLa3XnxAcKEZbXnPw0kEMejRhwxi
         fm0FHl1ssalho4qoWvoC2GXCeGD4ebZGHAn9ntuM7HPtIPbNumLm1qLCKOvlEvgtphdR
         cmdSGbiMy0RAluMKFVDpoiQgho+ejUMEb71nP9yGAcutZtSqSJVJmptJJXCVHw+H+zqK
         HLS04HP6y0+nvvGBH7IrAHqw3iq3utGB7a9skYjm7Jb5Zl/tD3v5xbFSPh8HFZeKrcXK
         5WeDUJhuNGEPJzcZeX1iz8WCa/r/yvjwd2OiVrm7L8F4D+c0LBhAQlCWjuIt9sOfehTM
         jJGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420383; x=1798025183;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=;
        b=UaOc/zYJNV1uCdKLirbG/LjUQH/dyjWU2j8+Kzc77Lf4rKY30IqBe706IQS1kd5wT9
         EqR0BcczPt1Pr4qSy4Ck5DO000oqUbPuqUaJrUsYzlMWWqWJBiSfK0NPkafxdzzedc9m
         Qj68BCQIuuLd60i0PIkJ6kY7P6fiPSAXuiRSLMRrKjrWwaoc9xnZft5TRdFAHMfrW1/m
         K1NELCfUZ9Ne0KJz6D5CHMSHLdhfVJuhoin4y1dRSYoWAEE2Nl4D6bs/rJ0QQeQGdBqG
         C6gG5JTMwqlDDlEI7NHWBwzEGv/wzb3N27BSITCbHWe2UVkEKPNr0huNF+iI0zDd15Hv
         ZshA==
X-Forwarded-Encrypted: i=1; AL+hErHDdlfvHHC7MCModzA32mxxsxCImDyocHCXmFuTpbkXWhEl25Tia69y52TA0IkwpqTkQIWkRw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHKQPD5X/xtTJvtHDt8QdtU9qxlBsKJ35n4MJQpUXUa4O3O5Kj7
	Tmae66dFAlHFGCDTzBFsN6kPT8x/K1XxNWjh+CPOFQMD4Xxol1dcVupN1hCQR4S/lex3njbwdJV
	aLzLVi9stP3LFyeu68/6trf5twVBdrZu8LuC71m4LGmndpwJA2c4VUr+1VA==
X-Gm-Gg: AZFdTZdR9Ein3wzPvyR88Wt6ulMojG8W3aK12Mj5YMCHn/K0BGMoCfn0uNr5iFEnKyE
	TKX4XFavNHCS44ChAKEE6FdZfwD1DHiPYZDUdzDhiQQq3Xk/08hvS0hspIDJ3lpC7S7T8Tn5ylk
	k5FUMzhrBcILZ2PKouNJUtADu5ZNy+9CZxxrq0R7INNg2WCgShth7E5mAVjpHevB8PPQ0Bs71FQ
	vWylIF3fQI5gPWP0k0LzEt8plpft+LGhmVfZmRZA7bwCc0yz/40fDjVZK127DDpKb9oZ8X9nMyA
	GqhsURUtBq8OGb0JSrW1p54LIXNjS8mwqfa4fUNsM796tmxFXYyZRfKC80fJDjQfn6mu4ttQuJb
	ghosDXtP8h2d5tsZbhToh+vNGqyx/r5MNrr04J5Y0X7k2lkA/5py14d7nnruAc7ElS7K3kJh2tf
	5Cb4BBWg==
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr40102141cf.3.1797420383272;
        Wed, 16 Dec 2026 03:26:23 -0800 (PST)
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr40101741cf.3.1797420382764;
        Wed, 16 Dec 2026 03:26:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed40aesm68258966b.65.2026.12.16.03.26.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:26:20 -0800 (PST)
Message-ID: <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:26:18 +0100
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
Subject: Re: [PATCH 06/12] iommu: qcom_iommu: support non-TZ-managed instances
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Luca Weiss
 <luca.weiss@fairphone.com>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <20260809-msm8974-iommu-upstream-v1-6-87f5cd492560@oss.qualcomm.com>
 <08bc7c0c-4e15-4e76-8ed0-34dbee36a6ce@oss.qualcomm.com>
 <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
 <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: eEq5gX-G1f07Nd_h2lZskt_7IJmtphtG
X-Proofpoint-GUID: eEq5gX-G1f07Nd_h2lZskt_7IJmtphtG
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b227560 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=SXPox4hB-qmAgDONS-MA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX+d4MHbiiEPkv
 Olzrb/9F+fZMET3Dl+wFapm5rsBU04MFqZMr5lFYcoJV8ff2sIxGy+f49OM6UE55uEf6h/fhqdJ
 5iMMfPRpMftliFyfKhfeYj9299gK3Gs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXyROlZWGCa5Yc
 BnRSaqHfESPIU/BLHiFgIwaHxEKG9xjWw1G7eMe11yczMtdVBuS+I9SOboMvUzXxsrAqnLH5TDp
 HAa/yqCMXc78+RLPTiWxJDIdz2kLxKPVG5cTsULViHmb5aminNmfBZThH4m2SOb45tlnGSMOnEu
 JGqluv3ATai/PIhxdzasSiDHkLHdXmMfSBMpEcSO99pzWqnWxJtZGYZbgkaC93NqNXiO60x+zAy
 hhxEuMGNjJvXyTn1BQFb5lcpuLZBGDRvSoolz9hdCli8oZbSNH1fIHBb0DCyk2QeZPRJ9ko8yuJ
 FUJB2tsJ91TPTY6A4Jgnml7iM0i2O9ytqVBo4pDoxdcnKCZT0EC1WUy8Tav/84FB39gGRRzx0h0
 Aqt1cRAMAJYzrO1Ufa5447nXhgpS/L+ZNmYTKRAMtMyiXGv9/M/RZax7sxt8q4R7DDZ4ePquftL
 xZ957XUas7ZGGQraMWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 12/16/26 12:24 PM, Dmitry Baryshkov wrote:
> On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
>> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
>>> On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
>>>> The GPU on MSM8974 has never been usable upstream because its IOMMU
>>>> cannot be driven: unlike the MSM8916-style instances this driver
>>>> supports, where the secure world owns the SMMU global register space
>>>> and the OS programs just the context banks after a restore_sec_cfg SCM
>>>> call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
>>>> up its stream mapping, so attaching a domain leaves every transaction
>>>> unmatched and the GPU faults on its first memory access. Verified on
>>>> the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
>>>> secured instances, while the GPU instance exposes its ID registers to
>>>> the OS (IDR0 0x78034404 / IDR1 0x10000003).
>>>>
>>>> Add a non-secure programming mode, derived from the downstream
>>>> msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
>>>> program the global space at runtime resume instead of calling into TZ:
>>>> clear sACR/sCR2 and the global fault state, invalidate the TLB and all
>>>> SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
>>>> downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
>>>> fault reporting enabled and stalling disabled (sCR0.STALLD, matching
>>>> the downstream terminate model). The stream ID map is per-instance
>>>> configuration data since it is not discoverable from the hardware; the
>>>> SMR index allocation keeps ASID == context bank index, which this
>>>> hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
>>>> msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
>>>> requests to the L2 slave port, as the downstream driver does for every
>>>> context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
>>>> driver never needed to touch it before.
>>>
>>> At this point, would it make more sense to retrofit this atop
>>> arm-smmu-qcom.c given all of the differences vs 8916?
>>
>> I'll take a look.
> 
> I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
> concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
> depending on the firmware. But, I guess, if we ever get to that point,
> we can let the board select the "hardware" compat string.

Can you share some more details on the "either" point? Does that
depends on the SoC? Or maybe on revision?

Konrad
