Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296070;
	b=Fq4l/0xVO0d0r7XKlSdTyr39DMMvHfBazSiH4/l1b2h2zbLitkr0MJFYs+m4sgHq/wxB
	 sz5RZa6eSzWECn4MTh6gLzumlNoEbh5upEyScgj0iXmyPqh+fKbYC00bWKlKCIUjee/CA
	 5qCxw+ZW4MH+JdyFn0K5+87nDvUjSPQxdjtV5ukIe88vs5dRgop0V/oOLu5Oj6euYOz7v
	 9qLiOqL5r98F7cCyuCbpVmI1cMkWl3HuwrFdp05Tzf8bfE0o4YXOoVNnFImDDksNQtvnS
	 BBNCqYnsWga/2o5mLF+0GozKYGDvQ8f/nDHa9aVy1CMPHFmmlK6lKO6jn2Oud1Dfeug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D7iUOAQ5hBUiaYGzTGBfHQQhK4IDtYKmQpBlWZSV6h4=;
	b=IR9Roj3m0qliQjUIULSWu2sZrgWshpDB9HCwvuYXIFItb/Nv7Ps0aZ1D8JILwLaP+sVm
	 S+GKwSo6gOMTyGiBYNcYgho8NUjigoIClJea7Vh63y/2kuVRfYVEqsa8DnQC+ms7V2/6y
	 oZKaDY1SSUbzU7/aPX2tCg9EtOCIvZClDK9HapM6+LeoZbtOe1ufWYNE99mB0b7Atbfm/
	 B34vtp5kvei4828rP1LX8ANjtqo3cN1+lIAzsqhO0VFiZvqFkGPRvnjIT9jIg6rpkBIGl
	 yf7l+EVwSGemJ7D9wRwkqCM5+Y50YrcFHQw827mlk8xNC7O3AwAdpU25nac94LoLvRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Q2/xBlwl";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aWAiP4i4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 693F7606A683
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 11:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 693F7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q2/xBlwl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aWAiP4i4
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGDHm1683759
	for <iommu@lists.linux.dev>; Thu, 3 Dec 2026 11:07:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D7iUOAQ5hBUiaYGzTGBfHQQhK4IDtYKmQpBlWZSV6h4=; b=Q2/xBlwlCyLo3ORH
	KbYDEEi9cz5jkhRCm6QyCwzcd7SxC6FkDknllukIyxUxiF+tkPursd0yk2hAvBoj
	XFYQhg8MJf9cPl6YfbBz+60UgLHuM4oo4iXYy6HtDIHWglTU5M0FCAGTDGnze6wd
	z6r/fOk0mxD72YAKUjt15/dtvwW/sF54yXC7elF8evmkEv7YYsckXN9aFB+psf7N
	Yz4wRfGQ5pkgtxrS2u8W5JgGG6gYxNTtZKIoQqfaik3aD/0zRwXhGByc0Bed0KIs
	Bzwya3xs1v2NZBSgOUqsGFA9iLKYUuZhPcMeYTiHpksbk0Ih4T29THM1OitKEat/
	PTBPvg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6dur810-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 03 Dec 2026 11:07:48 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so19157573a91.2
        for <iommu@lists.linux.dev>; Thu, 03 Dec 2026 03:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796296067; x=1796900867; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D7iUOAQ5hBUiaYGzTGBfHQQhK4IDtYKmQpBlWZSV6h4=;
        b=aWAiP4i4KBTo5+t0R8KLqouGFumNpyi/Jwx+tniH8ztIseFIVBXoJTdUhy5LJSHBea
         +0nlletWGc7AXa11yzAyHFPSZrzImabl4hNCVgK9aZKGHrH1ENagSUWq7E8ruwUErV25
         J7Qk9eh9wSu9pEKtSWhi7BsunfmYL3qOeK0URiUrUIUcxy3r36Q888lmTTczLC962mfy
         MAgkj1Jch3qqJd6wtxcTarfW2+wfo6YcLYB6f/t/egwurD/vw+zM6LmXp7q68ncgFIxA
         xVINXn+eIDQjRWgcJBczkRlpplayZfNeAB8GrgbfcU/LNk7BikOPop+Jtp2mFA27VNtb
         MYBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296067; x=1796900867;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D7iUOAQ5hBUiaYGzTGBfHQQhK4IDtYKmQpBlWZSV6h4=;
        b=DJCUswDlfTKEgkKhzO6loOF5cdsT2uI7QK5mfeyVlCpYnLjsKPyuRejl539K1VcX/3
         pottqY4+/UpZGnZLKOZHw4RRWR65Ihy2BHiPWfgEU2nHNLr1xDTlrLPC1LQYrXOuaYIU
         lcxYVYfiIOdTmYCukJBc8/vzdweQnJt3PR4FKrkBOQs9LhTSUcVXnhzR49VjoS6ywBPK
         8UHfz9i4j9b8I5FEk8PBluqo7/Wmx5AvBzIKy5CMBQFsq9D430lziJde1gvwNWvlwfrb
         IePwsupgF7o+1CAk0A4SGU77TcXfF5u9XABbClUiGCRL4g6fJFC1FOM5r8jZoTizbAP7
         VYSQ==
