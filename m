Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419103;
	b=Qf0JXUcCL3kFoZw2c8re/kuSrfHu8l7WWf2PcKJGhso2dcCD4u2VgfuCm00UcK/+/t1U
	 nROCHo89i0WDGTc4mKGQuRhIGRqVtB+E+nst6n/2u5QZQf8tXJJc52iL0R3UFvHIDMIdN
	 EO8YeyLM+RkAHV5i6ccFiAE74DAwSuWXiWWxKuCtnO//FKnv9e2F9VhXV2Q7XbhDJ9qqz
	 pOSVdng/uM8w8X302lNEr3CHliJIJvdr127kBSoDfVufmi6kqKMj85DQ/R5u5ph2cI8tJ
	 17hqx/uPb8Jtd0FltFsNSGx+ByFXB04OWR5x0+lGV0YIrWbn7Vt/ixDqCWwbQekFbNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419103;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=;
	b=KbEZBfVP7ExwEGoCMQuyo0c/eiw2sEh8T1418jnHj4qBDG1mCINjsz3t25M9vYhHuQ5Z
	 USoPMw3WuUS9SiHRDdjBRZ9cl+MwU9mxSK4/WIXHcBARfYI8TN5vZMsNw2Lic+BLT0iSa
	 0EQQVUS42RFa/8WGOYXLP8VzAKyfCVT2IP1oqmWLeCKLa8I6evlVHJxhn1Y74O8acWV7G
	 jUfJ3Zq3Ixs6ieu+EV9vHGQyrO3TVPcni7Z7eOBQ6/x0Mxe6JBulrMufZyBQ5ycO1k2Cq
	 jAsVdqmd6uF1rYqd/tI873RvosavCD52BMo+ks/yWxrV9lhBsmyMByFLCo16PpM61tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PK5rj4Ie;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hiqucnkd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E76606A322
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 11:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E76606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PK5rj4Ie;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hiqucnkd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8Bswd939631
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 11:05:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=; b=PK5rj4IernxL51pr
	Jw/oVqPg6xJmmaRjCM75bYEug6xdm0Mypn3AwLqNJBbPzwVJ5Iatardeh86mT8bH
	dzU8oKSrlMld3L2PwrFMyppRJiu6nEd5YmVFUX8eier6EDPYvm9uH6rWTB524aWk
	Bvu9TyRcvQSyPI5sgk4+pnDR1vMhNu8qDRxsajQ92Zo+Og0oYmgoi3tgae6KsHvx
	PiJGalWe67IHHQF8woJ+121Now+plcQS9vB7cN4WMbFagkCRWNVEP0dZ+Nzk4rpV
	x1x8jCe28MoU8gz7smfLm4JcMhb7WdXeHwje5TBwtNCsCQoNXG4EDc42IVeTXFZy
	sPtN2A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bcpk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 11:05:02 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-530cd3dff25so2741161cf.0
        for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 03:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419101; x=1798023901; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=;
        b=hiqucnkdJqUIqolLaMovGWiwgGKfIDDlDxU1/0blUXhFGxgMj0qP6yEzWM2FFVvxa4
         6p7JZ9IDgKJXyNB9oG2xytDOLvrs0M1yBn+PzaujVmLWSwKIZ5/g995FYF61MKUQ0cMn
         kqULa5leOjtvTu3kHAYZrA33TVQKtIm4vhi3RdICoHCZ/UN+wyqvVSFHze5aMTTNs31L
         KpIDO5dSay0fEZVh5nC3xW1ZJV008acVxamaPP7msm7RBId47LW4MXATEESGOpJiDAAi
         xgZ6uFF5meaJRIMgMZKnb1T+LKjwukfBcDf5aRAH6EqNNaLBoZ44JQvjgJB5FqVHonk1
         D43w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419101; x=1798023901;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFILUVRNVhljB4YrH6bsR9qcvNNb0/ZPAYD/R2QFJDY=;
        b=BEHzdAr8q916z7Lflck0CF7ke8GvBdHvc+uqT6Tl3nX+rH893o19RXw6JRsR2q00zo
         Az1zH6GEILm1A75GmtvpdxAFo43f+f0786ujX5lJ4X/gyMeawHQzaWrJBvGMyhROffS+
         HCx+k8CkPBgwjE4Uhq7FeMCcsMxM5VSVvoGBqNV3BCnV4H9KfcqHwskk0DyrN53v6eEn
         Lxdq0q10ciGfHlynCWhYEyStOvo+wqacEhHSy1XE4sHLqg0HZCBp8B+IarM/ef/Picfm
         +u/tamp+v6qKvEyoVd3PQaqQqi9cW6BOPplfI75NT3msyFKr+Nqc4oeJHWY6qkxlixTw
         S3iw==
X-Forwarded-Encrypted: i=1; AL+hErEjme8mI13kl8r7gJvDUjtU2efiZYAApHoLf7wXL6wbJGC9kwHybnFj1T0sYAeepyBo17+l6Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uETFqVwFMCZG1Dy/JMgWOxnyXk50RKGLkA0YD9bKNKNRQ6rFWWS
	03uU9z7td49PhgSItlyVyPhLlVMeqnhsQ3/rE9gxgsBVJmTnJsXFFvSz5uRQBYu87QKcD3ubA8i
	ophFFFInDQgVzuNcel+A3n6RclXOy54Z8SR5S3Wan9nYTH36f/X3Gb6ipJ4MjzrQxaQ==
