Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570773;
	b=MLcaTjJq/X0ai03edS9/CKfB2t/B6h7bUIRL/BoOTEQ25RIwTwhOWiDDOEAbKop5wPsk
	 F4qWZ4rzxX46LzeqtknZ4HrtUdka2LEk3GzTZX+ooahFWC7MRqnVAFXC97q8AHRsqEDwZ
	 PnYIuPZ85YnE1K70/YG8zsU7dN0wTofrCRo56y1vKh/t5FuYNEEW3l1Y7ZcQ3Wqc8Qw3+
	 e5WSMS3bbocj0gPaIN0d19hfsI7vibzoBhKvIjPDRSMjTnPDt4UcwM0ws0y9Of7COCJGS
	 hxq1bF2URJ1Phrc7eXLXDkY3adWBObqbL70uJL4TuCXQnvqBkFkYPIFGxFesQS/sYXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570773;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=;
	b=hGJ7PFreT+zXU9FtRC1L0DguWEQxibro07UoVH7GAeH8PRsqHKHpY5VT3uVFm7wQlhVL
	 q6vsYhkstgXv0CeslZCQQ7yQ9kFUoyRyN9hnBtJPHO9oXZi1+fj6UyzqWiMEGm9aM0a4o
	 ps3VOpP3Ez4nrPlu/UFPuUn1EBZ+OvpP+30y4Ihnye6eit3JiuhV/MtcO0eXOhFutjfRO
	 bbxMhuCO/dNQvI+30ct9RB+z32yFKD/2j4bAf7djagkil3JZG/Ks7SXSwG7dGinwf0ZbG
	 uvtFKs3avgg6O35LuE0dJlx7Dnbip7PXaGCFUYIhNC5UAuFqLQPBaVWug3pMn6z4B2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YSAMHeDY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iBmWFhkn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC84606A683
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 18:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC84606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YSAMHeDY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iBmWFhkn
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBNiJ659667
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 18:59:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=; b=YSAMHeDYyN1F/dnK
	NJIxAa2pY2WqnIAUSsZoKg5wS+YPzAnRCUUL1xeFllbJkFk9kh2qgyEFJ1omF3y8
	VSicHODU+3zO+8LxgLlHEc8CHckKW5bRReyF/cN+p7YfhsF9HLwvvVs5TEAABkhI
	7bE0ygmtty7yAzV8YCRYmmcwhFBZa1X0ZIylowN9w6XauSmIq+gLZXNSE+PW6F4p
	lYw9BxnoxwpaekABSxU3xJm5FDKl5joB5pXIDan/uGeqwT7Wjb5QXjGzYOBRa850
	R+b3gh9UUPbaub89uhoo/2iOByPZmJwfGljKR75cBIycdUh5BYklgkq8BhoebCZM
	UHz+KQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jve9x8vdk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 18:59:31 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9538d0fc59aso1308926985a.1
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 10:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798570771; x=1799175571; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=;
        b=iBmWFhknnc2b5nkmHdxxUceoQn9KmBj4c8LsS/xibv5q6/pXHzF8h+YyHLqz8WGr1c
         UbRDThfB0s3RCff3Ta5QshLZvcjZLrY91ToqYJiXsfPa3MdmnvT664EdljyEqeMOrMXP
         sO7ey1yWoWgA619zqYjn9eG5RKthAlsO0tIRaQAFyCFq6Hx6OYkO5aop+mrKarFRs1pe
         N//Ym7kRy4em9qlNwhtA95kJ6If8Y9b1gix6mIzDvhOc4eGNeo7QEmx+7cAzQM0i+Gft
         kaq7S3MS6OTnLuk6CZWkXuz3LlNg8b2t1EVC1i8btBMbsSpTOQ7SBlYsPw75+aKUEApZ
         Fd5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570771; x=1799175571;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=;
        b=xVCjV/guMSFz2tWG25G5+o1gabSN3wzMowsM6ZOvHgX4rA8uP0s36twJYjpHSyqADf
         88Maj9AX6dN170UoRvOmS31RNO0aGKadtzV3y9F/CCRNO/TRCfvqQmzQCmNCHj4JrlK2
         1We2n0QgrnmGZgnIx+I/6HUEG+T2AhqvZdw7kJTGixXJhH7TiN9DIdsRAeC+j/Oi7Rxq
         kQwr9j5mC3T1wqH5y7TIvHE346L+RgYwcfe8zwXGKkmIgJt30lItJ20xzkMXPM0c1KMc
         9lz1KBdidES1D16GFFxgiqgk4e4TF+1OhuwvoY/ng7ScJLvnYVTRXZxcYCYM2PdbNA3y
         E6ag==
