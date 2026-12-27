Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348354;
	b=M6qC/OJQabBd9AY5HUcUlDRP3/6dycP8Xm/0yBVw3gtN0ptuwUWETA3oO7S9fHbjk49M
	 bAmr1D+F7mmpIfMYBdSVvtQM25+Gruq7aPFxOkZYY6A0EnaS889ei76GILTv8VwPDxiUE
	 uVsrfd299D2t3ZC27ZmWApv7lsrASPpB/DGVBM76HESQjUWvekI7Ts1q5egJbxZFbSaFY
	 ujCUJLqJx7z/bGRL3u3lCX+hS7DX63ZiaCqvxlZkHSccHaNtdzzn1dJZUZmJsYR8sOVBP
	 WfCh6jTalJ6GMwse7yoABIPAB96K+7z6vDcuXJmkWEc3iMPEGltqhENJoMV5g72u6ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qUHwqvoJwIteGiyMnWuteqQeLnJcFFcT9d0rO7diQoQ=;
	b=Vo7C2cIUf1gYo2wNSQJOKHxHQa3ax5GkaLrufB1qSUwNefdy17PvtsRHm3F0tbl4SkcU
	 Vl5ehriSyKepDjlVGIrTWKocSPb+c2/uBpDMoxZGfNP6+DGnBjuQ9z1IX5woD+0Ox+mOr
	 t/Otjza0GWvWwdJcvyHGroRXQuS7k1x3+6z8ZJXKE17Fbyw0E1h5zliueTExa7J5u4c86
	 N+Bx5oQxM/huuPwvab1sD/CjQCylmKf8O34oj26YvbfFCn5FIb0RXidU4wMKmd9JkOw4H
	 51AKOR84PdWLXT52iqIqyuHidZUxBdCfes8psSooK5lOrKvrB41S+N8WqzMn0PH5unQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o+iyY11r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jOJCIB7X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DEC606A31F
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 05:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08DEC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o+iyY11r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jOJCIB7X
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR4RALm285859
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 05:12:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qUHwqvoJwIteGiyMnWuteqQe
	LnJcFFcT9d0rO7diQoQ=; b=o+iyY11rRxNKm0oXVGqVciVT0SoPvalpgVDYfnbF
	ZxoWIihpAWEmHn1BHIFpT3pItapTNTomh9ISyLD7OlOWnVFQMcf5Y1x8watoU3Uj
	hOpOzJD9baJFqmIPrZA1lnaPIhgrz5IUQZjFQJjA95n1NLTNmCzSNcZMttFT8VKc
	4JH3pJRopvIy1lBGr+PUafWrgt9LqS6fXtBAhqNMMmrGkgtMjSPObN9elpzPw0PU
	QvFkTcM2FpkeAwx9XIH7GkegyPjTR1YTng8OTIQDurFsy/IgqQ2LoVgLTDH2dKNz
	NT5eGclRN/iEYhYv1fgJz4+r0iZdrNT3cNMISmegOotQaQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh207y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 05:12:32 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95452706a02so498593685a.2
        for <iommu@lists.linux.dev>; Sat, 26 Dec 2026 21:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798348352; x=1798953152; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qUHwqvoJwIteGiyMnWuteqQeLnJcFFcT9d0rO7diQoQ=;
        b=jOJCIB7XWG3tFiIo/wqjNqFnyZ/uK10wwfCF1eR5r7pqlJ+9oY9GhNWZj/LzeABWup
         iXVJzAkqslELG34zfMQxNXCjl7U61vEnG0t3jSOAaefjspAjX0wfZelZRRfV6UiY/bSs
         DyRcWPWchw4ZUMuN1v5xDys59FrgUGB3uZUgMKyxtdm+hXJ88C0U77oBpyv9BSGnc1bt
         m8T2kyiGt3GUghwcFpNjB6dUPJQVK+nl6MJLpQjK63MFqaivUvCN3Gi8iymqPL7lkrXW
         5N0h9iUTj3hFaoh2hv5F6stYGt/6IIhNguBZZIbJhYpBG8NSD3e1C6OIjt1RBcd7U3Kx
         3Chg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348352; x=1798953152;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qUHwqvoJwIteGiyMnWuteqQeLnJcFFcT9d0rO7diQoQ=;
        b=QRU3+XnoBQmY/gHqfgv+lKijNLudgrXmSk9XGwKbTonRyWSOJmvMTiadqawwU2cr+H
         Cv4CJrEnkzshb7JsSepO8wrPje16Pw4XQ0jy3JzXupUmZyHNd6uuz1LsxeyIR+d8uedK
         ERsOrvLU5fhV4cUcxQmSyfvZn4ixZlJH9DgUdTgX8vWvTM34wZi3IZ6x/ToknrSFgw0O
         ro/IAymN94qqBVapncysSrkUsvko86IWzeQynTEwjiIw6gCr8A9AcKUeJd4KCCpa0Yoo
         p+wskbEqLnaeWRAXSj39dc7tFU1bREvHIUHLTlnfNn38ghLb60WfW0AvHXlV0lvNqbRq
         QjaA==
