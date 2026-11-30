Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032291;
	b=0H4tZ/eM9w55mKZnQD0MT2ACW0v6QNq9jJL51ni4oH1+Uivcwe2zB8IEf6o7SCBT84LI
	 QADDNyDiCtLXj0x3wJplNvMX9LKlVgx9M0CZyXfbD0rCt5rJXAn6cV+7p153QcfBFFXQF
	 3kIzczw7ZH2S3WMjShP/FTJeR/WbGe7ozRXRrV6RO4QwFDpMvjFKkQLYnqU8nrg0Pfvhr
	 NdxGZJFJj24oMC5ODeYjWORqVh0j63z91I/uZQpCXA5NkxfOYZRNHtRZe0jcC9S+92iEr
	 UwRcMSIcFkCsuOLlEsspSc5dRIpysoUl8YT0/IIIuoDQfsKQH1bLfoo3bTmL479Brzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032291;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=;
	b=AxQMaFh3DvlxB4Bv9UXjCveV90UjG1/kYCttracD53da4mMh6V1vDgguBmTCGmP7ncpP
	 0GLXQvTL7Bq+/LobS2o6tZR4K4yTn7jJF+vxPUlhn5cuWwb9uPbvqS97+FmW/izBAy8bH
	 t+dgh9QAdzXl/7G6NaxUyyY4rkqLEwr92dx6+P/5ZPszT2Q8s/PEB0vjMhWilHjd9k+7A
	 Pmd/V64q+Bk7S9Jy5eKReBMJywZlEL8YfKEruN73vehtB7h/fDZ98riZPEn9t87X3Va8X
	 65dC3W72nA0r7i3ZdNK5TB9JTd0RYQ/j1SvpDL/x6bUvX9E1ccoipMm2KzUpElT308w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kTlXfqAD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XGlXLUfa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478F8606A32F
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 478F8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kTlXfqAD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XGlXLUfa
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V7UO1866246
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=; b=kTlXfqADwrSy422J
	Nj8xDugsIBXkkC6LIAiVqm4hqK61cbiDrF6Vhr0A0LR3d+oqOQOZFTC2JxhpZDzX
	IKFcjCfs46EXUNPjz/OoW0MyLgcVeJ4u8CQpqTWz0jMRsARaSK625pH+5FTROK+F
	JV5cCO3/zLqHdMfvvhh8sdO/xrzlSf+j/ouXP1u8oEBSjBpyF2cgOyOUVf1TgDVV
	d9p2Irt+6PlzMAHhYeL3r5OUCdvd8aLEACkvRY0KcbzL2zzGs3v2XJ5Q75UDK9BS
	JGVa+i2wJ1XZukVRPIJF4LAnmwLMAbIPLm9f3AhXolzdCrmwAYNNPbhJoz4mm43S
	mWN83g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7dqnh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:30 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso23361191cf.0
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032290; x=1796637090; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=;
        b=XGlXLUfaSIhbGY7+bVNc/dzok4rpq8hiDttZsXtXPP92v7aHFaIR9JOZDsi2WiK4mK
         vgzQAg+mjxp0zwLQAvwLR4xuitj9c6nS2ghizojBy8cE8/5NlFSq4L7s6VIWWNaldBG9
         iMiaR1OXdXkaObJhFTLSb9+70LJLpChzH4P7XZuxR01K96QvkQoWbjDJmNpK8YmguE2C
         XY5es83z2gy67ipNS5Dof1ClP89ODQ86j7YEKq+c0xwq4YxypKljM6chZpa99H/ii4Z9
         zqURSbmh+l0W5rFrROJUKYMedCby4aU3RviG519CUy3NgJ0JcGUOww+AsjysTOaZENvW
         sN7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032290; x=1796637090;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=;
        b=lMkqsnsiKVJL8p/aELvMx4GX1sVpjFbM/Fccflg1XhiE8KGy7s846g9g1BxZwseRwE
         BEUblubV4oIuzX0gVEHVQ/8xmRI/2kn/Iyhh6tJ+iE75qVlj52x1YUKAqpGg6dFURkyP
         u0TZML/rw/p0KrEU035KDIGHGmYIWLEB8rd6qdgko+LghaoU3U9UTc3Y2QNlplLfS1DU
         FdFJ6MBagLMdS/FBa8vfDaCv0V2GtS8vmxaAS/nFSjbOsZ8aPPPWut5GKY7fvqKhE7cq
         CFLDQq1ubT0zH5AIueKWlrXMD7eSoRfEwWHZGs+k9omMRNsxi2xDCuqEchXiZlNMrEZP
         wTJA==
