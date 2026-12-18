Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582612;
	b=Z78HPu6hW9YL5e6noVeR+O8j5qKyXMcbCl4heoCuWq4mGF7HwOSKfRLRJWgXbODfkEwW
	 XGbl7qxTItQWbotG2br/Mh6ZX39UUECISxO7EBlG+TKFcUuYi/gB4+BZoCekTen6NNT2Y
	 1HUfIFoRgfZFyt4iLOz+yP75eK1x7KGcbvkfFaIrKW/op8NIse0MDa7P/Y7OuIREEiEgJ
	 Pnabv+i/xM/ErOZs/i+ZzoZne23Fw8jlflXRoDlpA1efrsBXUsmTF46SBj3I5Qg4p+6pR
	 aPJrE0cgsIrVUY5zx/zHo6qZLHSakBPJAyQdlmFoUM0LiwIY4NyCtXWDPuNeCpSR0yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582612;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HCz0GP0Rk8fWFDheB8m1Ng/4wnV1AepDnQd5YszUQPE=;
	b=L4QPD8t16SdEfPsREhNjbcmt262i6GcThRRC4+ELN7z3TMmZCJ8DY0LtehwvSyRaPWSb
	 7M7j/YwuSbi3XmyJ1APTAqDgEcUI5rQZyhTyRRdux33I9ffLpOeXJxGR3DSFtQ7h6deXu
	 VvLaaYCmAQVK5s6oPJ47jRmsviaUGahWVBU/BQZB6nx22aqrjHtYBi6jfg106AJPlOSZT
	 aLDcZaEUG9SUPFRt/duIRnHf+eOR4+mEs0mg/ehpEreS7a1PI1c8SZPzB+7deiQ98Ika/
	 2It7Q+RQbuFJRGaiq1xckU22Me8IkN3fvxSblXvNWPSibKM8RWlYLOymbH8b08D7MOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpXgNiZI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kXeGHy5i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33AD606A331
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 08:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C33AD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpXgNiZI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kXeGHy5i
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QBGp1837230
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 08:30:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=HCz0GP0Rk8fWFDheB8m1Ng/4
	wnV1AepDnQd5YszUQPE=; b=bpXgNiZIjeTY5LzuEMdrRxvZc/XkKengX6hZLbWC
	BmRWGTYnE06ui3ezLIoESYkm2M4dmIRcK7kaqCFI2pF5vIoYCrYPWDixhqaRiSt3
	DDUU3RoKTTeMabGSN+W0CdqL7+a2F+8U5ixBWSPyoJH9IU2EsNrfzeqR3R/oUGmg
	v4Nl7HYetzDQltc/OfdXSVAvH07CwUaD1hydSoLTnZVH5OjXFlVoCikTQsT/0Ub5
	7LD/VNuUp0i6IclAkSB8S5V3qhcRl6AvfqU9yQ/H96DxpaPO0M7jK8FP2YUZCMQ4
	3O5DeJDPTQO6RB2DUX69SMFIL1JtVTk62PoIgkpI9clYpQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1nb5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 08:30:11 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a37bdbae0so359781185a.0
        for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 00:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582610; x=1798187410; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HCz0GP0Rk8fWFDheB8m1Ng/4wnV1AepDnQd5YszUQPE=;
        b=kXeGHy5iskVpmSlxDkVS0CS5tVjpwpna7jshnm3VxQXSvqXj5N86jYduksFYN/qI+H
         02kaQOIIp9ixeLZyA/xoBG8xxV6eLLNfx2QSRkks2V6if19IboL/S9XuFh+TbmqI53ej
         D5H06G94iJ7NICyU2+McCaN9yKTp4DyGVoKp7pINJ927QabMUe2jsTMkv2P7tyk6lsKH
         kP404UgPQ3UZVaACdzs4a5brDqulZ+zXK1YhCEn3qJsddnMjnq5ZqfcBv3z5ULFyDewp
         V9nSm5UTNB/Pfxq7DqCdgN0QzoYp1/uxkEZHptlJZeKOQXiiemPR8m0PVtmmhU0+r1fV
         l5iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582610; x=1798187410;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HCz0GP0Rk8fWFDheB8m1Ng/4wnV1AepDnQd5YszUQPE=;
        b=lHBNgPTkr8wSJ6+O1CHLBcWOBxDbr8ZMoeYsPt2rlMDtVKIHIzid9gigVRtlRmB2bT
         xDR0hvSs6cD/u6vYbqfJ35xUFurWaC7rah24itcbzTwtzBGkCg5NDVabYqFqPZUKE1YN
         2BIAkOOufBlPnU6mNky5p9l+NQMyKHx469smLSetiqq9dp4YGJNFi5JjZm3Ba4UeGYl0
         b8FXYF654QTsC2M95p0w4D3wyWIAQyY7+SVismUZEtRuHY01Ig8gC5P3c44pn3tojs/0
         eLbanfE2f/dq+IX6dNH64ek9qSkS4NTqQaz1ybbUhyOe6bWVC2GKCs8X05UImAcCQvso
         GuNQ==
