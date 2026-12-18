Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588420;
	b=yadeDCN3/MlC23Srz+3Crty1iU9DUHMdOaiTmJxUC/rcEtQ0h02rSbIAC+VQsRW4gtqj
	 tEqWPkul4bGQGp9kFvX/8yOD3yjFyC6zSCXdwNbJBzcCubrYuPb/bNS+uCSER+3+blHTO
	 xkjdoI5k0mWmGqmC2WxRwLJVk0lZ3aic8rEXrh6JMyQGwy8WwfpuuEMgqEdL7mevG8sg9
	 QuKZpxwV0jO8vyoS20xdIuMkF4Hdkrdu66do0eYUqIMiMmv/9buffbncorsATnCBsUcFM
	 7doIZpSvtFnxGU6oqNUOITKsboAO4bLYq6y604PkacEErbFz6vnpE6vdLSw2Tlk8uQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588420;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=;
	b=id83d5SSCrJkXZXq2dpQPVw1+VdoWxHjVVMqYEfMNGNU66RRUdd7wG/137UboX4lo+j+
	 +Qu9vNdBIC2dQPsaRZ1XuUDDEgVC76SLcyfzbmsksjYRFVYNzLW5rI4eAVLXSvLOXb7v+
	 xlTczLv9WCYmw+x6lgSTOuuE5H7eGgcdaxuuoRgA0oHPFJiMWc/52PCIzTlRWmwkWBKlI
	 nasclCidYAioqvsvxPXSnQHUnWM9Dsh32kdN9C4Glw98Fug3ncYsCzyj2SxVFeVySzlon
	 QALbH7unIFaZltZlB6VKB9AE3f4hQ85WdbJNZ9AtMNn2RGIko7Tjc4UrM7ORfHf7xCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RYUd1aKi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JLoTrCPi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90AC3606A32E
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 10:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90AC3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RYUd1aKi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JLoTrCPi
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q6AU479389
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 10:06:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=; b=RYUd1aKiJrQjgBsh
	7c9ppEklY8mIEvdD2bZn2OL2QibfosfnfO9gVFZpVvaMm+fLfKi/J4SPQ901zoNp
	deiQjBlQdRqUxXAh7WsfX82rMAemqU/CUsxIPve1MeZYhKl1IphPwXqYxNkxYnkx
	hrGCMgGZ8mvUZZDIKUxg70BAYfLHNhiZe5tOewARqikIBNSxn868wcS/xw/bBZoF
	/vfYWOOr2ZgOa7LSJ7V+LIXn/UUquaO4V91YeX17+OjdXQZEgAPd8id4FXCmb5Dn
	L5+N/8wjl13YtYmmAKQ+pNpNSl74l4svd8LLGN4u/U5NoA4By65zZ1vYmhEbsB4D
	WPnbDQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb4d1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 10:06:58 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94cb06009daso30921685a.1
        for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 02:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588418; x=1798193218; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=;
        b=JLoTrCPirolCX0W4EkPIhz4GMeRtHoiDs/9Kxqj7+KB7phXLVzaFV3TiYTbbEM0iVb
         mirGCULk8MI1S3MgqEh4d/Kx6EToAn5Y2k5FJQ2m3NHEb21audomxKffBsKVLwwlLYkr
         pzCecPCe6I+Up32tSXOuswHU+lWD8f1Ku7dbhhQZzVHWBYswXS4JEdhWKVDO3bKto6Dz
         yqed5Rr66jxRH0h8CoDLuYcPXVUzTmUfC/PYMSLS6+nzZv9nEE61pCCq2XYGrXy7ABK7
         Fcntan/md/zkFwuzEj2wtjupbeTjQfb9wMRAeCVjYP4P18FnzJbeCFhKoNND+qTRFxgN
         889A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588418; x=1798193218;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=;
        b=HBvZp/nftzUxKREvSzd6sGMYoz2DlaYd3GTp0o3LC67CJuePF9JE+fCH7ePQgW+5r8
         FWq5+unlFV3j6hgy0tFcn3R2lvrTGUkxsXGzpgxkv0a9DIsKX3SGWNFjsuV18BeX9h46
         hq7m5WW5P696kpx53lCO6blYQ6GheBMNXIWGnGFYN2X/3BGibYO/0k19vkGVEp+16Xba
         IbDbOXjV2RH1FmwiAsl3eF1Bw8vi9VqgerleaH5OF82DASvVAWOmTic90sB43eFaTnOs
         IU8ApUPY6z//MzfE82TTkHgKbOy0tF37YA3NDKuIRCLacdAhCb0mOanDAJCg9mCtI9mE
         YOAQ==