X-Forwarded-Encrypted: i=1; AL+hErGz/sZbh0UOC/INC3VPFzRKD1enxvPLYW0Xpcqz6BnTuPB/oPEymurXHTcy03uEu+PlTIcLhA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9wHC7M6yPNxN/jX2DSLTp73wNAOkoi/PvxuHmgJUuMi4vpKYr3
	NWtfb3ME4s5PH4BMCWGxkZ1Ka3YKkl7eKvi3pUggjLcMxG/cnbyz9Zb11N9V5Jl5gggZYltxTdT
	P75gYyihN2SCHoNxBoDFhcjLl7Ut5Dwmek3+UPf8nic+AfPw6JT46ZzvNmQ==
X-Gm-Gg: AZFdTZfMKfe199ivIKNgUkpBXYtmODf4wCZ7b7ianwXSpabF4wRzNATcbi+2RWlYI5y
	LCNOK02O2TtgAk2T1y8+uw9IFoX4nZJcVUKwhOjL+JMMNjXyoMBuQVJ9cSbn7pRRttoN1AWuem5
	wIVYXetDEjJNFF0WjHNxErqWMvhWHjU/xWNZcO7DYXGJGUslSIAYPZVY65i8ugBPWev/e5cCqvA
	GJXoBFFwQUChXiS1EWEDkG/yqzYK+BlHBXopaJqp57oA4ZnbyuS2abLCyJpNKujmbs6PGWDtjR8
	KNoO1TG8HeVB4Vo9hF/F6g07a9DGtl7h4ReuYNJ+wMVfAs2B1L6wZS7q6C4V8o2tJH15q1W8BRr
	8tgUEcBcpoa4uarXCHs6mB6Bg6zYnQ/NM0DkMw+rAsUsR+R18uL49CeN2UkOMkXzHjhpJvbs=
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586479951cf.2.1796032289767;
        Mon, 30 Nov 2026 01:51:29 -0800 (PST)
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586479641cf.2.1796032289321;
        Mon, 30 Nov 2026 01:51:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:28 -0800 (PST)
Message-ID: <33a24c41-d552-444a-a67b-9ee3a2469ac5@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:27 +0100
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
Subject: Re: [PATCH RESEND v4 17/20] arm64: dts: qcom: glymur: Add HSC_NOC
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
 <20261120-smmu_interconnect_addition-v4-17-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-17-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 4ke-py9OJUSHULpKlWz980vS0M3cR-6-
X-Proofpoint-GUID: 4ke-py9OJUSHULpKlWz980vS0M3cR-6-
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d4722 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Ql_0gD-Md5tm3pNnaqUA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX7c27rSWPAGvI
 dZxPpetNVPCu/U7APKW93Cm9pQ2O67W+XLNkNRYGY1ktaIP20+CQZzxVkSdujWiOybnXFYS38O7
 b61M3L2wxM184t+2LyPBBqR2Z/I/KhE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX4Mc8m/K66dhH
 j/fJeLD2SVU8r6U0+2Q9uPHRyy/GLEJHp12PRQzI+ymbXdR7qsBCQaYjcjhbtavhcfKIw60CCiN
 1NHdI4lTqN+TrS7LJPp0TUfCbJKkM7F58o/cXkYrJtD8aNrJ4JV7sw9gbbAj8HCwcSNnn9Z5DAt
 aE772JTH6/HUMYvSPLcuDC6LqoRU+iqIeu7V69ahzoopXvn4ojCUU1mdtP2ySbfBhb0QYqMwt9/
 F3kehWELSOiuhL8JzBfy+J5kKv8STTy5u4T5uy7Rw7NdD3RmEDqa8wJA8T+xSHpkWZsbv/F1IWR
 BnSpLsLaAsh6ZMGbk9DJZNHBBVLUyzyOVuXe32Hxf/rFu7f8cOliu1PtWwpR6t1tDWze2hvE4Xl
 LFEwQH4d8HDd6mxmzw5lFUKYUR4Y5y6n48hYCazqoWNVD7Mima6xtUIAudM0/de13OEP80NVLQV
 8YulPgzDRPGdwnb69VA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Glymur the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on HSC_NOC. Without an explicit
> interconnect bandwidth vote, the HSC_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
