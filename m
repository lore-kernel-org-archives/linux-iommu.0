Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348301;
	b=Kq2BQyTf5Rs0LvOHV1k0WYlWeEE6JK3w+p6CsThr+1AubPldE9b+DAtzwQDN8ZvgScrN
	 siy0hTrN1fdR2hWKAj2qWMeYsnUWJANwGaaPaL8un+c5OCMVLuRz9RorUBPo0DNzP4Pff
	 OxiI9yAagrzYNkABGb1iBFicmGZyvuWxdt8gegwxCS7fqVmX1BqCp+0NuQ080pSnG2R+x
	 cov04c92GyIPkor9StSlUFsLOOU+f19HVr5g2EBowUcXp7sSv6GBncEUx7d8BBnVqR4mM
	 AqZqrF6/AMf7l9HFVFnncWX6QcZErOAjTKAuEaKkE8tXDrhCbnWrp/zQLvlKxwwKSAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348301;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eJhVEiy/ynP2+AW+sGPW9sCayrZdoK3Ye6EgbZTiCEU=;
	b=vV+oa/NZw3I3GE8FNRdaCX5qZCkrpqJ3V0o4Xd/0+gm9SeLYglsRGY8S8VbtvF4MfQTB
	 WG4o9M2FtAmonLDBRyFkE/8v5GfQQgoJk5t4rKNP6i/0uXFxnBLk/MyvpCcvjY/eTOsES
	 kKDdeEd55vl8IPcAL7ns2M+k9ECqQjbiaomdJ79bE35tGLL72zik7ef5K5k+hbno5xyob
	 NbODWqBxs69wry0IhhKMbVPIC9NangeYi0/uGWwn4bKwQCQmdFyPOvm/+y8WbGGuutjN5
	 2N7gWJmuJvGmMyOYnDolrjzDdhmJgVPs33Vk2FSsdXrSFelRvB3UrmpHPxEMpQhNWDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n9I8xdZ1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iZlQNnSX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CCC606A323
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 05:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46CCC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n9I8xdZ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iZlQNnSX
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR4RFbC887004
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 05:11:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=eJhVEiy/ynP2+AW+sGPW9sCa
	yrZdoK3Ye6EgbZTiCEU=; b=n9I8xdZ1gFYARLN5a/4ENOs9Q4+AIuTwHV+7oGbI
	c3tCf6a86pp8vAaR9hS/YonYfSTG3/tRA+JJeSSaKHICQdIVd2Ae3mkUon9bAcLc
	QQSpv+cMVugMuKax58K2nKQ2LM6rE0DXC8G0RZGGFOcheG6nZ58Mza6KKRGT3Cl9
	nsdpOwqx1Rm6DuEsZWLsRSC+bIQmJgPDHvekMontJiI8FRPRVUTxjIfB+yKxkRXM
	99eI2touFNHu7ZcV3zCgNqEBLfEE4v81/QNuFEX/zPlYBfMDJNT+fI4piBomXwCk
	/EVd1DHoVVkn9aPR3h82rgb3e0oC81i5JNrEBL8jCPavIg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55yhy9r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 05:11:40 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-953c4593a2dso898996885a.0
        for <iommu@lists.linux.dev>; Sat, 26 Dec 2026 21:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798348299; x=1798953099; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eJhVEiy/ynP2+AW+sGPW9sCayrZdoK3Ye6EgbZTiCEU=;
        b=iZlQNnSXUO7GpWrfqkI+6bRuNq2wcBdQFmjBu1vMhtXddci2Qt7UDi7CMvwm7X9oBo
         5x4f+g4y/uCrJbTSrt4PZsIn2yIXKGCpx/Ii/dRwVLlZZI30OlumeKihllCg84VPB4Rm
         BfdKn2m+gzbcEawsns43FeLY+z7OC4eOtepFD/g+grZUuaFSzyirLnpLmYstukbtNtgE
         hMAzLMc7EssQgJ2OxJ1guuStaFb4JBk5B905khyGrZkY95uKEy5Irgw7ZxR3XDa1yPKw
         Xb32+5xtJJsEVXwYjCTEbOnR726V1nrjEx3lr9pwk1VhPLAfDU/DJ2mHMRNcJVquX8MD
         zG8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348299; x=1798953099;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eJhVEiy/ynP2+AW+sGPW9sCayrZdoK3Ye6EgbZTiCEU=;
        b=gs5lxRRSkFDEPI1g5AegwvvtcEAuS/VM2PTT82Tzn4PzO9UCyOiBgBi5rvgW77H6tB
         hgAtjShPMfWT1uEgqP0TnAvg5Td71x1YKJvUHmdgKWGjSk0XHny9vtT+lKgwwewjBs0e
         +W2O4ZtQmYMEoFSinmXlwr9WDRyOE/OzfuRX8LUDV9FFe4KStb97SMppoL4t9H8u0N2y
         oI4stpQ9K6jZtKwVb5I9v0sXVsXJQ04RCvzpRAzaT6iKqwqKnb5UEGAyb/PMKqrU46Ah
         xXYYyX1tCXDZs7JAUR2k+qHwcCgHoX4l+GZ5ZfpDs8+gf7tpLs3LTKm3kA9zJNsdW3Zv
         qtzw==
