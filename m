Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338150;
	b=vcMDAatNmQ6+VeMtVT2Hi9+l1flUiaZz27LryPPkwCAMhzMoK6DpDz0Gx7zAmZpPGALg
	 ghNUYXwEozTgEuz58g8kCB9soJmJ3eeSu4wSHR7oS++ToNlvvXguxcWi6/XGxZPHL7wOD
	 9Lmqt8aQoLwyR/+pH8AvZ+2APd2rrFn0J0ZYTXHhHkIHZhklnXpEan2z2hlD3+e/0uhlk
	 nbjnpIpMz7DzKHZOsZH4yRbj8ympQKYWwx1cC3d5JXY1OKkDZKuVj6j+Elt2Y6gFADIWX
	 Qz8OqE8nOfYQX+LpH4HFYIWv9L6aUzEeEUF6PjoQjGZFL00Z04uPjeUI7mSBjQDP90w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338150;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
	b=T6tJ8rcToqyB0W/y+X/Pv4AcYIuVyFZRFZNJ16Mzyg3tRpIMF061RzcTHqRcE593AEhN
	 0JV1QT9Qm3Dlc2h5J3r8HLT4gZ+a2+5bhUyuJyYGW4xgFxcKYMAkrf6e7FCbfCrZ08XTP
	 nRbuTxZDcviTOFeoPk7YMgc38T85DOMLEvXTAMdOY1YpajjEz7HE/yJr8wdsdU4bMQgTg
	 T3ELOIa4Vn4MtoGl3I9oWROVxVumWBDgO32o0RS6G5BpcBexDmPBUbFMIe/dKGfibjLEm
	 3YhTTirnGUsDXPCnWq7lJ0wWCi3No7aLmOfbAXr/q0fnkP7awL1AZzTFoM0mUhrfZMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Be5rt1Ct;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilMDY8m1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C0E606A31F
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 12:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2C0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Be5rt1Ct;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilMDY8m1
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8xDJS2170013
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 12:35:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=69l6DqigmS05FxVgit+kjl4k
	Ze9qfeDJMhQ1Uj1GAKM=; b=Be5rt1CtA0GllWlsko9JePV8HkTrEJFutFRxb4Iv
	UUwxKC8K4eAtYL/9TkL7UzZUcngBdVQiodAg91AtnULqbVm6xRgJvX3+PTQGtNh8
	yg5xL5IoSF/9Mf5ZP5YbovRh00OZFhk4t1ql3Km2ISoxITLEl7Kka7jsfimtuI03
	teG+qcDMCeRrgiaTWrgSTLpcNthdIl260YLiAjjMVrOOFanzke8jfyVblwREo0S2
	kS6W5JkRTO7zZs7xrL63ZRHGdxD4xZ0Y93S+DmEVTMh8Qe1YKBdLUNlTdyQMRnof
	rSALzUr7118wUjsdLOHt/C7M33LVBDqK85EMk7l0AW/vlQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaae5u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 12:35:49 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9907539aff7so391316241.2
        for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 04:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338148; x=1797942948; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
        b=ilMDY8m189qaGwOt3sjyh+kJms5MjQ89Rz8ECTmbcwi0NQYZiSW8HsJiXOkeHkfgRN
         Ae+EjHQyci3hD2Qu+Xryr5fKH4BBxwDImvd62U15NFDXfOeiBrvshKgDSf9BjQLyWIAm
         PkcDkFC5BmI+3sGC6EXETJePUXYiQYg0gWDrODaSwF7AujDaMXIAjAt/o7UmkFwbJoRf
         OMfmGYP/iRb3wNO1WMAbTSSQoc7aHGTRVOfIES2y/F2tVoorxqnwQEvPyGSn9eEVH+QL
         xWaxiDAgGqxkRbRpypBcOQ6O9LNJZFaqnxlWvb3nNR8NDdPFTCijY6wJ2BcSPk2Y2hrF
         XWug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338148; x=1797942948;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
        b=1eqDjhvUFpTSRoVEQ+nPjSj4zBByY6mQESUINc0Es0QLVv7VkP4Iy+x6aF8rPlCVrk
         SRsI+dR1vfQIFdSsRaFEj65JTZNmTRWDv+cTYwJ7YmaC8U49Fe3qEfEk5gad5DUawEIt
         xiS3Ul17BTUYNoWXCgV6G78YwqBneK1I0DMqX2cHx6U4st1I6bMW1Wvldt7oP59J4buu
         2DBdMKZ0AXIyoMRgn4dUAC1APJ2gvVd76+cIZRWE95sMfWXD0AoYL1uFX7GQjGnOqQCx
         OuJ7Mdl6v8vCPn2uqWFyASt9Becvt3iemzE0ftnEjoi+fwSHubz3GnEReep20BLqZLrG
         4XHw==