X-Forwarded-Encrypted: i=1; AL+hErGnbI1czYCkem3kILD3SyjpZFA198Z6Va0fwJHrNj/eG64QXNJhTPUkieh3uPkuqHBWELcLrw==@lists.linux.dev
X-Gm-Message-State: APuU4Z88nzSAI1Jcn/XhL9Sdfnxl6/Njf2So0S+dMTX3oSlOPWjj34XQ
	A3zEH/Fu+irvM2msezDKkf6q0VRjN6ReKLqodS1dFDySxYWerTWexXygNtGxM0OYblIW1XypHZv
	g5VTOZxP4lu5pJYsklfCIFfEOWqe7Rah695RENO8ASunGfQeZny3waUWV2A==
X-Gm-Gg: AZFdTZfx5tfGfiGwV675+SbHicfTWIBDTLMzDT1yRxLfAJ/BEqnCDBXnDgq3n7gib6Y
	wPkI5qVKB8VPvmmJIDazy69cwnrOUjl3qPLjvYiooCFJrPmQq2S/eRAQf9WRnsTwqrCwCF9YYEp
	RXYQkVPRrDw1attsHWzcJ1nLzEo9cRoaouDh+oSQIQbZGg3REzO/9MOWKtSCN65u0tO13ZALHGZ
	6C7B1YnwKmo7YAA28C6PwDjkVPDJMJOXJOx8M/47iYZ3qfOkJT3OX1X3w154Q9ad6lgrDcw9f4Y
	uEAj6HuOa2hE1eUoTuOjnGt4EWDrgObJT6/VGoEUc1WuE/tDYi1pi8ToIYzqefp0w2DEZvZbDG4
	YxUYdU0Ioqd4ajM+/dRYKF+iP5dLRbArfLYBWU/aEzPFP3DY+yGvPee4Fs3GtfJa5LvvgmSuGeS
	p1B7CBtQ==
X-Received: by 2002:a17:90b:2e47:b0:3b4:a63:d56d with SMTP id 98e67ed59e1d1-3b41c7e119bmr44161770a91.1.1796296066480;
        Thu, 03 Dec 2026 03:07:46 -0800 (PST)