X-Forwarded-Encrypted: i=1; AL+hErFjx0HVtDZRW5BoRUB6n/iGBxhzR8x9EsXlp2PyPO3r1NB2P/7TgRTtI9yB4DT3c1q9LPgmBw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFW55VslYPNGs1Owa10lA9urZx0teluK5S+UzIfsQutMYQ2nbsC
	OKRfgPa6o+QFHAQ+RMWT8wFYAjGMfm9pbt3E91ZY5nnyPo4sRn3Qs/Bu2oxmnlkADXipjGlO1OJ
	zr8NxDUmD9OL4gAHj5/hf+o6brqNzkEbL3EIWBVo45+R3Xg5/jv4rmDW01w==
X-Gm-Gg: AZFdTZdosv3D2RR2sWlPTgefse+fbR/LgIH+5lF9YtLeo2CudIn9p5smtm8vTSph4rk
	PVsXnsqME3/hcqbBa++R9Nb3KnP/RkvA4AghlagwCi6ejkln8ZP0aYbLZpz+PKxqqvfk4b8R/He
	TKjqRPaX4JWYKpd+xKNX6RgWsZVl4dFsuRQWxIHqe1mrjxk1Ts/w9TJfvAtYDjY+PSQxsIyLGzM
	t4UL80jEcUqvQC4Wm/fM/hlz36fp8E5IrQQ4j7zYhXzWfGaXTNdvA87TmQKwP8POpKX2rmmo0sP
	/AyvfBW9xYyWOBL0kmg2YPWAFzumwiNm0Lnaw4dTQEVPR3xy5vJdtQftao7a0wIQQFynQFHpzU0
	ZV7Z5FL42E4tf/tT2zlHbMLJE0UBkxzBmcq1hgvZV+cf8qW5ZFvkKNljGvYVZKG+HF1VZUQDfZP
	Q=
X-Received: by 2002:a05:620a:2410:20b0:93e:84e5:3c66 with SMTP id af79cd13be357-94f126c8195mr603344785a.40.1797582609952;
        Fri, 18 Dec 2026 00:30:09 -0800 (PST)
X-Received: by 2002:a05:620a:2410:20b0:93e:84e5:3c66 with SMTP id af79cd13be357-94f126c8195mr603337485a.40.1797582609022;
        Fri, 18 Dec 2026 00:30:09 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36fcfd3sm36136515e9.1.2026.12.18.00.30.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:30:08 -0800 (PST)
Date: Fri, 18 Dec 2026 10:30:06 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
Message-ID: <yrhmujsd4hoevrhqng2bbjscni3ya3j45euwf34j6kikebr2gs@4wlbjoqt3c7o>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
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
In-Reply-To: <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24ef13 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=DXypsMW7Ghs1V92OtA4A:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX34IIPlYFuGP4
 h0I3EnTtGRTgq/5AuTCcNdVYXtppy32OMtN9JFU5gdbAdr79ots+Iox526xZeP/SjVC9SyIKEb0
 uA+uLCeth6Lf+o0epdUcE0FJSUa6K9xnkCcFjRmOS/7h+2qfuj9yXkiwzvDGfXM1ZNojFIxH0pO
 2FQQ39/4YHWPAlXzrWHNpyBNoFdiFMpp479ZIOgXrdHzJMhG2uZfL57ZAB/9zU51Yuie3uSJdqE
 DYX8f5RAE69MY/xZuwEbAzywMFGsUlJetqDkJN3Qbg7g9eombbsTfvD7LqlvcxHUEpSD9A5vkg0
 5tTSJ271vLpA0goWJ5OH3dSiOokdMjx96rzYMriYO1pZW5tI2Rqg/nE+ByHneUD5NFiCJ9Dlo81
 KxgMM6Mg4XNBVt0n3ktgiyH7lKSNKcLOFYwrpNiGDcq744cwIrVPaoNQtyAriiCWNM8jGo4AUDh
 NKnxrdVgqlm4CIJfFZQ==
X-Proofpoint-ORIG-GUID: NHcZS9DWGDap1bO5CqK8RsvIPptF_1qX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXxZPcaU5dU9uR
 Nfd16yNubHCmE+cpC8t6jXago+KkGhM+rtNidyxTaw3sUY46/V3DyB1KXh+uV2qxzKpbQ0IHxmt
 GooGujAwO/RmDIo+olluMR1dNL4lQvs=
X-Proofpoint-GUID: NHcZS9DWGDap1bO5CqK8RsvIPptF_1qX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033

On 26-12-17 21:45:33, Dmitry Baryshkov wrote:
> Enable the SLPI on Primus. It needs a memory carveout, but the firmware
> is relocatable and the Windows packages only ask for a 20 MiB region
> with 1 MiB alignment, so place it in the free space after the GPU
> region.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
