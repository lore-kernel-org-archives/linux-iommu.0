Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636148;
	b=s1N3fqL0DqiyOvodWqAmIhNs1xphCt9AYqm6Fds8hqVPL2faEIBBZoXoyCA9tv697fi2
	 WnyiA5xyNOEmf3v6yGALajqqS+KAAjwVGJg7CsocsqcO17jzmrbmBRgk5InfXb7YqyMdx
	 vMU9Scm9xjQ7lZr436q1dpMLti3srJ89EjJyrR1Yuy4CTWJ6U2e6YRMb1vIRF3JiHzB+1
	 JNp9URM8oghqIZHPGOzVsNKAYp6xl+Ss9nDMPQQujXt70Fx8EwHKJmuPNwx3lk5p8bMSo
	 xydqAzwy3GAMyASMZXG4ZaAtkTxPuKDX+hEJToGrMh8RxxPpa4rAsq/DreqPbEDcXLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636148;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=;
	b=1MHoAPWYawYmOWKkKrg8i0wLE0reu9bvHpCwTykTeoNrlaLpj87H6afuOQAaKqLB2MVm
	 KilU4k3dEztsc7hiHOoHmDbA0P/TZHaDafrSX7soC9d4HfWurtMpeDFTbmNZK+zFiA2qf
	 4w5Mn0SdA4PB4b71DApb4pGvYEiGv3AxoSBrNPH5hkNh66R2YFNA5PY1GgOL3gKtFAgbf
	 kFTq1Bawf92Ehfm/DMlJRfdrnpV0gK9Bg8FDq3Oe//pZzXXDjwLaVVS6eJjRwP6Sa8Olz
	 Z3KIqHlGhEQKUQXvyHmke4waPIcpYInEnUrWVN/0wqJ9QVYdxLHo/P08/F7cHxXtqCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGXY5Cth;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oqtav0r6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4108606A321
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 09:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4108606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGXY5Cth;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oqtav0r6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jsUL1900633
	for <iommu@lists.linux.dev>; Mon, 7 Dec 2026 09:35:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=; b=YGXY5CthpeOazf/6
	OYwOk2AhbFwIREZYdj0eXPeY0z3ZEtd+bksl8Cjeg9F9uA5ij8bU1hlLjec4+X+I
	6YXLnEDFA+KgOclXlK5AXNPiU1D2IhKWwbTToDRrX6VGWXMGt+w0QyDknHPq6Nb2
	adYlTfRIiMHECf/JW2FpEK7b0Nfa2n7COzFwrVZSp3McAgZEXuNbLnmI26WWOf4s
	Fc8uEavnxRBhzZPC6ldTftUnkrr/o77chqpm4tAmgdcNAiMZJTM9NwrkSciBIT+u
	pJLbcjxAlHEaj4QhuyDn06jgMnBG+O6ntCbAYFe6nUjrHr7lW+1beVDM9K7aq4o+
	5qzPbw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0s2qc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 09:35:46 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cddf142187aso1837557a12.2
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 01:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636146; x=1797240946; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=;
        b=Oqtav0r666BNt3VLK7MILxBD69RsPl1iWFG8xuwGEdj25+fRypZoJZGLny/21I0NsG
         wgLkOgcGRDNkQUtUXeqLB2QLfoRmGAUylNNAE4xGtVORVFEFgNVPBxRTgWUZL0A83jCA
         QZ41gNPXC8E/530K57Tb4SwGl8n/hgVHG2qEqknMU1wJ/2hXX7fwPqbuZ00wJBxHDn0C
         tyqokeskwmMLgO8A3EQZsktDEk009szLP65879xAbrkrE/JsyB2T9YdI4uiP1Vz7Tegk
         KRk7F16WqSdzzgjDP6Ut+RHuN4proPf2iqZyi7PO0NCMucxXasJ07ZcF3R5dMdqpj2rM
         VEjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636146; x=1797240946;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=;
        b=zt1JY7LyV8jcfs2DYcew8YkrYts7EnC63sswACGPggOPKuTy5YBksJKXoUHZPe3ZqE
         qdhRyY3eBl1VKyoek5kfXZ5RSfp3YWrq59jKCX/B9vxlS8KF/I8YsXK1kibD+CWgGe2t
         AMj3sx9YrSFqQ9Pyl4pyWtELxE+za/w4Y6N3ADNS49KO6ssjEI4vMHtR1FvSrTUTEBq/
         LcGdjmVb1p7+8u0eUVP/cCFuCs0oQwMr42lEX0DXeqF2dtHshIhMQ/b7WC0PAWBn9q9G
         X3TK9t+0MLufwLSMKua4xf4vdpE6SHaFDmtAkOvfETj9KPXT4DLRKwcL3WM0DiWrSSBg
         1HEQ==
X-Forwarded-Encrypted: i=1; AL+hErEblPUgtpWINQdmR+e4cuLyr0X2ucorv/gdlfaw3P/tm4p1OOIggEBS7W3AulfO41GtY1IQgA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFW8gDQBcBoANXMhHa8YRMxL7McR61I2WXlNkq7CwL6lfYhaVBb
	dGzYsg1qdquUxjvd65guuqL9sZYasL77c/M3UlFTVviHe3oFnFDbGfxookU7P2qJZSUIXTAR6YN
	44JC0DeXDe1Si5hYett1zIvjNY/k/NhIS1hxU8SNG8VHehxIkth8KJXiFEA==