X-Received: by 2002:a17:90b:2e47:b0:3b4:a63:d56d with SMTP id 98e67ed59e1d1-3b41c7e119bmr44161713a91.1.1796296065835;
        Thu, 03 Dec 2026 03:07:45 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm3998121a91.7.2026.12.03.03.07.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 03:07:45 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <c631b3f6-77fd-4249-8f8b-ad96adda5ae8@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 16:37:35 +0530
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
Subject: Re: [PATCH 01/13] dt-bindings: display: msm: Add Qualcomm DCP
 bindings
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        "Michael S. Tsirkin" <mst@redhat.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
References: <20261015-jshekhar-drm-msm-dcp-v1-v1-0-48aad0fe4f72@oss.qualcomm.com>
 <20261015-jshekhar-drm-msm-dcp-v1-v1-1-48aad0fe4f72@oss.qualcomm.com>
 <hprf3vrsveovq3hwcgjrfj6uhmlxlq5u5bx4lkbswgxe476qwz@pacalsdgrjx7>
 <ea81fcc1-c7e4-4b80-b65e-f483487bd1a1@oss.qualcomm.com>
 <f7926ef7-1edf-4d74-9758-2ee0c8a795bc@oss.qualcomm.com>
 <jv334lyhqugggwmagmcsygmymzpb4aa5lncmwl2aosvpe54yr3@do4dp4dztogt>
 <7bda5e3c-84eb-422f-b53b-9438fabe559d@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <7bda5e3c-84eb-422f-b53b-9438fabe559d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: a0Wrh-E2CNc5uRn7j_dYkmSCLXzf-Yy3
X-Proofpoint-ORIG-GUID: a0Wrh-E2CNc5uRn7j_dYkmSCLXzf-Yy3
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b114d84 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=IFJ9y-M9WCi1uIdVt7wA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NCBTYWx0ZWRfX3sWIYKK0TTO6
 xH1IYafr8t9p+b6SFP6F2zoQMze296Eok5ECHnQyszz45ZWAnviRF5aszOl1vBIfrKhuUUZOCcp
 rmclvq20FmVE9+vp5cNaFIn3S5fmdMaxkqBBFXPfbRCt1ll6jW3eMlBvSlGcCEukTqeI7X52ESd
 AkoW9GE0kdIJkmIheAhrBLdCdGKMGx003qmEgQOSrso/W4rNGrPt/Vvi2Ng/WKkbKAkMBl2CTSE
 U45U9D4pI6TaOy589lWrxaaZmUW9mHmpG46bW+XlhrN3I6iJHSkUhbs/ix1wPvRMA2juUzrxct2
 KAWSIbC3ngpKqWqYuNaDXF+xwcVgCxFaMW0FBViyzB0GKF4Sd4TEg1HPOObIHUVLA100W63kDxt
 Y6BrkM578toWHH6g9pewSclQkn5zbPlEfNJOGvWk6DYjQ1aVmdyjVTrpzTYR9h1iTTxJvi3MpHt
 ofcioUJFi86hDuY2sXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NCBTYWx0ZWRfXx9lKtfcai2SC
 gLLN2mQJ4CJ1xEoBx9a/0yYGRsXfp80Ed/BBkEi0MsvKYkxSbMg2XvW9jCT+vSYc2hb+t54adcc
 UEH3sPF5FULcHEeY8VlPHMEiesQj6TA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030044


