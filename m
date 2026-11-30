Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028671;
	b=3i1RXsAtuE/kqZSK8nJY8tUcyp/EiudhskaLy0kzw2uhrezlK3a3RHty8Ayx1pS/M7Pb
	 utSpRfijQSC0LOnwp/XNZl6vMpAuWX0M4w0UPQskhXYRPkL1fEDsLHxSYXSUxiSWypYxv
	 MijDzMFf/VtFqaAbWGgqNY5eERVnBiX+xnlzUaJL6jHOeMfA92VKdAiO/FfES7qMSBAN1
	 LIy0ZTRniUAOK8ew9C+2pZB02FsGOeLqzoDPjQKufC1N6csIQ2Auwoa6Q4PlCUcQaVDi6
	 mj4tmcGvxNKP7xTGY8JDBwN3B5tqgDnuzL9IuaDcGR6TX04Frbv4LoVsurZsems5BRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MqiXHIod0YjHOWEQC6Gk7pwbj4m5L43toYWRlgzHyeQ=;
	b=VDgbfRfTsWtsLfXVYgKHPgrSyCzPYCKQo/hcbPM8PoNJAvoRuoIuctiscNs9f5IHHHsX
	 UBrDondc4h4DuIoUAUsWCbuuJDbPEFEjYzVSPRKK3syD5x+SiiWu2LdrHYDLq7/ZNtu82
	 rpgORxM/5RMmdQC0QSoC4vpbxfOfp5qHehO4yzasaIN+5mU20l96l94PvY4MtVflEcsNn
	 DrfURj77dIrZfshE9MbFPGZbOhDcEuxqxH2C0U6BVnaWHmmCSTkb+AYik+EcjSBF3goXs
	 /Mr8yfUnc0CnMyy72tHBYc7XU9V15I9ubCgO1Uz7YwiEc73wTBOijOGr55kdqDE2/ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HZTCgfHk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DDyL3gI6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B40606A31C
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 08:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44B40606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HZTCgfHk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DDyL3gI6
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7De2x265122
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 08:51:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MqiXHIod0YjHOWEQC6Gk7pwbj4m5L43toYWRlgzHyeQ=; b=HZTCgfHksmZq0eZo
	kvdQ14okioqGwyJE1T1zzE5pW5W5VjQKdS6SAxhNd6nC01Yz5750NEV9qzuOc7Xl
	C2pS1kG7gFMUus5bngFPHRdTQ1azyHB7+XjfXb/vchdB5ZkSeAky3fqZ5MEwzxpi
	z1BQjMKOxfkwaHU7dJt+xLaMZRMOTKR1+ZbKzVFjupDIaSNC6n7GPRQxzswDZeao
	lPxpTHqBZK5IVasAYyeis5Bad6xTIOZj4ZMuIjJwd70+Am1U10M9BXDDyrOjIK42
	UQMtA0XfrUrl8fJtSDM3Q52FmK8ljoRNz7STp5d1fX0+SJFu2TaNupzT2cwyWjqB
	gKnKLg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgc7p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 08:51:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93edac5877bso130467185a.1
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 00:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028669; x=1796633469; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MqiXHIod0YjHOWEQC6Gk7pwbj4m5L43toYWRlgzHyeQ=;
        b=DDyL3gI6NQolMQLIlY1RskC1S1OaII056xp0eR0OFWfrTPV9OBn7FSTEpnZhEgWLiB
         VnFNXjAz2jPPO+VLLSMXpD7VlhWi7SxHY8aYNmugPMJLjmUJZzGnD7kO1UeJCqFh+Lwx
         ZvRlZ6pvPMbYbMoSIgnhD3aGBRPgLdWqeL0rWNBFhhCNyy2Usr4t/8yKqLM5AU/aYrX+
         nQ0ZUIQPmZCqNEE1ggo93EETeSJVtj+Foxyi3ftG1hoEJdf6elEmiDWWJKZwSxP/UG0r
         pOWjktZ1fOMejPAYnfpjouOgTPuT5x9PVShYTCIWFNJngRShjwYvYEIbTntLv92+L1Yl
         UkwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028669; x=1796633469;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MqiXHIod0YjHOWEQC6Gk7pwbj4m5L43toYWRlgzHyeQ=;
        b=cs11H3Q1Jrb52S0Imut0WZ0aKEd9Mpq5NTJspllbU6SGG2czotQQYO7NEm01TuUk9j
         pSIu9HroJx5maAZ1LMYVh6N1B/IHOoR6Ba/WWvNhfSPfZcAFWhSra67qZmOJYTVVzRIS
         k8NtgTUgCflyIEjmlN5ozoasH+k7cERje9ZPKxHw4pmjEdzSStXoEI3R4g3Na09pmsjZ
         5nH6sVRAfchyo4fg8a8HLsAeV2D3rrlOWDgJs1ZlR9/exKiKVRsEPCr+i2YR5carYp7D
         z3mwYlzPSX/3059rkTDS3Ck0Wq9F8RLdP8UiGvhN1aMvBvx9WZ8pCEiuBlXh0ey2xMmJ
         wpog==