X-Forwarded-Encrypted: i=1; AL+hErEKqf7oJDzb/7RjXsyFnr8jyRg/OO7kxLtdq5HDj46PjUTMUVjQ/iz32s95oYAg3uLOh5TV0g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFIehE3CON2wYyBOgY6FN70Y2y61wxjMuRxJwCPE6OFsSqErsc4
	xNLOhyv5z1xYzELbPgNt5YIonYFd9ZYdB9Hq129FVZAFmTPmNV2/D0YUtG7C3q8YfbIhveXktAB
	ntDQjfcP2iARwHXI/OCcfdVAxeWJJgT9uYoJU0ctKW+8hBcYtVlw+BAWcZA==
X-Gm-Gg: AZFdTZea55vt2CR7liqzAje/FA8vMfzyo2lYs+Sl2ltPdY7D0d+EcnL+MwUVTm29OoD
	XLxyks9cWE0jUjRqoRFH0GnB2mDcySYlKe60aouDrnmEzYtVkNShW2w7UclauPB2fsmd+/IWcFs
	OuqtPX0SPwlihhvJf1DTnClkFHiXyw1wt31IkWYFHVqrUPKCkaYgXBINrkJPuaHE8/iR6ReELd+
	TEpek9kF8Rn6+ABMOHrrwrQBBGfAQyZ0F8ohqzl1r2b78h5EOZS62v5SncDb0kyy5plIR2vfXqe
	tZPuSqDLphVQ6dHklVUmS8lmYd0FlK+sYGgEIMIGEizWybnm9KkOyS94Bf78+9Hoe6E9ALHl/uG
	ROQ6skmHLY9VuYdpPk17zGmu3tBivZf8FNl0QOuRqYAVOzsNFDdFpeHMtG3U04JgMSd+IiYAjBA
	==
X-Received: by 2002:a05:6102:580e:b0:7cb:bc5e:7d9f with SMTP id ada2fe7eead31-7db8e184f43mr5104053137.11.1797338148190;
        Tue, 15 Dec 2026 04:35:48 -0800 (PST)
X-Received: by 2002:a05:6102:580e:b0:7cb:bc5e:7d9f with SMTP id ada2fe7eead31-7db8e184f43mr5104019137.11.1797338147577;
        Tue, 15 Dec 2026 04:35:47 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f66ccb7sm4189165f8f.58.2026.12.15.04.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:35:46 -0800 (PST)
Date: Tue, 15 Dec 2026 14:35:44 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 08/10] soc: qcom: socinfo: Add SXR2250P SoC ID
Message-ID: <msearr3ly5nobukljigwyhpfkl4umx5fwkusj3gcfd47l3skx4@kr24gczyivrc>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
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
In-Reply-To: <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MCBTYWx0ZWRfX6ay4eg3CpQRh
 55ViFtQQU/tm/fd+2TW2oKqlU5y3bdIvqkq3XTcv+80ZCbpYcnDYtQ+XixdfU04FID7VQVUDChe
 M6/vDLJm3xCNHiRYWuuKhS6rfh/MgBo=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b213425 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LhRocqwud-vUSYytIowA:9 a=CjuIK1q_8ugA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: XdPucnpyQa_ul2Prt_CFlarZiGtefL-y
X-Proofpoint-GUID: XdPucnpyQa_ul2Prt_CFlarZiGtefL-y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MCBTYWx0ZWRfX08vONUvHlvXZ
 NBES7sJFi3ly/fXOPETeISs8/6qaZHTJgjgkjkSKGg4jlyrqyFzioyUvecJxgQgIsM5KrgCbWCp
 j/40dcXkjn+tkRt5SM+Ani2kRSPK6zh0hs/MBjhwMIEQ7CBeNGOmpyDcuc0VeXONz64V3Jw6vm0
 rVwnTu8vCzhQj8KUYd4Uhr2sij+f9w1caBbdpQ9cSibdAYBXL7Br1XSfoqK8Ap7+PDHas2Zh047
 6QssdrnKj1iSIQSCH41Cgy1AwgGHTlo9JSliumYUUOnLlki7M10hpNi0ez+0qYAHYX/8sjMVYFO
 QY9P4Tn4DqarrHRmPsJiiE2US4pzcyxJUDd9yJzwX8cWD4EvgWD67qAoeDBWJDydU0Ceds4jnaC
 o1MtRtAJrat9xwWy5FWHPKrxdT+ayhxJiMP/nfet4E7RyVPWRezTpPfeUQ8yCYiob+MW5d/piu8
 0lffA3BA3j3xKhXXUQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150050

On 26-12-10 14:20:48, Stanislav Aleksandrov wrote:
> Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