X-Forwarded-Encrypted: i=1; AL+hErHkjZT+uEriI4R0Un51E8RTOXjCYU5dKmsQmRNeKLIBuX84qfgZ3CtxcgJ8wETJ1LTa0Qfucw==@lists.linux.dev
X-Gm-Message-State: AB4q+uE0YlReVjeTqi9ZzP4ep36iIDioTwrNtBQdWPIvMbzQc+ML+aI7
	/ky9fSOYJwZYRoYtiEK76mQhxJH3Ai5cWhiJ7eSvMVXjwztztXRAAoJe9tkMafPO1DATVFHc6yW
	WhI4TsXoZWw8sumPffgxXy1JJZMHUyHH2f4OrnvZDciNxvwlzAeLDJh3A3Q==
X-Gm-Gg: AZFdTZcE63dlnPXyhQG10G5H2TNhrDj8TMECOZaDFllEWNihAKUwMGPxhdwpmRGzn5+
	ZFyvMwUqmAMCFhByCngQiR4UOvn0RHLh9PfVAgtwsCv7Yl3zHPe7dIBqSoxriXz1PFlN7//zhQ9
	+FsOENOyGu4lUuYgMkB+6Ca1t36qmGMTEwErJqJnkcJLMzejSugXeRatiMhl+1HYNQEzFf6v+3A
	S34kXT/DAT0kHQ6zYNBsKeNOyyGRNPTN0w4RPal+xiCbr6zBV3Ox61cu44BBhDnPMbQQUfVb6ak
	NgLvXpXpzmiBJsfvoeHqLOiINeabiATZpDl0c+KuuLh242ui8nfbKOq2kbDCMY7jYoiBqwD4R/w
	26WmGMceKQz31u4vlUlTyYyfki5La7rsxMKWYdThcuRcjsMgACG1zL+fNkbDt5kb1Ht9pDw/rCo
	IWy+zRnwQFVHpb2HyRJ/ry4F7tvPi/rJxmep/LdcKnvA/DOwkq+IThIFeTPG+6AARQcNNXBi/N
X-Received: by 2002:a05:620a:4150:b0:95c:5f1f:88b7 with SMTP id af79cd13be357-95c5f1f8a41mr2649075985a.20.1798570771213;
        Tue, 29 Dec 2026 10:59:31 -0800 (PST)
X-Received: by 2002:a05:620a:4150:b0:95c:5f1f:88b7 with SMTP id af79cd13be357-95c5f1f8a41mr2649070085a.20.1798570770611;
        Tue, 29 Dec 2026 10:59:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5f8815ae7sm1709533e87.15.2026.12.29.10.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:59:28 -0800 (PST)
Date: Tue, 29 Dec 2026 20:59:26 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Yijie Yang <yijie.yang@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>,
        iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?Q?Micha=C5=82?= Szczepaniak <m.szczepaniak.000@gmail.com>
