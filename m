Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906582;
	b=MVL/5EYZy01ucdILkBnZewhjdHpQkf+dCk2yCb+MGCzf5z84NTizhf2y6FiiMggLqHZq
	 N5fangu+i9TN9Cht9aulNXguZl76XVpdrkD7BJ3Ul8oxEMBjNWQe3FFcsLy4SZpgMtVDX
	 dN6dwpCJiPe8ChFYXn6sNrOt2ZPOAk4T5ybC+kRpZGa/nyz1ieopW+dDdNw6Vq0bpjWNx
	 3FQj/AI7cDoO/yTnp+W7CF7sD1L4lS1X/PlCIhSmzlIZqH0dlfOB2PoHvcbJ8whvwHKWH
	 juiW21G1dRZTdQoddPw8zcntjkzhcK1J/wii/Xo1guEuW6ju/EWthRA/2E9tkvqWASw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hWqBghDbk2+4QPb6cPZFRKbnxUxg2m9hERnvQBzsSM0=;
	b=de9JeehAeTx/A5IAkUN66qb076vntJdKsJMk7e5vE8nISLQ8EZtpd4N1sISDOAoP0MCy
	 4g0RyHOXHKnSi79DrzShHuK3j1dspsqIDca92A0zATai4hVTbrJwzZyBtSxMk0yCaAVuw
	 GYCEwsHn1R5epo+26DH2ThIo112/P/h2YQaHibV3WcHYaC9VeVVRDjk7shB9oF+ScLpG1
	 ZkMYxCLfbb98sIP0sbbuUkLPmEPu/K4t5GGHenAxi45/kioyadTf3ROxU+P71//l9lqQV
	 RG0hSgrvUi+DHDu7ZRGhAOkZ8ATh9G8IhdJZmn8mXIauHGj7OT3yttN7wl/wfKelhCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="RYYWWy/X";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NyGdBVJb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6809C606A683
	for <iommu@lists.linux.dev>; Sat,  2 Jan 2027 16:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6809C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RYYWWy/X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NyGdBVJb
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 702FQKpX991826
	for <iommu@lists.linux.dev>; Sat, 2 Jan 2027 16:16:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=hWqBghDbk2+4QPb6cPZFRKbnxUxg2m9hERnvQBzsSM0=; b=RY
	YWWy/Xstkk+oEbSo9vg6ho/MfaLUi8topl5bqR96Qwhu5xA23N/2EguUf/+CjdYX
	MCLi5zdDvnoxAUwRAG6HtVLx/VwIL9kcQ3QsjdOIk0jcuEq4QwABTMmdHNIg/C3/
	hFw+1nuTlvjnRzevQdiZcgSic9T4g+M4fjKjXvhpwB2yp2Qkbugzxky+ugHL0cOg
	KdkExhJL3lkWIcfVmeYVYHibo25im6UTCB8g+upO8nUpdxeYni9Hgm9fPaNaQXGh
	acGcJwkw+RzVeRNCViyaOPQBBQP7M7y9ctR8YfV5ZQt3VI98FLJ2lDk4NS9tdnrj
	D587TS19Epa7EXluWYfA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxt0f10ad-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sat, 02 Jan 2027 16:16:21 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b8e4531c29so137509527b3.0
        for <iommu@lists.linux.dev>; Sat, 02 Jan 2027 08:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798906580; x=1799511380; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hWqBghDbk2+4QPb6cPZFRKbnxUxg2m9hERnvQBzsSM0=;
        b=NyGdBVJbtPXp4304p0pghUv5xBpNoLHC15UQysrC0o3hgEGYd1009XuQzOwVtMbEBN
         /x6OWoF2j2qLnZsqbgrDnHZ+HE641u+fqZmzoFO//q1sjy/IZUK7+UKJy43DvzI3jHRi
         RAEZN2xZ1n4FIvi1bIxlFWVmltX33RKf3rH3ny3BJC6S7mpttfvhEW6pGMyu2mxwxIOQ
         oBRKDlLpVeoVl/1e2irgsUAVFI7ffa+ryT25/bHDlD1pQ50h7+6Q/XsGWn/rbgpTr+sA
         l6E5bJUYBGX7NDRB6p+qEabB36H4LF/5FfIQ/cvVHbpzLdSODq0ChXXkCbixsEcLxbsa
         BcAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798906580; x=1799511380;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hWqBghDbk2+4QPb6cPZFRKbnxUxg2m9hERnvQBzsSM0=;
        b=N4ZiNx6EW48fem7Kp3AsdVhoVCT98MZvKBfUeJw3QwNdgpsIN+30OZAOrIuC+nRuwf
         MW+0sHpjzxzRKUSP6xosqBoFUk1oYY0NlhLfu5fKNPzMHmEMRTl588GV/psWOSQb00jY
         VVLGRi7LAOf4vdzVk4V5XtpE6vWk03jb7usuiL+SCyL4sPu6qgH7g1Pt+qfz8h/DhVmm
         vxz+N9xoEbzOr9C8xqj5D4oO5uqFeb/Adz2C2GnMGvZ8JKe6R3XCdI2oJF2eLEAOI+Ik
         RHxl7G0kZ/bbK0IMP1OhLplqGqal7hTdYyp/uQ1j+m3aKCW0cjOjB6wiXqeMnBioFtjd
         wiMA==