X-Gm-Gg: AZFdTZcWBawCl5ID9oMBirbWeuimwdtqZes+1eHthVJisy/LIGvb2jIZfwuTinLx6zn
	b3c1evu7TKwdjQQFi3modzCmte4XOcynOfeMVQ1fh75Lte3VfrI4f/zzLhn8cQSjRAGY4aLBpMt
	3FOEUciQt0szEzWBV/cjUneHCTQSPuEd3SjUVpcJ7bzGSZHLqbzQOSn2hunb1bIUGe8OYK+lm8L
	/FtM2RJPCvHtiLofZ6pmQf/C/PjzA/CGLyVp3M6NyWd2Ai4xoANVHiiK6+8tKeUTzxGM4GdT4TA
	CoFyfAApGal1znGb02QQ9mFOWk5VcIQeDav8YQtR4Iui7wes/EBw/Qf31YpwFsStINeWLohItc/
	DDUSxYvsgyjR9zmAB7VgvEV1Caza2EFIHzEITFwT8NwrJkESCCnnM2f0hEmV67mSI1dLM/2DuE3
	BoiQ==
X-Received: by 2002:a17:903:450b:b0:2f0:b7be:24ac with SMTP id d9443c01a7336-2f1ba0c83f6mr64137575ad.17.1796636146107;
        Mon, 07 Dec 2026 01:35:46 -0800 (PST)
X-Received: by 2002:a17:903:450b:b0:2f0:b7be:24ac with SMTP id d9443c01a7336-2f1ba0c83f6mr64137455ad.17.1796636145679;
        Mon, 07 Dec 2026 01:35:45 -0800 (PST)
Received: from [10.219.50.126] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963001sm44963435ad.62.2026.12.07.01.35.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:35:45 -0800 (PST)
Message-ID: <4ebf1954-75ae-48cb-b6c7-5320b1800558@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 15:04:38 +0530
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
Subject: Re: [PATCH v2 0/4] Fix Shikra q6apm DAI under KVM/EL2
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Joerg Roedel <joro@8bytes.org>, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
 <6b7f9e87-2929-4976-b77f-de9fb482409f@sirena.org.uk>
Content-Language: en-US
From: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
In-Reply-To: <6b7f9e87-2929-4976-b77f-de9fb482409f@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfXxABd+o3z+GAh
 paYVm+YB8gdSaBwwXOYts5sBOG/SNVypStzGrfjFcQtuo2ybhNShc5eCopboD/zB4ih1N4ajmx6
 X6ykQHhpMkLv+IwJ4Cb1ne53r4Hctq+K3rf2+unOT5fA7XCSmpXR0EbEgPtcmFEzEjGzaTH94Pg
 oRsChqeiW+sSF850iEWLu4uX+E9URqMveB3i0gmajKCx/pyf5yx3IR+IqAjQockjNryQcmCDuH0
 c0B8hV2yAJSaEJ5Z6yrTmXSjg/5MDKa4uCR5/IUJfOmUxplTPuHpExWlavOSNV3Jd2IWN1i9lsA
 UBoDkZ45Q+K4/a7S3kcNXlnFPxiUfwyLEsBG18G3eb6vYCdXFEbGKxo7VyUQa7woq0UNWLVRe/N
 aC5SnEZoO+943VgA6kMJNuD+CoaDy0xqqGTb5bmKsTYXSK1IEnYIhjMCsdDe0JW/3SD8/QprOMz
 px1D1DfEWycMYR9OM0A==
X-Proofpoint-ORIG-GUID: qnc2J-1u6LB80xhConxOtPqpmAw6qAIM
X-Proofpoint-GUID: qnc2J-1u6LB80xhConxOtPqpmAw6qAIM
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b167df2 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=V1-wt2J2GonCyJzUp-8A:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX2pHOlzPt5iQ3
 RqK8/1L8aP6yofVcuD/QbJG3915FTji8jWH6zVxnABvtiZ76jvEp2sPbNAc6ABIrl4Nk2w7GOk9
 /AyW36U8SF16Euhr9dnTKugLkPz7shE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070028



On 02/12/2026 16:04, Mark Brown wrote:
> On Wed, Dec 02, 2026 at 01:25:08PM +0530, Mohit Sharma wrote:
>> Shikra's q6apm DAI is hosted on the modem DSP. In the hypervisor
>> configuration its shared memory is assigned directly, but when Linux runs
>> at EL2 it owns the apps SMMU and the audio stream must be described and
>> mapped there. Using the normal translating domain causes context faults
>> because the firmware consumes SID-tagged physical addresses.
> 
> You already sent a v2, if there are changes you need to send a v3.

Thanks for pointing this out Mark. I had already sent the v2 series 
before as a reply within the original v1 thread. The series linked below 
is the same and does not have any changes compared to that earlier 
submission.

I sent it here only to correct the threading and post the v2 series as a 
standalone thread. Apologies for the confusion.

Thanks,
Mohit