X-Forwarded-Encrypted: i=1; AL+hErFPRNmXhw+LVEZ4kIVMwc+Us4czOJll/JCq09RpBPBnXSXwZBiGkZg0tQL0K4Ia+PXO4Lk5lg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHT84Ph9pnyAivIRHnU24qd3f646NUqVg+V6K6AMZUZudh8WqM+
	B/2cTJCkZS6q/NWLxd/NRr6xGIuHrYWvwfVhEAhXEzJRYaqY3Sm/rMZpdNLNPlVbA7k7u96baAA
	frb5+fA9TfREcieNPyf3yyPmeXGemuPZOIkI89o2dHCRZ4WH29/Ed/Ey24w==
X-Gm-Gg: AZFdTZdBfGEC7g8bvfHJ/66fNAc87FvKqHFeFAMKi+I3Lk7pdm8Nx+nb7IzT4GEJnfc
	AB8z43TJ+Qp4a4UqSe4wJzdPOOWsWH0tKEXMxDFIj46ZX9wiCCaNp+WXuU79/9nc3/aF1G7cx58
	z1WugHARJ6rIaE+z6+iI70IDP73gsse3azooIAbB/QE3rV8NimCUOXlhfkZeWcGHOSJ3VDBfNnj
	2FKIoKoguJHvSMca7MQ/McKgwjL17KYO+9dM/il8OTCMY7UpnLbssesdzyrND33b05oIoXdkDxk
	+RVMEp/51avhXgeVp8OJLlKIIqKCoAyvcoAR5N5Catq2og6sKNX9TC+hYlPxfP1+yglEuPYZN+c
	NtQoS5WVdxXGQlrYC1Gd+i5R/xIEIfFvVBKFMDziOtqvBdB423l2gq1HUBHky7uK5DXyoKPup4a
	L9GEcm2w==
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr758047985a.3.1797588417877;
        Fri, 18 Dec 2026 02:06:57 -0800 (PST)
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr758045085a.3.1797588417401;
        Fri, 18 Dec 2026 02:06:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm3880194a12.29.2026.12.18.02.06.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:06:56 -0800 (PST)
Message-ID: <f9d32bf5-e349-47e6-bb6c-8c3149d67de6@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:06:52 +0100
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
Subject: Re: [PATCH v2 2/5] arm64: dts: qcom: sdm845: Describe the SLPI
 fastrpc compute banks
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
 <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX3fymTXsINYat
 rNx0X0fvWQ98mKy/Ay24LIIXdiBlKzdj++BNKuV7q8N5CglG3QDZ/nsw0e/WgA4IYEj407h5VBU
 ATJ2Xx64c+zkxiWqtAC9YFA6b6LP9D6DmdQcpJxT/5aZe7h0LM8rQr6t3bRe6xZ68BoTejK6i/D
 3eLEMq/+R851wM4Rh+pOvDX0pcfBTV9h0kyWC0/F5WF66QI6GGJawatKYZyDR+KbjfRTWgSOuYP
 WnoGT0P9ox/CQAoO0Gn8o6cfxSiVW8p03Mb+5yJIRKs7kvGg60rndLp+BgnVVK7Nv06YXssGJsA
 tlAUN16/KhmLa+JEmJ4z3duhNIQxSyl72WU7wKo7gvfhaPl1/XDrvyWYYysON80/Pvjx7VUeUs5
 30iPTw10Hw1q/sFglnTbYOcKHMaeU487qOfXH4kJHEjABjHccX3VmurGtHXdXmLwDvGs0IKqZlV
 hauC/+7OWSJqsCu60Jw==
X-Proofpoint-ORIG-GUID: ZFF2dI_nvGzh-ILBHog407ZG6o71gM16
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b2505c2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=iBGRMNwyvt7ilxkz2F0A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX8vZmL4V52zjH
 eobIm49b7yBupjKbg3MF0pdq1F0BsExEDRcKARarIxOGnmPA+R6WXjRrzY/Syd2qfn18THAh1xw
 Q2a2qdPgmEXeQITLtAx7zQgpi1zNk/w=
X-Proofpoint-GUID: ZFF2dI_nvGzh-ILBHog407ZG6o71gM16
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> The SLPI fastrpc node has a single compute bank with session ID 0 and
> no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
> That stream is owned by the hypervisor and only reaches memory assigned
> to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
> fault that resets the SoC.
> 
> The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
> IDs 1-3, the same layout as later SoCs. Describe them instead.
> 
> The fastrpc driver uses the reserved pool only for session 0, so drop
> it together with the VMIDs it was shared with, instead of handing 16 MiB
> to the remote VMs for nothing.
> 
> This depends on the SMMU driver offsetting the SLPI stream IOVAs.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