X-Forwarded-Encrypted: i=1; AL+hErFknlW51IsP3TT98JBSZMhNLmNhcVVp7rBs7zgylqgQs3wigbr8ARYpVvYFVSZLj6tQXgwN/g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGb+LkglwRdJj0VTXNQgQilUy51yubzwHvsmMAgICpt8oCVkcNO
	MqwYym5+VgmVkxF8aIaP2uzPKeZ2lytiSaQTVFHyPxrNnFhBJRqIazZYaVIkL5VknshtL990N+7
	iB2niI+J7OGzVb6HbgctJIhQK04LskHoBU1yq279K1dVf1eKzOivoJDGe8Q==
X-Gm-Gg: AZFdTZcRv8oJWlcfSmbDj71FCIsxoQYxOj4fLjz2AUrVR/s1GKzK0HtgnlTshewhUEd
	SGMFoxXPF9lo64UA9XlzzjbBxhUbRvJXiEKhQTXqjTvHbd0NRIwRGrdJUa6iS22c09IHuMA1wV7
	zVNVT5MSZUqyGP69D7gAIzgYagPOHJsgrMC0C+8X351uAlNR5EjNN1vnw3CzuF3Pv2Jnj2iMNtG
	HcmxPSt3x+gLYqrum+JkcInlv73VDMnypmFEVvPAn9Z8dGQcM8Wkzws9fysqO6drTUHGKbf9oQ2
	n7Z3aYF+N/JwPy4BvxbuhiwLAD2lv6ipo2AUSCONk2+cWi9YcQiaFBmBYCUnjo+o7xZp2goyMnJ
	Eo9W2EQjMxHBYUqkAnzzazZQEWUkA7TSnvcciFNeeAKP4jvoZZUU1D5K1gQqvUBr6O7x4oFp/eM
	7dc0BHsVJVxY5IO0ukOrJShAjfQcKWEArCpuG1GDTb0zJmwBSsmu5lzDd6k7dXH730ObWwqlid
X-Received: by 2002:a05:620a:c41:b0:94a:7ada:a2f5 with SMTP id af79cd13be357-9562ce9a26emr2739426385a.62.1798348352391;
        Sat, 26 Dec 2026 21:12:32 -0800 (PST)
X-Received: by 2002:a05:620a:c41:b0:94a:7ada:a2f5 with SMTP id af79cd13be357-9562ce9a26emr2739422485a.62.1798348351707;
        Sat, 26 Dec 2026 21:12:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5ae8cf7b0sm2815159e87.77.2026.12.26.21.12.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:12:29 -0800 (PST)
Date: Sun, 27 Dec 2026 07:12:26 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
Message-ID: <76sih6dyen6c6msxkesqh6qy4q5ytxyq55bhxtunn7adtz4srq@deeirrfkom22>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
 <9371d52b-7c2b-4326-8e49-33241de258c8@oss.qualcomm.com>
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
In-Reply-To: <9371d52b-7c2b-4326-8e49-33241de258c8@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfXwDGmRG1Jlksz
 /9BP//Z0rCQqV43z5UX09/3Uh97N03CUU0otHcpLeyJAEMVf7kbOB3Jw358T1kvFwyvnWPpv51k
 PFFlAKR8qqhbI9+enuziR+y4QoZZWzeMiy/cmIZbzkdPH86UDgVFRt68wMD7jL3xoiVp/PW+z7e
 JU8DVe79tFKJfuscFJaO/4myFc0cOjOE2MbvQ7jfo/dlfEFveH3qYfszUku8cS0wBaXi2UlJKvr
 6G18nBUf1/MCOzFN1566DTCqCdYKejrGRhI36+0cIRxZ7GUYC1nwrfr4+2VRFtZQxzyByQyuTIS
 qHVWxKYXnb72dAjIlISo1kWlsdRvxeeFRP2nZkew32ZhGBHV5SbyVgRzEkRl1asH99qF5tSN4CA
 BbIlEJfVJ1QO6wo62CLWYf2vEvpfxnOLCXu1OHeSlFTCVg+M+x8FlAZaGtAlvrST2lNFzCO8U/Q
 aQZiS6pvAn8mqBAy7UA==
X-Proofpoint-ORIG-GUID: W33I-9MMmZeNBIUQAK1IKkTNB23y3oQv
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b309e41 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=JMF9bDy3bX8k7oQKLO4A:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX0vfRgpxvvtsF
 mZboCgGOOoYU75Ldn+tXYXbL4kzFRTRdCX/LceQsGvfguqmvBcCZKtsO1V+nHza3ZMq7fP9PbwA
 +CAGbtt8DC5J3xnEdHTiSDxwmvDd1fE=
X-Proofpoint-GUID: W33I-9MMmZeNBIUQAK1IKkTNB23y3oQv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270020

On Fri, Dec 18, 2026 at 11:04:29AM +0100, Konrad Dybcio wrote:
> On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> > The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
> > which runs the sensors stack. Add its remoteproc node together with the
> > SMP2P, GLINK and fastrpc compute banks on streams 0x5a1-0x5a3.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> > +				fastrpc {
> > +					compatible = "qcom,fastrpc";
> > +					qcom,glink-channels = "fastrpcglink-apps-dsp";
> > +					label = "sdsp";
> > +					qcom,non-secure-domain;
> 
> Do we need this? Or could the driver use some adjustments?

I'd keep it for now. At least it matches all other SLPI units.


-- 
With best wishes
Dmitry
