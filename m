Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582365;
	b=gtKhxYDP/ujFz5kq4jtFxkuZpBvnm72K+yT1TKzmdZE7471/n88dqb6YPqOPDTqnhl8A
	 jjRkcdeOQPiByj5WtkLSV9AXF9usL99GP0Iogl1RQB+fomxadia+MNkJXcXIpgsq8nyyi
	 G6Fwb1/4xEAIuFv9yMrAUSATwUVBw4cpFUsEhqb86FdaY9Sf+zaBHIw5Q1CMhZ7G0ST9w
	 HnK2P6cErBWDO7fJYoXvsML7hdNdWV3B5/zBnVQjK72J+NWXB1oidJsuuUnDh3V8YjB7A
	 C/SID+tyBoCkfsKv3LxGpxPN2/ae9+FhJXxhK5CuKPxDMEu2dwfIv0PB3L5VxhjQidA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582365;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8U7sijvimKSZNuYE3loLXi5r56GmCyY3Pooeuco2u4E=;
	b=VCboNTVWomdIajUCgoRwH/Te+5q8DqW3h76CTTO3IWyVkGeQiH7ttXXAJL7l5sdyLDHd
	 GvyigQHcxO8GJEIVszw8QZGfUsnSgIeDybJ7gzVPd8/a3kgI+aRFNGJWg82waaOSrHnUQ
	 lfYltC/ROOMPo75O9TXqAPkDXmgN43XPCuKYOKcVg/JG0t2wr9jRstWDbQK4izFPNYWEo
	 P0Ei/YY3cZKu5W2vM66+19Rv6Kz1QdqXUAkWq0dVaccvhh1khw8U6VZTvZYpwbQxjElk4
	 xwv//bJgLnUmfj7GrmfipFa0pbhyUeEG7laqxDo1No4bZHPTo4mZtbhqRWwAsU2JqhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AQoYqcaL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gzbPGc0+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B37B606A331
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 08:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B37B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AQoYqcaL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gzbPGc0+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pwt22852140
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 08:26:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8U7sijvimKSZNuYE3loLXi5r
	56GmCyY3Pooeuco2u4E=; b=AQoYqcaLsiYLuS1wXSQ7Q39Gfzpe/3x2ULEJpsqh
	GzVOxBWs09OBKVlY+SGptEhFFvdIsG7qjdDVvx5sM0qit6pDD+LIvK71nMcGS2/9
	qz42v2oEZCsjM3CgdGmYcRZhiorGjdDQ0Cnga++VOVSHn2WmyL10rBjw19ZqhD38
	Wv9qZz+MXfkbl5FWFc5F1db5fZa4/31uB/skFFmJwX1XbztdX4lMAcBPEJhqoFFf
	bzYE8Nr6PahBzAwve+lmnTxVoBD/bqNhSilzoRVJbs2oaUTMbvgpnjjGsoeSo0Iw
	Qcf71BmDTJYQlQ+0wFBbspLoPOQf3B2VMd8Sl7ACRriiLA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8g04-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 08:26:04 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-934963b2bc0so365508385a.3
        for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 00:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582364; x=1798187164; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8U7sijvimKSZNuYE3loLXi5r56GmCyY3Pooeuco2u4E=;
        b=gzbPGc0+J+yeCWYW0yZ5VnZykicmj6KkrHaoDAc7k0lvi+tpRVI3RIDzr4dauGOQbW
         EXTqGkFJoSrm23rs2Esq2UEOdaiA7BlByOuGp4cWcKE1GIeNhbbJ6BhRhCiwTP2C4Wol
         keYlJZ8qgXEEw1AtFH4ChYjfOKNebeZSTr4utZKh6EyQ0scRM/OmcjYaw2uLzV96lFDV
         EuEGz2/67Mv0VzUG5l8Kbv67lYPcPHf1pWCzNdfk/qp9F8OUxowFYvW9M+CcqrYRpeTq
         Bhx+Exnj0AnLap+HW6SdRkqTx25//cmijCxy1SDYv2vlj5SLgicWSOLz/AGozKRLNkU/
         g0fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582364; x=1798187164;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8U7sijvimKSZNuYE3loLXi5r56GmCyY3Pooeuco2u4E=;
        b=eACpuV32E0eS4Au4F8ZS7U/7XrvIh256ZxE25JPNXZPIIDvX/Xv4hHmtGtBL+W8Sub
         DvjPqXYVBqheVhhYvd2ZxVZGEbp5/litHm7+atW+XmfqDnv4Aji/aGUYzGuQPvLfpJfC
         kAQg0pfIxNaHpc7IGC35t172DHhYidoSqAAdWKuxb9IfLYeodhni9X/gb9W+o+2q7i4l
         ALZ5YS2BTOzvkLmbtQ4yTWVMmVaQIIlQWnxTW3S3YW00rZTDZnJvwvE+r+MoFoacNhtT
         Au5i4TdfwGhoTQafOj+Jva63cCynHmG0TQSjxmLltmWwGyNq614wHNVAhGmBJE3BkaD/
         KlUg==
