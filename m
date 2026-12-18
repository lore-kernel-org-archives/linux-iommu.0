Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582569;
	b=LDHJXeRjsplybRaLWDq60NHgVRaduTL4Qq7GLp0GtV2jyNs5MHeczr8cWnAGC/x4PsJM
	 TtBpPtSuhqq7fneEWXMteUKOTIMO1ftzlPI5f45rfk3cBaqT6PHxcCb0P54kEUbEdE3N9
	 RG4DboxffiR/a9Fl3x3jHPiU8gVo5Zpzb1oxfudMCWc8LZjkvxCPrQpPl7YBw/6P0P8Q2
	 zizpUCyr4UPi8z99vJg8YSLX3gMAqR6xTC0usuKXWtsiq2QBkuZSLaKWQswh2T/uxRhFM
	 l7zf2EbfkzqU2+2pcBVTKibhsD9uLs0ZXmd8TaJ9t/f9n9rNHwhQF09Sl97dpsQwCaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582569;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6sKC3o5YN0n7LokdpqX+PmgkKHDlA/EVfMCDAySO32Y=;
	b=bMplyFX0vVwS3eGBqe9uIDc/V2UyfEHSLsS3+O1bra6W6xUIfuyRyEF4dr9yiPNu1idr
	 A7kR2mMN0uTZLpBGStWprevGv2tzETaUShgJyeXf5wPxskAjx2+GL03AwZikQioWraSd/
	 v+w7ieE+9SzECNH6tLSeTMk1qF08khopz0Pai1ct02nEkAfT6goukwvzQESTgmLsaFjpq
	 gNVfGHI9maikPjPegLe/gTV7ZAtYIJ94E5M2yd92HT9Z51w4WMmtiXnuLZhdpWh36XbjU
	 eLxEXmbdwg7cXMzd/woDrxjk6gPkUMVq9aL0RKDMvBB5FyMdcMxqi4ruzm+1h0cYyHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mjKC7cPL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlqTfYTQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0704606A684
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 08:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0704606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mjKC7cPL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlqTfYTQ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5Xm2852272
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 08:29:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=6sKC3o5YN0n7LokdpqX+Pmgk
	KHDlA/EVfMCDAySO32Y=; b=mjKC7cPLm+6jQy129Ewf+9beiRbzmN2qM4l4wQGC
	T4wVTVRi/2rdj51aNam096dy9O60IJ0YiYjyPnHtxRzmP87aW2qHkppvEmoO/Rb/
	68fQxiV/mVY8zYbfvxKr5kbiJDQ6G1ZYp+eLZQ9BDch7iberpbzUny8WlqV6QaUz
	Y7NXG1ZUkPBRw4kQA0ZKHjFiVoI1k1WzSxnXo2iI6V5M9Ade+KWT2sRryYZ4FWOt
	KpLGvLyFUpfEamW0+y+vY3+zm18WijE1hEPiVIu0Zly+r4t/w2cj8whOdd27Fhcp
	GC/eNVNpPBqoZ2AfoJ36evnPATy1PfCJgwxf7t537WhWpA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8gbe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 08:29:26 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9211d51dd37so41275946d6.3
        for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 00:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582566; x=1798187366; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6sKC3o5YN0n7LokdpqX+PmgkKHDlA/EVfMCDAySO32Y=;
        b=UlqTfYTQt6C+URCickYTulcD6vGqCsBNx84DpAWlK/qXKcGy1fNXvjL1DLGUPsSBVC
         id/fIywqwcvbunkXwtzxIGHHUNw3ybvE7L7sze+Ffwz3HM2aqDkH2KELrPzTmydEPHis
         7UMQYYGseB8yKsIXUPfmmCLL7GegjuFph30xbHjzKI4Q+G+1mVUGrR2BGvo/BY3L63lU
         URHkqalas+nZstoRH1s17cXnUc1OruJKWaZY/xo9fEgtlWEBjzeKMwMlkjT5VOiFX1aq
         foId5n01i9BkNIJNXuzM7W9PehM5wPRzV1840xXYA4FeDcTPvT5uOMzvfdbbw49mJo4n
         LC5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582566; x=1798187366;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6sKC3o5YN0n7LokdpqX+PmgkKHDlA/EVfMCDAySO32Y=;
        b=Hk2ab4CnXmtfWKzLRRi0Ozv6YeLB66ArSdig5C0416NYUGUpKD0luBTqV9wQ3f9BTD
         QB8Cxc/jExMbrbAWLN4UO/Xc/lNdtaRkjmzfNg0T5d+PLu19cb8m4B87XUNPrWyo0lAA
         JkYca5Iy13npFpLXOReNOOWb/IgWZ6TBB17TXlYVKR1npxDJPaVUZR1p1+du1l+Jhlbz
         sok/U4l7a7bkO3c7FivWlERO8BNfj7HtML4dOeTY2qb2V/IWjjsHzy7fE/jxsYbJ+MkR
         Mh52UioOdQs5L43fpM5NrqfxtTuLLtREtix10aTwqpeXcTU7DA/P4MkUewJ14gWEcbb+
         WTMA==