On 02-12-2026 15:04, Jayant Shekhar wrote:
>
> On 22-10-2026 18:25, Dmitry Baryshkov wrote:
>> On Wed, Oct 21, 2026 at 05:09:15PM +0530, Jayant Shekhar wrote:
>>> On 21-10-2026 14:15, Jayant Shekhar wrote:
>>>> On 15-10-2026 17:47, Dmitry Baryshkov wrote:
>>>>> On Thu, Oct 15, 2026 at 01:08:21PM +0530, Jayant Shekhar wrote:
>>>>>> DCP platforms place the display pipeline under firmware control,
>>>>>> so Linux
>>>>>> cannot discover display resources through direct register
>>>>>> access. The DRM
>>>>>> driver therefore needs device-tree descriptions of the firmware
>>>>>> transport,
>>>>>> display topology, IOMMU contexts, and panel connections.
>>>>>>
>>>>>> Add bindings for the Qualcomm DCP VirtIO display function,
>>>>>> including the
>>>>>> INTF graph and DSI host outputs. Document the framebuffer IOMMU
>>>>>> context,
>>>>>> IPCC power-notify mailbox and interrupts, firmware display
>>>>>> topology, and
>>>>>> firmware-visible IOVA window supplied by the parent VirtIO-MMIO
>>>>>> transport.
>>>>>>
>>>>>> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>>>>>> Assisted-by: LLM
>>>>>> ---
>>>>>>    .../bindings/display/msm/qcom,dcp-dsi.yaml         | 75
>>>>>> +++++++++++++
>>>>>>    .../bindings/display/msm/qcom,dcp-virtio.yaml      | 113
>>>>>> +++++++++++++++++++
>>>>>>    .../devicetree/bindings/display/msm/qcom,dcp.yaml  | 119
>>>>>> +++++++++++++++++++++
>>>>>>    3 files changed, 307 insertions(+)
>>>>>>
>>>>>> diff --git
>>>>>> a/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
>>>>>> b/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
>>>>>> new file mode 100644
>>>>>> index 000000000000..f7178c66c09e
>>>>>> --- /dev/null
>>>>>> +++ 
>>>>>> b/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
>>>>>> @@ -0,0 +1,75 @@
>>>>>> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
>>>>>> +%YAML 1.2
>>>>>> +---
>>>>>> +$id: http://devicetree.org/schemas/display/msm/qcom,dcp-dsi.yaml#
>>>>>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>>>>>> +
>>>>>> +title: Qualcomm DCP DSI host
>>>>>> +
>>>>>> +maintainers:
>>>>>> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>>>>>> +
>>>>>> +description: |
>>>>>> +  A MIPI DSI host exposed by the Qualcomm DCP VirtIO device (see
>>>>>> +  qcom,dcp.yaml). DCP is a firmware protocol shared across multiple
>>>>>> +  Qualcomm SoCs, not specific to any one of them; Hawi is its first
>>>>>> +  platform. The DSI host and its connection to a panel are 
>>>>>> described
>>>>>> +  using the standard DSI controller and OF graph properties.
>>>>>> +
>>>>>> +allOf:
>>>>>> +  - $ref: /schemas/display/dsi-controller.yaml#
>>>>>> +
>>>>>> +properties:
>>>>>> +  reg:
>>>>>> +    maxItems: 1
>>>>>> +    description: Index of this DSI host among its siblings.
>>>>>> +
>>>>>> +  status: true
>>>>>> +
>>>>>> +  ports:
>>>>>> +    $ref: /schemas/graph.yaml#/properties/ports
>>>>>> +    description: |
>>>>>> +      port@0: Input from the DCP virtio device's DPU INTF output 
>>>>>> port.
>>>>>> +      port@1: Output to the attached panel.
>>>>>> +    properties:
>>>>>> +      port@0:
>>>>>> +        $ref: /schemas/graph.yaml#/properties/port
>>>>>> +      port@1:
>>>>>> +        $ref: /schemas/graph.yaml#/$defs/port-base
>>>>>> +        unevaluatedProperties: false
>>>>>> +        properties:
>>>>>> +          endpoint:
>>>>>> +            $ref: /schemas/media/video-interfaces.yaml#
>>>>>> +            unevaluatedProperties: false
>>>>> Why do we need OF graph here? Would it be enough to link one of the
>>>>> ports of the root node with the panel's input?
>>>>>
>>>>>> +
>>>>>> +required:
>>>>>> +  - reg
>>>>>> +  - ports
>>>>>> +
>>>>>> +unevaluatedProperties: false
>>>>>> +
>>>>>> +examples:
>>>>>> +  - |
>>>>>> +    dcp-subsystem {
>>>>>> +        #address-cells = <1>;
>>>>>> +        #size-cells = <0>;
>>>>>> +
>>>>>> +        dsi@0 {
>>>>>> +            reg = <0>;
>>>>>> +            #address-cells = <1>;
>>>>>> +            #size-cells = <0>;
>>>>>> +
>>>>>> +            ports {
>>>>>> +                #address-cells = <1>;
>>>>>> +                #size-cells = <0>;
>>>>>> +
>>>>>> +                port@0 {
>>>>>> +                    reg = <0>;
>>>>>> +                    dcp_dsi0_in: endpoint {
>>>>>> +                        remote-endpoint = <&dcp_intf1_out>;
>>>>>> +                    };
>>>>>> +                };
>>>>>> +
>>>>>> +            };
>>>>>> +        };
>>>>>> +    };
>>>>>> diff --git
>>>>>> a/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
>>>>>> b/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
>>>>>> new file mode 100644
>>>>>> index 000000000000..018694310dfb
>>>>>> --- /dev/null
>>>>>> +++
>>>>>> b/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
>>>>>> @@ -0,0 +1,113 @@
>>>>>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>>>>>> +%YAML 1.2
>>>>>> +---
>>>>>> +$id: 
>>>>>> http://devicetree.org/schemas/display/msm/qcom,dcp-virtio.yaml#
>>>>>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>>>>>> +
>>>>>> +title: Qualcomm DCP VirtIO host
>>>>>> +
>>>>>> +maintainers:
>>>>>> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>>>>>> +
>>>>>> +description: |
>>>>>> +  Qualcomm's DCP VirtIO host provides the generic VirtIO-MMIO
>>>>>> transport and
>>>>>> +  the host-side IPCC channel used to wake the DCP firmware.
>>>>>> +
>>>>>> +properties:
>>>>>> +  compatible:
>>>>>> +    contains:
>>>>>> +      const: qcom,dcp-virtio
>>>>>> +
>>>>>> +  reg:
>>>>>> +    maxItems: 1
>>>>>> +
>>>>>> +  iommus:
>>>>>> +    maxItems: 1
>>>>>> +
>>>>>> +  iommu-ranges:
>>>>>> +    $ref: /schemas/types.yaml#/definitions/uint32-array
>>>>>> +
>>>>>> +  interrupts-extended:
>>>>>> +    minItems: 2
>>>>>> +
>>>>>> +  interrupt-names:
>>>>>> +    items:
>>>>>> +      - const: virtio
>>>>>> +      - const: dcp_power_notify_irq
>>>>>> +
>>>>>> +  dma-coherent: true
>>>>>> +
>>>>>> +  mboxes:
>>>>>> +    maxItems: 1
>>>>>> +
>>>>>> +  mbox-names:
>>>>>> +    const: dcp-power-tx
>>>>>> +
>>>>>> +  dcp-subsystem:
>>>>>> +    $ref: qcom,dcp.yaml#
>>>>>> +
>>>>>> +required:
>>>>>> +  - compatible
>>>>>> +  - reg
>>>>>> +  - interrupts-extended
>>>>>> +  - interrupt-names
>>>>>> +  - iommus
>>>>>> +  - dcp-subsystem
>>>>>> +
>>>>>> +additionalProperties: false
>>>>>> +
>>>>>> +examples:
>>>>>> +  - |
>>>>>> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
>>>>>> +    #include <dt-bindings/mailbox/qcom-ipcc.h>
>>>>>> +
>>>>>> +    virtio@9be8000 {
>>>>>> +        compatible = "qcom,dcp-virtio", "virtio,mmio";
>>>>> Is it really compatible with virtio,mmio? Can it be handled 
>>>>> completely
>>>>> by virtio,mmio?
>>>>
>>>> There are two possible approaches:
>>>>
>>>> Option 1 — Use the standard VirtIO-MMIO parent (preferred)
>>>>
>>>> Keep the parent as:
>>>>
>>>> compatible = "virtio,mmio";
>>>> reg = <...>;
>>>> interrupts = <...>;
>>>> iommus = <...>;
>>>> iommu-ranges = <...>;
>>>> dma-coherent;
>>>>
>>>> The generic virtio/mmio.yaml binding would be extended only to 
>>>> document
>>>> the generic iommu-ranges property.
>>>>
>>>> The DCP-specific resources would be placed on the virtio,deviceXX 
>>>> child:
>>>>
>>>> dcp-subsystem {
>>>>      compatible = "virtio,deviceXX";
>>>>      iommus = <...>;
>>>>      interrupts-extended = <&ipcc ...>;
>>>>      mboxes = <&ipcc ...>;
>>>>      mbox-names = "dcp-power-tx";
>>>> };
>>>>
>>>> The parent uses the standard VirtIO-MMIO interrupts property. The 
>>>> child
>>>> has one DCP-specific interrupt, so interrupt-names is unnecessary and
>>>> the driver uses interrupt index 0.
>>>>
>>>> Option 2 — Add a Qualcomm-specific VirtIO-MMIO parent binding
>>>>
>>>> Keep a Qualcomm-specific compatible such as:
>>>>
>>>> compatible = "qcom,dcp-virtio", "virtio,mmio";
>>>>
>>>> and extend the parent binding to describe iommu-ranges, the additional
>>>> IPCC interrupt, mailbox, and related DCP resources.
>>>>
>>>> However, this approach duplicates the generic VirtIO-MMIO binding 
>>>> and is
>>>> only justified if the transport requires Qualcomm-specific handling.
>>>> Since the DCP transport is handled completely by the standard
>>>> VirtIO-MMIO driver.
>>>>
>>>> Which one do you prefer?
>>>>
>>>> I will be addressing other comments in v2.
>>>>
>>>>
>>>> Thanks
>>>>
>>>> Jayant
>>>>
>>>>
>>> I think Option 1 is not suitable because the IPCC power-notify 
>>> sequence is
>>> required before the first VirtIO-MMIO register access. The standard
>>> VirtIO-MMIO driver would otherwise probe the DT node directly and 
>>> access the
>>> registers before Qualcomm-specific initialization is complete.
>>>
>>>    Would the following Qualcomm-specific transport approach be 
>>> acceptable?
>>>
>>>    - qcom,dcp-virtio is the DT-compatible Qualcomm wrapper. It 
>>> initializes
>>> IPCC and sends the required power notification before creating a 
>>> synthetic
>>> virtio-mmio platform device.
>>>    - The unchanged generic VirtIO-MMIO driver probes the synthetic 
>>> child,
>>> accesses the MMIO registers, creates the VirtIO queues, and 
>>> registers the
>>> VirtIO device.
>>>    - The DCP VirtIO driver binds to the resulting VirtIO device 
>>> through its
>>> VirtIO device/vendor ID table and initializes HFI, firmware 
>>> capabilities,
>>> and DRM/KMS.
>>>    - The virtio,deviceXX DT child is discovered by the VirtIO core and
>>> describes the DCP-specific IOMMU context, DSI hosts, display graph, and
>>> panels.
>> Anyway, for the next iteration of the patches please be sure to CC
>> VirtIO maintainers and virtio-related mailing lists.
>>
>>>    The flow is:
>>>
>>>    qcom,dcp-virtio
>>>        → IPCC power-up
>>>        → synthetic virtio-mmio device
>>>        → generic VirtIO-MMIO driver
>>>        → virtio,deviceXX DT child
>>>        → DCP HFI/DRM driver
>>>
>>>    Since the Qualcomm wrapper creates and owns the synthetic 
>>> VirtIO-MMIO
>>> device, the parent node uses only:
>>>
>>>    compatible = "qcom,dcp-virtio";
>>>
>>>    It should not also advertise "virtio,mmio", because the generic 
>>> driver
>>> must not probe the parent directly before IPCC initialization.
>
>
> Dmitry, what do you think about this. This way, we won't need a custom 
> transport.
>
> Do you see any issue?
>
>
> dcp: dcp-power {
>
>         compatible = "qcom,dcp-power";
>
>         #power-domain-cells = <0>;
>
>         #address-cells = <2>;
>
>         #size-cells = <2>;
>
>         ranges;
>
>         mboxes = <&ipcc 13 5>;
>
>         mbox-names = "dcp-power-tx";
>
>         interrupts-extended = <&ipcc 13 5 IRQ_TYPE_EDGE_RISING>;
>
>         interrupt-names = "dcp-power-rx";
>
>         dcp_virtio: virtio@9be8000 {
>
>             compatible = "virtio,mmio";
>
>             reg = <0x0 0x09be8000 0x0 0x1000>;
>
>             interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
>
>             power-domains = <&dcp>;
>
>             iommus = <&apps_smmu 0x15a3 0x0>;
>
>             iommu-ranges = <0x0 0x84000000 0x0 0x04000000>;
>
>             dma-coherent;
>
>             display-subsystem {
>
>                 compatible = "virtio,device34";
>
>                 iommus = <&apps_smmu 0x400 0x2>;
>
>                 #address-cells = <1>;
>
>                 #size-cells = <0>;
>
>                 ports {
>
>                     #address-cells = <1>;
>
>                     #size-cells = <0>;
>
>                     port@1 {
>
>                         reg = <1>;
>
>                         dcp_intf1_out: endpoint {
>
>                         };
>
>                     };
>
>                 };
>
>                 interface@1 {
>
>                     reg = <1>;
>
>                     #address-cells = <1>;
>
>                     #size-cells = <0>;
>
>                     dcp_dsi0: dsi@0 {
>
>                         reg = <0>;
>
>                         #address-cells = <1>;
>
>                         #size-cells = <0>;
>
>                     };
>
>                 };
>
>             };
>
>         };
>
>     };


Hi Dmitry,

Thinking in a directionto move away from custom transport.

The DT describes the host as compatible = "virtio,mmio". The upstream 
virtio_mmio driver handles MMIO registers, feature negotiation, 
virtqueues, and the GIC interrupt.

The DCP DRM driver is the VirtIO function driver. It discovers the 
virtio,device34 function node and uses standard VirtIO APIs to set up 
its HFI queues.

The qcom,dcp-power parent provides the Qualcomm-specific glue: its 
power-domain callback sends the IPCC wake notification before the 
child’s MMIO probe, and its IPCC callback notifies the HFI response queue.

  So DCP-specific IPCC handling remains, but the MMIO VirtIO transport 
itself is standard. The registration-order hunk makes the function 
driver available before the power provider creates the virtio-mmio 
child, allowing it to bind as soon as the standard host registers the 
VirtIO device.

VM will have IPCC access. All VMs have independent IPCC access through 
its own dedicated APPS NS client interfaces since IPCC HW has 
virtualization friendly support. So in our case IPCC can be considered 
as part of guest interface as well.


Call flow like below:

SUSPEND - child first, parent last

   virtio-mmio child
     virtio_mmio_freeze()
       → virtio_device_freeze()
         → dcp_virtio_freeze()
           → stop HFI

   dcp-power parent
     dcp_power_suspend()
       → enable IPCC IRQ wake
       → send suspend notification and wait for acknowledgement
       → set system_suspended on success

   genpd suspend
     → mark the domain off


   RESUME  - genpd phase, then parent, then child

   genpd resume (no-IRQ phase)
     → call dcp_power_domain_on() if the domain is off
       → see system_suspended and return without sending IPCC

   dcp-power parent
     dcp_power_resume()
       → send resume notification and wait for acknowledgement
       → clear system_suspended
       → disable IPCC IRQ wake

   virtio-mmio child
     virtio_mmio_restore()
       → restore VirtIO-MMIO state
       → virtio_device_restore()
         → dcp_virtio_restore()
           → recreate HFI queues and restore HFI queue state

What is your opinion?


Thanks, Jayant