X-Forwarded-Encrypted: i=1; AL+hErEncRYXljceQa3chZ9Bt7qXGA64UdlFyJysx5FwqUlZxHZLazjBGgdx/RZB1XTnwM7deENI3Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uFUc3Fx2sCbNHHAfIc21UddsyMhS+mO3egpfRXzX50pKdvhnfSh
	yC/ZC/2vdMMiX53xhRFiJwmNMuG4rhNbNqQtPTRLpNCnpw+LyOrt0Eg3gYEtz+cdTd6Pe/kyp5n
	HkAzTq1TBZhcFZCtlUl3BlkFgBlBD1+/A6UI+kP/lG2FiGqfYSRpsAEqF3g==
X-Gm-Gg: AZFdTZes4G84kqjR5qMwlwzvdAM/JAo/pSBGH7S5lFiFiWlp/LYTSvPyPuyJhf6NDSn
	sCvDP6+xTwDsbHoynX8FAsopBmPdbIWIJURq1weHRlTV42D6ft+95dpbZXS84LjrCkcp1/7vyaa
	js2HHZ0RWW4M5dc0XVwY5+Q8+rx7njn2r0tKZw9h7NtdB0gQNxcdGR3OPthaJe6uRADBexZHZ4R
	iMXORfGA2x/NTjvcr3UV4j70SwAAASfnU6yJ0pnmntQ+12AxJIw1UH/aaaUskSkQBv0wjrcCICO
	Q0rQIXi3klw5Lx/Fm4tZdE/mBn5gdf9n/Ehlye4GclSJ76C9kunOi/pMKNeKOnPjxbKQpoqZQcu
	28d/MhCfvQrD3IE7rm8rQKWQsJvGW2SlNNH/aRAh3nmPNSuT6hAtbCCDuGs6QC2RLAxGMHP/ps6
	lqh8/MVQ4wA2Uq3ZnRu6hSXXQXiZs3N0a81ub9sMvzhmfOz26ssvmm+xVKHWKPqBt1t/Dk+Div
X-Received: by 2002:a05:620a:31aa:b0:954:c91f:cf79 with SMTP id af79cd13be357-9562c5cfb67mr3009968485a.59.1798348299578;
        Sat, 26 Dec 2026 21:11:39 -0800 (PST)
X-Received: by 2002:a05:620a:31aa:b0:954:c91f:cf79 with SMTP id af79cd13be357-9562c5cfb67mr3009964585a.59.1798348298974;
        Sat, 26 Dec 2026 21:11:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm56596361fa.7.2026.12.26.21.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:11:37 -0800 (PST)
Date: Sun, 27 Dec 2026 07:11:32 +0200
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
Subject: Re: [PATCH v2 1/5] iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
 SDM845 and SM8150