X-Gm-Gg: AZFdTZeupD59NoJEMyGu6/LbZwAEwdc+6SNaYZQ2frsjMlWYr3ZQgePlfr61LCjvFDN
	cKwUFbTuQMm2Lkjaar2WS0lxNflb4O96AFIGr9P42RpAT2CG4i+I0KIHyIBvF44LV9lPcCySrxu
	rM+jEWXZ7bZPYc8BpbgGoJPoK31WrgQs+V4uguKx+Qm5LX1G8AI/o8y0mV+XeTNeq+I0BA3EkmH
	W0PsYfHbWYmm/SeeryE3W7yIj4U6GzC8BacUfeka/zt/5ftEBn0Ok3Fml/5kgKnC6S3XhD7eQc9
	EDXPTRxeD7vHfUZfZivGoix/WLn57sNew7dhZmEvD2K8vxkCszcZL4+YiDLWcAvB7Bx8uXUfOHw
	Gf3odt4JKxNd9zlLgAwq1stTPHhqbwpoqMKyeaBIa5zD+TE0NX09t1VzCOpGXlqBRjx79rXs5zh
	BptzyOUw==
X-Received: by 2002:a05:622a:6f03:20b0:560:369c:1a62 with SMTP id d75a77b69052e-5603dcd7f59mr38046321cf.1.1797419101243;
        Wed, 16 Dec 2026 03:05:01 -0800 (PST)
X-Received: by 2002:a05:622a:6f03:20b0:560:369c:1a62 with SMTP id d75a77b69052e-5603dcd7f59mr38045741cf.1.1797419100632;
        Wed, 16 Dec 2026 03:05:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a2csm68025166b.36.2026.12.16.03.04.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:04:59 -0800 (PST)
Message-ID: <d8a8bd3f-2c21-44b0-9387-a4bd91bc2da0@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:04:54 +0100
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
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for instances
 on MSM8974
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Luca Weiss <luca.weiss@fairphone.com>
Cc: =?UTF-8?Q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
 <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
 <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
 <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
 <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
 <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
 <iyus27b47mkkwmaycamr3o42xrbs5us4br57k5mzdov22pcnvf@g55sx7n7d4po>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <iyus27b47mkkwmaycamr3o42xrbs5us4br57k5mzdov22pcnvf@g55sx7n7d4po>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX0ZhR38ZWxNVQ
 PCg+C4Lz25SvJCSIot7HkDfS3rtI+1qGfscDzH8Y/z91+GqMusfp2rhitV5dofok6f/8pingaC0
 gLt9YMvHXYOobMpoQ0RX/Vnxyr5cwlw=
X-Proofpoint-GUID: iTcWILn1jTjwVQ5snxhKtSZX5zryIGA-
X-Proofpoint-ORIG-GUID: iTcWILn1jTjwVQ5snxhKtSZX5zryIGA-
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b22705e cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=mpfPiu8ox980EHx7jnYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfXz3KzYGJG/TMU
 2GjZ+KA/w0uhGBULwZBG+rtSUbHlC21DDChbmfIQeG4O/vXouIVBav7mPY80bV9PObbio3xaftP
 IujADf30+Hmff6MpSPghDFLbusH2GYw7kM33Qfu0wrpBybYTqPcXF5nJL2lQxcbjLblCQk3/q0Q
 Qub0O62Gu38fQpPB721W+2y4/H+iZQr21+AiCNs1T8fQFrqnJqDEgnv0LiZTWd+wc0Dx5ayBIMc
 HVCQfKOKzykTcNUqBdtACktwQX4wdNpbSQx5no1yK2yxmi7uNelYEjvRWf9mpHsKB087hLCawdh
 HdOln8IgSvJihu58DGOZfehlWrSaLJNsSWthZIzD67MGSS/pXaFuU+mj8V/vj7O45Z7D7JRGR8W
 /C7gamYuTg3GCmMxt7moRAW1IPOzRjKZoXJ9OuE9YSYXsOdkGcj6ZmFd1AvWWxjPWdjkEAt1JJk
 f6v/F1z/77D3+bzR7Yw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160043

On 12/16/26 11:33 AM, Dmitry Baryshkov wrote:
> On Wed, Dec 16, 2026 at 10:33:37AM +0100, Luca Weiss wrote:
>> Hi Konrad,
>>
>> On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
>>> On 12/16/26 10:03 AM, Luca Weiss wrote:
>>>> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>>>>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>>>>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
>>>>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:

[...]


> The bootloaders power the Oxili GX GDSC on and leave it on, with OXILICX
> off.

:///

[...]

> +static void mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap *regmap,
> +				       struct gdsc *sc)
> +{
> +	u32 val;
> +	int ret;
> +
> +	regmap_update_bits(regmap, sc->gdscr, GDSC_SW_COLLAPSE, GDSC_SW_COLLAPSE);

regmap_set_bits()

> +	ret = regmap_read_poll_timeout(regmap, sc->gdscr, val,
> +				       !(val & GDSC_PWR_ON), 1, 2000);
> +	if (ret)
> +		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);

Konrad