X-Forwarded-Encrypted: i=1; AL+hErFiqBKofO5G9RRNTLqhnMyo3aTrujTuIhaDRjBHBGSAydwWdH7ZOwD1TPukbJh5o4aPq8lreg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGSL7UzkjyZ/TD6B2q7PjmEEO81gghku8JBaHyXBms1jXybj2Xb
	SL1X9q1YPhGqmViWqlomfQxrf6RLzU5kxqJVO4fGqVWNcMFlZNWvJ44+ZEK7EQMTMyrPFOhNU14
	7CDJBhGxua8/SlhrNWMiXHKCa2GTe4/tLHatsdH3urhjt/l6aEJ5bYoEIrQ==
X-Gm-Gg: AZFdTZdRNBn5YihfzK+8tRaFDGr9vzdlOzpM4QcUHmrwT/HDXYnp0iVmJWT7U/t8Anf
	wfrGashcxBClXFbEKFZu+2hBI0CsNVQbXhirUm04H+5C8heTgiRRyNOHWehI9IcoLCPXIyqokTt
	d00J3+Hch73SBL8t/Dl9iElOLFKpjjOwOSL7ZXYEHgDrIVG+LIgp0Op4U0CGYmWYUl23/Atmc85
	zgy88vrrwiziahqRwHR34J1UpluoJoY9nz/4VsBo21qYTBJkH3dJe8r1L0BGcEBUoSw7HjdIWQe
	Cm7hY17lrccRPVtyiR3j6HQrUpe8aFZG5SN54kKBrV30eKTKL9g1wmIyNTuijpS9g1eYb2YB614
	YvQiHtDJGA5BdxWi8xgBd7ZHS140WUHr/ZOmaaaYCH+JW2/mWDwy9agQbbphh8U2Sj7xKYwNjl+
	8=
X-Received: by 2002:a05:620a:4495:b0:94a:8bf:19b2 with SMTP id af79cd13be357-94f124d7b25mr929324885a.31.1797582565515;
        Fri, 18 Dec 2026 00:29:25 -0800 (PST)
X-Received: by 2002:a05:620a:4495:b0:94a:8bf:19b2 with SMTP id af79cd13be357-94f124d7b25mr929320285a.31.1797582564896;
        Fri, 18 Dec 2026 00:29:24 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm18322050f8f.33.2026.12.18.00.29.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:29:24 -0800 (PST)
Date: Fri, 18 Dec 2026 10:29:22 +0200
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
Subject: Re: [PATCH v2 2/5] arm64: dts: qcom: sdm845: Describe the SLPI
 fastrpc compute banks
Message-ID: <5bdvvpzuydclpre7uc3tz7cxygsbpwqpdrxlhtgusdlodvuaxd@u5fwp3pzxevu>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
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
In-Reply-To: <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
X-Proofpoint-GUID: XyBIZ13G-7-AHJ5QPzMQ83qg0N-sCpcw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXwCPSJHy3rurJ
 0PejQFOuraaHMWpxPssHw+onoN5clM8V8usRGMQFYwG0CdTzbvGtGZ7l7aO2ZGplD/vEXdCURpU
 YRaeYjKsXelvNVUmynocTOJzrf5BH7M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXz9HMaSKS5gXx
 c2Qv1cPLanPQxjnAphalbB3YR2wZ+nUEqc/tvutZnnSiraga81GClu61h6h850hG4k1rTFd8yjz
 ist63x7I1ktziE+Z2NrObTLHkOGRelftEr6fEl5dAj4y1AM7qCZVTpTUkqnQBDyp86wDbIpmEC9
 ngcYNatfW2EfhXCBVzISDXU7BRfzJ3Scn66CW3pDm8WKk6vGA/xK50H3zrtv5xnfSOaeOpv4KPo
 XXM3v5JFqPu4KjDU+aAxW1XIws4YlJPltvZ+OXEptzD1ARl5VWKmyA6qPG3X59ppyWJwYAkjt3F
 UvCYSw2dH/146DW+H2QiiyVpWQsltL9IN5626a15l0mDTj1xumUXr8L4s3uPkxHFfIHRrwheVxv
 TRDYd3ggUMv9+hF/a1X6VJM8e/bqPeMeYuszeCT5tpzDrL3IlIMD3sQ/vJe95uQPUegHkKfpoPC
 vT4gAhZDxxq37pIeKgA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b24eee6 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=iBGRMNwyvt7ilxkz2F0A:9 a=CjuIK1q_8ugA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: XyBIZ13G-7-AHJ5QPzMQ83qg0N-sCpcw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

On 26-12-17 21:45:30, Dmitry Baryshkov wrote:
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

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