X-Gm-Message-State: APuU4Z9Tz6IPJKDVfU/I3dOpjhJxafFDJVndY/mHWjUchVU2nFRMOJfs
	e7GL0xrEj8o3mMOZBBGqJX/V2YNzn64lUoZAkD0zImpINxAJs3di5l1VjEFB+t9kJ7lZ/GAC6gq
	/JMpWkzHnP+0fVNWYvMYBh1NB6DmJJ8M+sB1k+81paRfp7RrFT3c6k1YZ1A==
X-Gm-Gg: AZFdTZeFO5ny8q+ITHH5q6rHoOD4xIkbMHcVfPcyXRmOUgc2QTn60/C3BQ3iKrHFnsr
	ZVShrQ61y4nW7gOJllzYlVjwsllx3lqcGlydayLjVecVpd8l2IwJ54nCZxz4dZHboHvHkERr6Nj
	u2nHxFnqUY+isoCN4zfeNLesY/XLk7k0atR0KcxRwZxiULF4XFdPNvMHbChrKxtlHGOH0YxroOu
	Eeo/8lw+Ofgf+Au3EL+JBabLZD0ePQuS+KwGjH0ZNS3nTR3WltLy10cXC7XhphKUpsfCZ2KNBTe
	gjt0IyEm+85YRaeHwyrIrO6a+OFb9QddN02XlQ5xuf/mttwgdc5skxVjgoI9nAo5LqEZHAPYyvx
	bw+FJSUYOgacFjKVBnf0Vtjc4SCGZwHo4h78z9yoiKIFuHzgeKg304To+1L0ByMqsP0WvSpk=
X-Received: by 2002:a05:620a:a801:b0:949:a385:d30e with SMTP id af79cd13be357-949baa12795mr5926868285a.4.1796028669416;
        Mon, 30 Nov 2026 00:51:09 -0800 (PST)
X-Received: by 2002:a05:620a:a801:b0:949:a385:d30e with SMTP id af79cd13be357-949baa12795mr5926865785a.4.1796028669040;
        Mon, 30 Nov 2026 00:51:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea28f4sm1169902766b.33.2026.11.30.00.51.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:51:08 -0800 (PST)
Message-ID: <43ec8435-8448-428c-8777-e567efdc76ed@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:51:06 +0100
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
Subject: Re: [PATCH v2] iommu/arm-smmu-qcom: Add SM8350 MDSS compatible
To: me@fromdisposition.org, Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org
References: <20261127-arm-smmu-qcom-sm8350-mdss-v2-1-dad015f87aa2@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-smmu-qcom-sm8350-mdss-v2-1-dad015f87aa2@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX6vRCs0nQxOU4
 siHYfrXfstd8SBzvMuzmqP3XxwAbcw/OyiboAmlF9rb4hGAUOIUa5LS73aCTtORIqIBZeZ/e2NE
 0PWLDLDgU2YkfrX2okPGUMVl4433Rke2yzc+zKRMlQzo5oOf7J5DAtUhwX748oqHS5U/JhZG2Be
 t1yNZ1gK/RKpw/ngDXaRhCoGt4ozGHumaV+TJYd2NaMKcCZqI8ZerH1QNVi/YM4UgbNj/GpG+TX
 TTKPrkiXBlhxmcarY1Bdt2OWR8K+q+uvnyCfytU1mH1QdvpJY07rAFGhkg3xraHwviUVey2/yVQ
 T9KZUx5Bz2q/L00tInj7Rmc29QkRhc5DITQdvhjfQnJ/caGQjqYbIKh7O0NG8HO/yprfwW/YCF0
 D6KJjgwAEZLSdUNPAYxfBm/ZvKvpTbi4TJUJwlupL2oY3BuuR5FkR1h9eNyeFujSIIAzWT8Juqu
 PBTiM9Yzqs/07WawTKA==
X-Proofpoint-ORIG-GUID: sKyuYewhJaVU5EnG5IIWVULPeEDClndB
X-Proofpoint-GUID: sKyuYewhJaVU5EnG5IIWVULPeEDClndB
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d38fe cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=Tt5JBQAfAAAA:8 a=EUspDBNiAAAA:8 a=pJV59muVliDsSGaGYQYA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX1VEyjDm4i7NT
 QPZeY1ZNdQ+uY29CkmBhFRmpdsIjDQyogmPPr7EI6HHyalDFS6xlSvnAVumRdAiy9mnGTKvCdjJ
 R0eg7BqKnS1oUEH3kpSAo53E1SyKdjk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300035

On 11/27/26 4:09 PM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> SM8150, SM8250 and SM8450 MDSS are in the list of identity clients;
> SM8350 looks to have been missed.
> 
> Without it, the framebuffer left by the bootloader takes unhandled
> context faults (SID 0xc20) as soon as arm-smmu probes, and the panel
> shows no picture.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