Subject: Re: [PATCH v3 19/19] ARM: dts: qcom: msm8974: add the IOMMUs
Message-ID: <gyrskvh5zu45h3w7qdmdlkm5qjyv3osmgmrdknmbq6lwljhdt3@z37bk52my4b4>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
 <7dc137cb-7c17-4e6f-93b8-612a7343d9e1@oss.qualcomm.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7dc137cb-7c17-4e6f-93b8-612a7343d9e1@oss.qualcomm.com>
X-Proofpoint-GUID: 79NPHsDXuTshWaYLXS__xIEXqe_G5OLn
X-Proofpoint-ORIG-GUID: 79NPHsDXuTshWaYLXS__xIEXqe_G5OLn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfXzyyTGAYJG6Ds
 UMgicfFw7qVmrraDUb1Pf5ZSAIDtUu84XehGg1CqFJbDadS0rDDlE/ufGrs9pb9MfxHr4vvdDza
 8GLM+QUcEjoClS3fqlcMAQgSciFuZkmcSRvWYXAcoYlwUyGUXhYiTql0uFk1oDr//tSVn9ztJsq
 H+niVButv1er4FjLey4nSgyN/xAGA+tu5igkk37AWKT+kDK5xz8HNlD3k+kxTELpU+9tpJEQGv2
 IxpBg6FyrGbjyMidRUFqHsCRXujv2BVsQiiy19DpmfxazO1feEOAEyGdASLlEIYyHYgkl99yrK1
 HYzbAnUYj/ABfxCJEAAmUetPnpV3BRRmhRpmCRbq46c67mOdqcaVSWN2b0KNHyThjf23d9V2aAb
 FFbz7qT4LkPCHpKHQ/soDLUec203/Yw/qvuoOX0dJM9bd3lvJrNJRTUplr4w+h7EWnQcHRWnJeH
 Geh9DoRk5TFjqMMEtXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfX3FJxcUpbBH5w
 yz4dpS59Wissrn/gikh3zXU1K37STGgDwnMoiDBgF8wTFqxUlIeDtZyJeuJxbfGgDvoifP+Tc2Y
 ogf2c8KS5g/hZbMJmetFXV1PoYPHcvA=
X-Authority-Analysis: v=2.4 cv=KYxHIgYD c=1 sm=1 tr=0 ts=6b340313 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=YoQQDMMg8GFRObDApBQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290075

On Wed, Dec 23, 2026 at 04:50:06PM +0800, Yijie Yang wrote:
> 
> 
> On 12/23/2026 8:17 AM, Dmitry Baryshkov wrote:
> > Since the switch to DRM_GPUVM the drm/msm driver can't work without the
> > IOMMU, breaking display and GPU support on MSM8974 (and MSM8226).
> > 
> > Describe the IOMMU instances and point the GPU and the MDP at theirs.
> > The display and Venus IOMMUs are TZ-secured and follow the MSM8916
> > qcom_iommu convention: ranges points at the context bank array
> > (base + 0x8000) so that context node offsets equal the context bank
> > indices. The GPU SMMU is OS-managed and is described as an arm-smmu
> > instance.
> > 
> > Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >   arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 74 +++++++++++++++++++++++++++++++-
> >   1 file changed, 73 insertions(+), 1 deletion(-)
> > 
> > diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> > index e405cf754c57..6b50782b22d6 100644
> > --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> > +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> 
> [...]
> 
> > +		gpu_iommu: iommu@fdb10000 {
> > +			compatible = "qcom,msm8974-gpu-smmu", "arm,smmu-v1";
> > +			reg = <0xfdb10000 0x10000>;
> > +			#iommu-cells = <1>;
> > +			#global-interrupts = <2>;
> > +			/* context faults are signalled on context interrupt 1 only */
> > +			interrupts = <GIC_SPI 229 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>;
> 
> Context interrupt index 0 and 1 are both <GIC_SPI 241> here; shouldn't index
> 0 be SPI 240?

Yes! Thanks for catching. I'll correct it for the enxt revision.

-- 
With best wishes
Dmitry
