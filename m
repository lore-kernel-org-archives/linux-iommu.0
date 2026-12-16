Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420303;
	b=3HdF+gJ7pOKArVOE7PMyJm7BPm/xr/VSewRyynBf2lpU+dsBOOIoDun77grqGczK2Bub
	 znIsJqJAbePfA/rXWUrkEWLY63knuxbI2bOYkgiUkQERWKOJioqfdJ3v3JOXa+0Li0JBY
	 kIAuL7MATc85tUhJUcIFlE621TzciwXNC6vtqqJ6fGjBS4RGDHM8gE1kau6ocOsnyo0Ow
	 b0aSzN9C/h6hNGPyQuyI5VT5lkqHVAvqR1cL6x6i/EWjiv/sgyrRgqgq0IJ1ex9/oEnrc
	 qRCsjIAYfeJJvaxHDKen1zY/XXCLeuNq81QO2o9IYFynhE0YbTlDzJj8QD+Pjf3e6Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kVGUMxom/N9IxGhADeqve2D3qiOQthY/s6br+cqwGW0=;
	b=HynetDf/n7W3I3l1KE++16J0VDZVe0qTbq0oPFfTVSNkjkg66qcQqCCS2VBQq9nEy3nV
	 cq61yGszukNzOBAawGeQDOKeGacB2RrLd+aH0Ba7Rd7hjCEj7mSWPWVMcWfNXFCKM3RXG
	 DO4ak0i3WwKhRNvjitJMZkAVZoL8Lq5objznArJpwWwNoFrGzVnEK6JMaZoOsyUPOPK2s
	 BY+CBo+KbBWRNPU+zl/P42IycqumAWhhTBKKgv6peOqwQlHdh3PLCAyd4/nebipBRl8XZ
	 30Kjv1gorZBSkiaHLJ4ai5B7sWXP9eWMbq7SP+AXB5Qrbp24Kd95+e5eeIq+5QtwpYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fR0RSi/R";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="iz/nghZB";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31F4606A327
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 11:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B31F4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fR0RSi/R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iz/nghZB
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9XFqd2646073
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 11:25:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kVGUMxom/N9IxGhADeqve2D3
	qiOQthY/s6br+cqwGW0=; b=fR0RSi/RUIB+omktOQkRUxNRU5Q8e81lBJsXt06J
	JuxRMXkhvSnl1q57A5+SWFNy3AS/KuP8+8rjePnvnwQEwP/dmI90qtcDQHcf6RXz
	775BEZq2wViSjEL7LtwnfV4k/PTVHI5uPjmKh4b1uaQHswfmrV/CfacRfviwAMAK
	wDH1KgQP2DatM7BFPm9UDzzRFgZAWebGy0rUHkoMTIyV7ESW4fCbmIDZQWRP1Apz
	rk+kph8PjnEsYgZdkcshqQYwaa8b6GF9Fio362C9MASmKkLzaNdMZaYBxBxu/5rc
	yeq/USdP1tP+jpZ8LnnZgZf5J/XkFgIGLJFWeKEbJOxqTA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46gkxw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 11:25:01 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eaf4e4f92so3148981cf.3
        for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 03:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420301; x=1798025101; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kVGUMxom/N9IxGhADeqve2D3qiOQthY/s6br+cqwGW0=;
        b=iz/nghZBCsRvbcqjaJsNd2alrKmAmm94ec3WvtuaRT+u0X0ixWmGlyy7XsQ2cRNbpB
         QJBhtdaGk2/STHCq2KQwUkyZxWLXaTm9Uyvmc4iH28o1oJf3mEdGr0WpvoxxoNOCpiBG
         SOkeNkJCLcnhiD0sZYPI6I/KQZIgkFgiRXZihagHIpj2BvKFo8EvdDJn9IYQxsZFqvCC
         WHif3y+gbimZg9S26MQE++uQm2tX+Mi6KbGpWBtPpmluP3CcjvWh+Z6gbELFb9bIHrmx
         aYVJJuy9Vkol/WEKQE9DFV7yklkJadGvHP8DJGP/JRPQuQkbQAwNpvtg8MVm+OxKElnY
         5Sug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420301; x=1798025101;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kVGUMxom/N9IxGhADeqve2D3qiOQthY/s6br+cqwGW0=;
        b=NAxAxtgz+mtBfjz0MhXF/U8C4qqOS86F1+CVOysl3vNQswm50KD1CjV6Qv15P9rJ65
         SmxMZ0fcf3S+8i+2a9z6ILc9thYDp7YuztgO8Y+giPO9g4bYCvSUPuX3ndunZJg1KptH
         JfDesdvBvz4gCh6EZHScPz678yDxi87jJO8BqhD1k8vOwaK9l5YR1B7Z7HY4EYqyaKc8
         6c90hmNUTtKfrSRUH+Bp+NYVrld3yjZaVMwz0BX1VeqWmB6xOAsXYCREOi/QDA+VTJtG
         QDIyFa4OQBmD2iYoNBJw5E2Bb+1zg+c/ajLSY5Ozia+zAmresmxWoE3Utn2FZ9S0hJ6L
         3Wgw==
X-Forwarded-Encrypted: i=1; AL+hErGgLgG6wVYrLBLOvaLqnPyF4yQ9tOZC+nF14rmytPX6XzcY1pYeI0BHuw3noVSkNwFkzbqPzg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEvijKgX4NDtlOghpoOw/b/7pZBr6Ey0NUlj2XEltoDf2r6lzWX
	WJjmNxn8p3ng3l3w8qhxYI0gMH/XszF1lZ7eb4amIZU6ABZEfAlUqA7cABjAJuXaeDn4YPKsmpw
	Z7VgGZM01LXguiNixOumip8oWWDjuJDwKkbUoO4xbMiLMzmbmAFYXP1f0vw==
