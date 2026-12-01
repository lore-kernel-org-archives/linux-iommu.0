Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124550;
	b=FeQY2r0axEs77MfJV0hb0167uLixcIV8bybtyxFthNgIGrU+2VLiNcocCxrDgcvFtT55
	 aUnIJKc4P7rt1noNQ1RhGlHCKbMXfPAW6Sg4FZ5jOKefZwE4AYAZKOiuotJCSSBaYbMh3
	 aet3OKvCugS4C/9Pe9gOYXNHXDVmFFk3an5c22i1wK1fqXZakrs996u0MM5UHTxJd7TEr
	 fT8OfoDRKxZH8nkqOUZdk6LsfyyS/eHHNp7ZnACIJDnqUBqHDoUI9berasZDkWnHTY2KT
	 LXdvLW232IkEOT6Pjj0Ar8OhVkJ/tudMNI4m2G8NoJrBkpix9jZLEabcklGZuuh+SAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Proofpoint-Reinject:
	 X-QCInternal:X-QCInternal:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eHrdQkcXd4SnRaP65wuGQ7ptZn4mcji8EiSWvwZ2Z/M=;
	b=bnCJE+YNphqg0Ymzox+/VF/rSsoNBu7Cdf1m5oCcGwtg7NcfpF3iuo16dfZOoJpACCfz
	 f+nDJlY6wBR+JMm+qwz2XDjjQQoPCteE9zznb25dQK4eaeFQGnORwgHdggq6XttQpCTHR
	 UUW4NSFJLcbPtvUrMsQBIEl7N2LEjLLc5mnJAepUG5PSLy3FAWVb4Oi+I950mG2n8HJGt
	 xQV4Q2V/DoelZ0A6WTH4+03zGJBLeFMH/oL8iYICNQE1ymHnXv4OvMcrY3OisbEy34mY+
	 rVIUF9kSUewt3JipL6e6GQaKZnr3aEO3UMLKG31qEQOaG5sJKmM+swhTFoPCTLHb65w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OEX5GcoT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF577606A31A;
	Tue,  1 Dec 2026 11:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF577606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OEX5GcoT
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQG9s827437;
	Tue, 1 Dec 2026 11:28:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=eHrdQkcXd4SnRaP65wuGQ7pt
	Zn4mcji8EiSWvwZ2Z/M=; b=OEX5GcoTD+MQv5Zdu6C2bxm76+RgXNBQXMVmgMpw
	ruQp9sLtluKLhzyMx/EtrseBmNhfVIP/JPRjcQn1qY4b1TJ65O/c5EmRZRLbvQYm
	zf3gQen9nhJTLFwveOHToVtV6/xh+hiKBO9ogktqZCtBcu+koR7WqA4BYhZPmIN/
	k2d3h9PfyJ43NPufIDZZaLvpxpodSNT4u3UmSoMqfoiL0FHu44MztDMNdHGaV/e1
	+A7/GVGLbsvLmIKXOLT7B9BaVQMDCF++FWcmbLDNfmD8Z/ed5fevAiLKYehdR4cO
	LyIAUBemu/v8leJFv3BpepDDidopOnL5UdeG7bv9kVI+7w==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts1s37-4
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 11:28:34 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1BGtRL065257;
	Tue, 1 Dec 2026 11:16:55 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-bibekkum-hyd.qualcomm.com [10.147.243.199])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B1BGsYZ065251
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 11:16:54 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4253010)
	id F0B3B5FF; Tue,  1 Dec 2026 16:46:53 +0530 (+0530)
Date: Tue, 1 Dec 2026 16:46:53 +0530
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH RESEND v4 19/20] arm64: dts: qcom: hawi: Add GEM_NOC
 interconnect for adreno SMMU
Message-ID: <20261201111653.s2pfjakcnmkwpslm@hu-bibekkum-hyd.qualcomm.com>
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-19-be30526391d9@oss.qualcomm.com>
 <6yjftfrc3e5xsxqpzpab53x745utqey7ivz3hws3l34qmlxdho@jbcmzbhdq4aj>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <6yjftfrc3e5xsxqpzpab53x745utqey7ivz3hws3l34qmlxdho@jbcmzbhdq4aj>
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfXwOmkk0fyWPuE
 QxGi//PyQ2lXzMu+IcMYNMyinHl2+WSGxczV0VBkfbtOGcFel9s30Hf0Ija0ZH+vkhegjkgm8bk
 nEYnH1/k2br6KTVXJyNAZwV5NfsxFz1HJYWZz9oAcsABd99WSBQ/m44EG/PxXHsDwjg3GosmMik
 Rqwb5TWI6eR+RWng+qDtXlM4HzgozOW8HMUtc9Bt1EDwkQyhMKc6rX80XWYBqRApBczSfvX8+NJ
 aBOQW0GUJ6IdOoihUqRJscqZ+Pz4ZVnYhrxNpMeg+HbEH1qLPty9lp2za/0fFFkzOepqVI3kPbI
 upZwR48+N8/lXskd7sxKhUI3FncbZAePVMbDgCtD9bOkzKwEX+72CkMkhXlPvSMwx2u2+ffghTY
 j+bit5sodmSJ/DaGLWbGSPSs3/6M9nUL5VI0FvB0VQTmXeWP4tqS7WfreXqlZJKH3SXA/k2bM24
 kaXY/YQYLuTbxfTU9fg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfX0/a3C/ntkuy9
 wFUACX9DUsEtI69RW9VutGp96Sadk4UCZbObZc/sn+kan/xnTHFBQS2+v/w8+JuozHWGYB3IPsm
 cvQeJX5L9rj+u3MsWSwS0WuhVYsZLEc=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0eaf62 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=y26n0vliR8c25vmWeE8A:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: kTDwbzM4fJ6FKWDxeHsxeDZG6RTAsIlR
X-Proofpoint-GUID: kTDwbzM4fJ6FKWDxeHsxeDZG6RTAsIlR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010045

On Nov 23, Abel Vesa wrote:
>On 26-11-20 19:11:50, Bibek Kumar Patro wrote:
>> On Hawi the Adreno SMMU GPU TCU is a separate hardware block with a
>> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
>> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
>> unvoted during sleep/wakeup transitions, causing intermittent SMMU
>> register access failures.
>>
>> Add the required interconnect to ensure reliable register access.
>>
>> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
>
>BTW, can you please check Eliza SoC as well?
>

Ah yes, I see Eliza also would be needing this interconnect field,
since it's MMU-500 variant. Should I make it a part of same series?

Thanks & regards,
Bibek

>Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