X-Forwarded-Encrypted: i=1; AL+hErGsk+v73dFoUu/g/aeST+ctspWRBS61Vr3XBoJ5ImEKMpXXLimFN6bxWiP306M14Th0PrA7og==@lists.linux.dev
X-Gm-Message-State: AB4q+uF0XuzNz5iDycQeoFGpzS2KrHYqPF0hyhx25lBwJYIvKrQqqliJ
	gx8K5mMpqq4e515kpOj2iJv9ODJXCvk6aSf/belQvSFmzvUBzdxAAjgfdd36galuvwLu6kBunkn
	kxzAgPqfKcp+vB+6D7TFTQdbvmeGRYuymRNNEiQcLvEmhGFqrjLJ8/5UHkA==
X-Gm-Gg: AZFdTZeANT7pKybbcKoq5UHcM4I4bBoDnnhETEZpXdDc/94zEE3AcYexqwxzqN73srd
	DVd+97vwvS8cM49SxzZhmvi9dtBuwFwFirfOuiYKHxAHMTdpkQ3JXwMon9Hf5UK0XzOfZk3BjS2
	kik50OhgP9chMRaeDPr1owP6ujGYduI+U1D8RzhbV7sap6h00ap/+TlpwJv72hqQDGsEY1g8FUB
	SCD19pg5RtbP5XO14Zt6NV4CluysEgiPP0L9xBmviJeIiFdpDy40LV6z0Ngf4+xjgnECEU6MQqG
	Cm0691gjzgifhtv/IwrcFPR5XY/ycUFy75UBTYZbJEY5UMlJVzoNUghpLgyYz6R2DlrCryWvH+Q
	hmjTBoYb/hIpfRcEXVGA0lfz3iX1OUNu9sdXmHVy1kYdNjN550/Ve+7fVFGKi0BsfAbrdNErEE7
	rPuPklEA0XoBJY+PtX1hSPXa/t4h/ooVRw25jZ7FnJ51/0ULtby7FfwYYFtQ==
X-Received: by 2002:a05:690c:a594:b0:8b1:6740:6e7b with SMTP id 00721157ae682-8b919307c20mr70335527b3.27.1798906580298;
        Sat, 02 Jan 2027 08:16:20 -0800 (PST)
X-Received: by 2002:a05:690c:a594:b0:8b1:6740:6e7b with SMTP id 00721157ae682-8b919307c20mr70335407b3.27.1798906579716;
        Sat, 02 Jan 2027 08:16:19 -0800 (PST)
Received: from [100.117.202.52] (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ed0864sm188209387b3.26.2027.01.02.08.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:16:18 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] iommu/arm-smmu-qcom: apply the TLBIVAL workaround on Seca
In-Reply-To: <20261217-seca-tlbival-v1-1-9400c86cda15@oss.qualcomm.com>
References: <20261217-seca-tlbival-v1-1-9400c86cda15@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 11:16:12 -0500
Message-ID: <179890657281.1521463.10309148548301365217@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=fLOsTpae c=1 sm=1 tr=0 ts=6b3922d5 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=xgRM2_kAg71RLUzspwIA:9 a=MFSWADHSvvjO3QEy5MdX:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDA2NCBTYWx0ZWRfXzaJFbDBuXKm5
 3zJWcxn7YDc9M0m0ak2kRI3wrOCMMwNptD4LuByHN+M2gozz+UDYXvpWduH/KFA+I4f/HN/M7Os
 YfqsvdQsOOyh9obJ21ZlziSttaCsY+M=
X-Proofpoint-ORIG-GUID: xX0bux8zW0-OMom8Dyyb3vQuKcCjSzMm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDA2NCBTYWx0ZWRfXwmZIiatQCanO
 MqKqgE4P18pCejx3w0kwusR+p5/GDjzH1d3c50rfpeafzibhv1HfdX1otqh/ADiM0Ni6pLnAL4+
 ly/Z2ywYF7Yczk5p0PXNuuKmXfMfOIQwHgtLR9u0+CdSlpje4DsDkaPZqQfkwlgsYZyAB9MDkCZ
 wVfpmnH2VWKxZ16rKeZjlenr1y5DzXCxUFkYvWYnvyG82zn+7e3UBobCQch7hGHO1wF7tK5GHmN
 OTUkRmPKWnR3weTMEOiMKau+5v7OHcF7nYeIXWH6IvMdyi6n/7pdbfLnI2kQQT0HWCNUUk3lhC4
 ka7FgTETEd8LKliqD5O4Uhzf8mWhtXlhl24VVhxVPfprGv/xHbM7BVTe99rDJ2dpxBWWYoJ0QQk
 fQ3rURoHwAuDWDtS49CSctICUBr1kj+cDflSBaRX2JnDHuuswc2m2AmaHHJlBAu0DBoWa+dsx9r
 32X+loKgDButMyb/6jQ==
X-Proofpoint-GUID: xX0bux8zW0-OMom8Dyyb3vQuKcCjSzMm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701020064
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list

On Thu, Dec 17, 2026 at 04:38:35PM +0100, Bartosz Golaszewski wrote:

> The Seca SMMU-500 is the same r2p4 revision as the one on Nord, which
> needs the TLBIVAL granule workaround. Without it, unmapping a large
> buffer leaves stale TLB entries behind.

[...]

Tested on a Seca Ride SX with next-20261229 plus the Seca patches that are
still pending, with page poisoning enabled. Without this patch the ADSP
writes into memory fastrpc has already freed and the kernel crashes. With
it the FastRPC tests pass.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Seca Ride SX