X-Gm-Gg: AZFdTZf4bYf8ZYlzQ3Ujbml/Gw6h7mnq4Nhz/3AYjurR1NGf108TxOPptJ1twvAR0+u
	3xGHLoctqI5OBLKe4LrCIOdAFJio7i6uOvCdcOnkqr09OeoQPMq1i1ZX/tgAyucLIEK20LtXSbS
	AMWRNPtzDa1VPOXVVIO3c1NkUfU/snI+FtYSjQ/q70MrzPELUMdMC3L5Ihxz6GYPzexKzem2RQC
	XisKgxNZuRucDyR83uO3djjCsKLL6BVcneaOEjRgEhsZtreiTBM3xJ3S9Pkdb7FINMutKsFMV4d
	gGoqkgfRBjkxlp3Vi8nxMH2ko5RGtITDJT1Y2owdAL2rdLUOnLfzj+Di6BYPXmH5A9FWO6zTb7E
	MCxl+tuse9QB4OZy9k4BRT0jn3NbUsCD3B4m8axuW1i2yN37v1mxG/xFBs7OVv0jV6ad9I3f2/q
	EmDWaoocJcWz2ImwzSiQ8wgo9E6WHbh0SdAUBqovK0UwB/itX2wodwKfOsRvYnVHebrJd6wXPE
X-Received: by 2002:a05:622a:17cb:b0:535:70b4:3f83 with SMTP id d75a77b69052e-5603dd1d417mr35828861cf.73.1797420300597;
        Wed, 16 Dec 2026 03:25:00 -0800 (PST)
X-Received: by 2002:a05:622a:17cb:b0:535:70b4:3f83 with SMTP id d75a77b69052e-5603dd1d417mr35828511cf.73.1797420299936;
        Wed, 16 Dec 2026 03:24:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9df374c7esm5795991fa.38.2026.12.16.03.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:24:58 -0800 (PST)
Date: Wed, 16 Dec 2026 13:24:55 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 06/12] iommu: qcom_iommu: support non-TZ-managed instances
Message-ID: <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl>
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <20260809-msm8974-iommu-upstream-v1-6-87f5cd492560@oss.qualcomm.com>
 <08bc7c0c-4e15-4e76-8ed0-34dbee36a6ce@oss.qualcomm.com>
 <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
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
In-Reply-To: <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b22750d cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=WnQ_bxl267RmYzO9YWkA:9
 a=CjuIK1q_8ugA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: gImp95xo5r4wncZyMut_AQpapmcukeWk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX2ulckpQUBFzr
 g1/x1fN8PSYyXzKKSRIHBPT4lChvEg3OAOAw63qLmBOtIwaY4lvro3RCa8cHtUCeaihYlXOyAGk
 xGHL2ZxeNPbMU1WCTGCmB6GBLdBcfTA=
X-Proofpoint-ORIG-GUID: gImp95xo5r4wncZyMut_AQpapmcukeWk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX30DOld0NBZou
 mZq6OgdQS0XcsQupDFvUm46eFiRj9f5mu8xMu6cW6bJFrAVz5Sv2d5PUvVqg4MrU6QpLnT3Ghae
 Zbd8Q3dec0XPftFJZ2YbGIQeC2Kj3r0j2JYB+ErAxQT986nqRRxCOX9uoFeWGwsCLVPvk4lDCNa
 FVyOCOyae6YGggOkjx3tlNAQptSR7ajo14Y3DAvVfJeW9017W3tIj6e18TpSRCuGIzzqkoUx+bp
 6rKvK87qtLvQBg/BK/gzWgwpmT2YCh1XqfdF4MUxox9ab7DrSk6MG+ML1gHTFqb8oEW45WC9r1X
 GMbW43T3+WNMmNCq2MvB9JQ1vD54KWev88eFGFhUgumzRL3XK+HoXVhhiPSdr7xp7plGVVz/M4l
 hgCBmth2Fi3N8GpA1HtZuJX/7WvZAIhs1Yla+gRbw7eNIEaQaTbQbVHjsaL38A8MiisH0S4Y9mj
 WGJ1R/aiHa6qznjr2bA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160045

On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
> > On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
> > > The GPU on MSM8974 has never been usable upstream because its IOMMU
> > > cannot be driven: unlike the MSM8916-style instances this driver
> > > supports, where the secure world owns the SMMU global register space
> > > and the OS programs just the context banks after a restore_sec_cfg SCM
> > > call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
> > > up its stream mapping, so attaching a domain leaves every transaction
> > > unmatched and the GPU faults on its first memory access. Verified on
> > > the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
> > > secured instances, while the GPU instance exposes its ID registers to
> > > the OS (IDR0 0x78034404 / IDR1 0x10000003).
> > > 
> > > Add a non-secure programming mode, derived from the downstream
> > > msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
> > > program the global space at runtime resume instead of calling into TZ:
> > > clear sACR/sCR2 and the global fault state, invalidate the TLB and all
> > > SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
> > > downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
> > > fault reporting enabled and stalling disabled (sCR0.STALLD, matching
> > > the downstream terminate model). The stream ID map is per-instance
> > > configuration data since it is not discoverable from the hardware; the
> > > SMR index allocation keeps ASID == context bank index, which this
> > > hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
> > > msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
> > > requests to the L2 slave port, as the downstream driver does for every
> > > context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
> > > driver never needed to touch it before.
> > 
> > At this point, would it make more sense to retrofit this atop
> > arm-smmu-qcom.c given all of the differences vs 8916?
> 
> I'll take a look.

I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
depending on the firmware. But, I guess, if we ever get to that point,
we can let the board select the "hardware" compat string.

-- 
With best wishes
Dmitry