X-Forwarded-Encrypted: i=1; AL+hErGTG59f0Lv8vCUn+7GT8H47sCJbl/XkmnWguNv9alBTnCf4CvSpYes6xOtUQlj//TErTDYNAA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEkbjEu9yD1avtv1s1P5TmEBqz2B0Fu3qTh0ZulUGXnqWOzi+00
	JNg1X2TivsXAmZ8vIK7trXzmGFGwErynPyAFmDVPOleLqRc76PuJGCKVWnWSVIFTelAXof0Y6f7
	2pXvWCNJYsX/LmS7PLc/rnxV4+BGAZfNAF5jxLQXKcuu3Ivgo4ebxRmm0bg==
X-Gm-Gg: AZFdTZf59xzXw+oA/iUKBw31pWG7j6sd32Qr3FDWc+q3DXapj/btpKlTfovqLeqaQ6Y
	zVSAHr/qWFNhxjWKxKyNmj3NmddnE3pBXxI1ZQ4N3dxjAl8JOdJ6TKVedDrmmEXyT0AOJIo/FJo
	UA3lLvojibPq0HA4EmXEo/KISV0gZC7ZdJy3+JukZ3hFu8n04/QbOjRZ4xLB4CcptoLcUfIeKGp
	v/R6aOK+8emwmrTi5FH8KQhAMq9WXkhxv/JLJ9BjFuE0LbNM+ahdzHMUgFIsG2VvlaAUSxe1Fg5
	idrfn5gxABRzIQ4DX4TlEJWblVVmuOTkmo2s4423TbWdr0rJ9RheO3uLnI3pvhnSYxzB3DiyLEH
	0jYzen/ijXHtdhU9lDbTgMzUdXqc3mJaat5pE+ntqEgYyEUTsEpdGYA8CuiApevEVbxQTf9irGN
	w=
X-Received: by 2002:a05:620a:a214:b0:949:b8b0:1b11 with SMTP id af79cd13be357-94f126ca18fmr751402485a.44.1797582363503;
        Fri, 18 Dec 2026 00:26:03 -0800 (PST)
X-Received: by 2002:a05:620a:a214:b0:949:b8b0:1b11 with SMTP id af79cd13be357-94f126ca18fmr751398985a.44.1797582362816;
        Fri, 18 Dec 2026 00:26:02 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1df6sm8976396f8f.56.2026.12.18.00.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:26:02 -0800 (PST)
Date: Fri, 18 Dec 2026 10:26:00 +0200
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
Subject: Re: [PATCH v2 1/5] iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
 SDM845 and SM8150
Message-ID: <2bheqahdj6libs43vgdbh5jiwn2hxjhbaggytceaahr7ujforx@ugvsinyphbov>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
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
In-Reply-To: <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
X-Proofpoint-GUID: wdsmFM6l4exZSZBCTkc12O7vTdsu8Y2q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXzR3kVQJe0PVp
 erV+m35R+l8xi3aj5L57spenMIt+x9eH3CAXeaH6i0xWfLDDNn+5uPg9Sr/7ee6okBBca4wqtuJ
 YS9a5rqc529nPMvf6Ql6YUHaA657iP0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXxi4FUkNR0fUF
 MC1FWwHiaA+wEmkFBVh5XQKG4VA0FegVQuCiTuwrh0EwTUvj0Z0Kdvj9pDjj7rgXrVOQvbl0av3
 MKvFu1ApybL3wf8sru8I018rRrUyt2Mu3Sjvp7CzyDRvShFnmqIvzEsAhEx1A8KuqbNo/hOvrIT
 nozU7zaNOh5jjjlKxyTmxD2yEurQFDFmPZ8xWarlyQhGak/rCSCMGCbsHfhK1xtzpqc3p9Df9Dz
 lhZwfOR23SDHJXRfnlnuaQISrKF8F0yGz/mBdG0oDrO/ydtZAL7/rXy1dXQhTFZ/xrr4neXXnNu
 BOyDIIkYbShYxalcRkFziPsjBw4MOuFHyJzH3X3/2+g7NUQsY3rqNCLRrqyRTfHEjIBcNRbH049
 q2V+KTZFFQZbPAmp4g3YngcDKU79Yi7mNZSA4ohw1JYOOWjBLUdojUcaBTnBy1twJuEejN9HBF7
 ARlpwK7g/hUd/PYo6RA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b24ee1c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=ziSroituFVS_UdLWyC0A:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: wdsmFM6l4exZSZBCTkc12O7vTdsu8Y2q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

On 26-12-17 21:45:29, Dmitry Baryshkov wrote:
> On SDM845 and SM8150 the SLPI picks the SMMU stream of a fastrpc session
> from address bits 32-33, like the other DSPs, but unlike them it doesn't
> strip those bits from the address it emits. The fastrpc driver maps the
> session buffers below 4G and hands them to the DSP with the session ID
> in bits 32 and up, so the SMMU looks them up at an address that has no
> mapping, and every access from a translated SLPI session faults.
> 
> Give the domains of those streams an IOVA offset matching the bits the
> SLPI leaves in place, and apply it whenever the page tables are used.
> The DMA API keeps allocating ordinary IOVAs, while the mappings land at
> the addresses the SLPI actually emits.
> 
> SC8180X uses the SM8150 SLPI streams but strips the bits, so it keeps
> the plain SMMU-500 data.
> 
> Fixes: 81729330a70a ("arm64: dts: qcom: sm8150: Add fastrpc nodes")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