Message-ID: <4hqantpgcnjsv6tptwn7vb32mcibtwzrk5mpcbmc66pimpbct6@loeiym25rd6c>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
 <a007ff3f-5a34-4a8d-8eb9-d5bb56af3b6c@oss.qualcomm.com>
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
In-Reply-To: <a007ff3f-5a34-4a8d-8eb9-d5bb56af3b6c@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfXxtk+SIW/IG+z
 v60VJopk3jIUfFrrwtVn954MEfMKTNNJhtOhifg3274UiaX5AcGQaSMvXN6rS2MjDGcKJqxvfGu
 N9MIMv8as2iSYAhRKFaWrJ6l6+wZZSg=
X-Proofpoint-ORIG-GUID: 2YszQr9WNW53cflCxXv7R5vdBZa_Jbl3
X-Proofpoint-GUID: 2YszQr9WNW53cflCxXv7R5vdBZa_Jbl3
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b309e0c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=TL1GLHH55Wk3j6ugho0A:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX8H2GTdMHa6db
 hx+RIzr6v1o0NVlopK3Jjt/Agsql+hjsRm7NEAhJj2Qk+zLPKCqpysF9+bwlvnXVsE3Tovm5efp
 NoP5C/wMj6f0XlJAzt4aK00y1RtxOJJUbdzWdJQ4v8TFjaFRcycCUn5l/0AtQSxUqizoSVFuSvo
 uUYaJZOfAxyYDH5T4t/ExX8FRBdPFU31mSZHWVPUf+sGNC9nCsVQdUUTjip2wVJlRr+i2aGTSfR
 U9gv5cLTPA81NR3ezt4DYXvKEHiCxA3V9FsOmDG3s741Qs1X8Z5u1D/N4mq/RoSjCMBfccQDz+8
 fcAKy8E4Pon8pYPpYn89y1qZcxWk+WSx/QuzgbYWBghgStlfZLXegpPeFecaL/jtY/XPJBVccLg
 5sOajFHvf+TBTHdnvvwIIUW8Efyp7zg4ZGn2gKNBYDJ03/+ysdRn2eG+Pck7YryRq+r6PBQeMM1
 5zHu6s4JSmxNmsrBRNw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270020

On Fri, Dec 18, 2026 at 10:04:17AM +0100, Konrad Dybcio wrote:
> On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> > On SDM845 and SM8150 the SLPI picks the SMMU stream of a fastrpc session
> > from address bits 32-33, like the other DSPs, but unlike them it doesn't
> > strip those bits from the address it emits. The fastrpc driver maps the
> > session buffers below 4G and hands them to the DSP with the session ID
> > in bits 32 and up, so the SMMU looks them up at an address that has no
> > mapping, and every access from a translated SLPI session faults.
> > 
> > Give the domains of those streams an IOVA offset matching the bits the
> > SLPI leaves in place, and apply it whenever the page tables are used.
> > The DMA API keeps allocating ordinary IOVAs, while the mappings land at
> > the addresses the SLPI actually emits.
> > 
> > SC8180X uses the SM8150 SLPI streams but strips the bits, so it keeps
> > the plain SMMU-500 data.
> > 
> > Fixes: 81729330a70a ("arm64: dts: qcom: sm8150: Add fastrpc nodes")
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> Sashiko has some easy-to-fix comments
> 
> [...]
> 
> > +static u64 qcom_smmu_iova_offset(struct qcom_smmu *qsmmu, struct device *dev)
> 
> qcom_smmu_slpi_iova_offset, or something like that, maybe?

ack

> 
> 
> > +{
> > +	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
> > +	u16 sid;
> > +
> > +	if (!qsmmu->data->slpi_sid || !fwspec || !fwspec->num_ids)
> > +		return 0;
> > +
> > +	sid = FIELD_GET(ARM_SMMU_SMR_ID, fwspec->ids[0]);
> > +	if ((sid & ~0x3) != qsmmu->data->slpi_sid)
> > +		return 0;
> 
> This may kaboom if someone wants to boot without Gunyah, the firmware
> SID ends in 0.. one way to fix that would be:

But with SID ending in 0 the shifted address would be equal to the
passed address.

> 
> if (sid > slpi_sid) && (sid & ~0x3 == slpi_sid)
> 
> but that reads like quite some spaghetti..
> 
> Konrad

-- 
With best wishes
Dmitry
