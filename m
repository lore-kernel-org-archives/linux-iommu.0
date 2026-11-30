Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032180;
	b=4nGziWFwipLra6UZAdBDAGDgboEs8dDYtjg/QS11H7DRhaYf0dnpnWyibcFJVQOhiDxI
	 GGcNq2kDlUqJ4Dbn9l9G6fK6vM8O+5Tj8eKUMypNCw89lE+Gb+Qqhar2y7YIGPnoV79+l
	 55RGSDbciNhwRYuDUa8ZwucnRj4+NLRJ5K9ds4UjQugMIuCKeD4xdKWA2Bj5RJPLQNLkL
	 Tlt5fWkcfEM/r5FhWc5p2beNdq2dVZE3sPVS+oi69eKMVhnyhMSHd7hlER4NDt1lTLCp2
	 FlTp16Ohj1851nzb2z/mc8d9N/gMveLbikjUbnd9GcsAwg5kSzmvJpXmBCGspnd6AIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=;
	b=4bwkix9Z8w66HL+7ul5i3Gr4SuX1QnbXnpqxw7zDDziTimXh7kaHWGaZq2FSOTjiCT0N
	 Az125wmVX6e/F21p4fvoW1Haii4kmX7wO7BKC0aDQcIMaj05EAQhbWnNB4ANXLpxyuCji
	 QTb12nF6U1PZGml2Fwmvy+9qX/5/6734Irl0koiV/KxI+E6Qaqz5L/y0nzfzg61fUYz0U
	 kmTIyPja7b5hgal08XdrkO/8ubOvwz3CN+FG7ViTKYQAxjl3Od9zDNOVFVyNSouc8HA6f
	 GXvBf3qHIuwzOVmQIxzYpti+JyDRMIZX7Mrs8DLhQrPSqQOlSCP0pJcxW2dYy4bCRIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dgjFil+0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OWfTVpGb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF42606A33F
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF42606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dgjFil+0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OWfTVpGb
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V6BO1866239
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=; b=dgjFil+05vMTqy3j
	8PLcGOHhmmYdlNwC6VusTIDdmdAG8qDxuA3Kh9fIs+E1RCA+/1qrrBQIie2MRZ2s
	E+xRC42wiE95NW+9p8UYnXTv4lB/gjOEcS62hFcJ8g7gDWl8AuGq3FQjBIn7pdfk
	hZ/9jvUDImM6Y++KnlpVVtskziEifIh7dpaZNePQG93Ok7p/o6zdmNGU5tEt2pCe
	I95PTuBs2+GJTaT5UyqWuvL3FVbxnbcsrejeXFs2py1JruGNdeWLryrJdyKQceKE
	4BW8U2DFCQ1WnfSUiSZn1MUB2EktzpCcEvgcd3KW3RhQynZ/zHIt4G8ooaK6F18G
	VlH95A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7dq93-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:34 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-550b1b21674so23006561cf.1
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032174; x=1796636974; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=;
        b=OWfTVpGbZFT/tNxj4z+EyziLDjpgufCmH4OJa857Cz9pKtGy0IqZucZemdAEFEcMc+
         BpkHaiVT1iD1IWPcGJZnEnMX2ecdEKzTJBd1HYVTiGLn9WRLFQGjHW6bdD2TWN/8EiUC
         g/e9Z1wSFMj6iXEUaVoT/UTyBogt7vr/XZDCs81HgWOCEFVwl3nrA//P5cH6Xn0blCch
         uUqrLi8+r1Ayg2UxAYQcATQ2e83h97YyNKRN5bxhg1FYMfePFXCiDVEc7XG9bYSgaLp5
         VioIUetsyPdm8Ddi0IxPzM80NOOrylsp2kx9vsqxBQpa4fOU1YVEhoL9OLfZCNbMQqRA
         8UoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032174; x=1796636974;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=;
        b=uikse3dU7tLK7q2BYgGTys4PzJtJ1MPP8xKgh92QL2460mTsYTlNIJ933KBDfh3IGe
         C5qpb9GgGVunz4TUprJ4XzAC4o7+kSKoJYJoQzaaWuU/p+d9wT+huVHdyIPZzj4qjqkC
         HCttogP9Zf9wBHKD5TnS8Snfe5mfbrFfqk2zRcheRm9HORtwXHP2/Bzj6K+lsULuGZRS
         6MPRBhui9BSB3YtwI+WlzyWMYyORcxv/iUUk8L08FGq9EmNvG/JlJmJsyoGZKUFf8yuO
         8cSGvCtx4+b6Gd96mNzJjzJJ8kmISbJrLp5Ze7oWui6vXpRutjW2156bqtla5/aJVrpa
         cy8w==
X-Forwarded-Encrypted: i=1; AL+hErFqbzON1/Jaet0vs5gzWJzlYM98nGeVE9j9PCPf0CNsPJeoOYP/dmXQezdp+SGxsztyzcO5wA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8XoiaY/c2toNqRW1AesMNwBeYC+NA1DPl8laXFaF9g67bQMh8z
	qU+OmQHj0mCSUSCwVBKydXznhE5Og7lGXc9jXMTHqDuir1JUX3y3J/sAvcQt2hKsL4RMDskZWCd
	WzcZ9dlsvjd5EdUk+Ma9wTyMVM4R/LmfpshSoXJ6HHCRf55T7lTQbd28BC8cqicKRvw==
X-Gm-Gg: AZFdTZdJmt/kgaj8IgPjyevyyIuE7S5Dp2vFsDiwXk5hkbDMUYlLg792ff4+bgWBsqK
	AQYIg3Yn0Mx6MXM3WjG3lFwcrvsXREA7V8WB9g4Becbi1RqvZBp3ig7cpnfHOMLANOIdJSSNznd
	0LRiNj/vz3YC6cbOykdh9Bg2G5bqPdE1lw8Z1wosGphl+MyNIprwKBH5J+DrtX1jDCnrbiP5H7c
	dvbDujgqFG58gJHopuqrSg20J/ctXnnHFP4HOxRf7GYdbDUSPz/8c2M5/EbBjyYsP2brcgwN2mV
	kVZdUvppCCfpphm1mwQLG4TJwbMKkzAzupz9QEsuQfk81szfdOCWRs0tt61y/HTLnwNw1ok6lU1
	xAJalqaxrMOxWiD73CkDMNlkiILZFrBCYuIDsNLnheNyhmeWR4dXj/ZxcyW+8R2dfrp6FlB8=
X-Received: by 2002:ac8:6ec1:0:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55d768c9f37mr618782381cf.2.1796032173497;
        Mon, 30 Nov 2026 01:49:33 -0800 (PST)
X-Received: by 2002:ac8:6ec1:0:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55d768c9f37mr618781971cf.2.1796032172982;
        Mon, 30 Nov 2026 01:49:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:32 -0800 (PST)
Message-ID: <45f18994-fa80-4ff0-a54a-0bf8e32e676e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:30 +0100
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
Subject: Re: [PATCH RESEND v4 07/20] arm64: dts: qcom: sm8150: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-7-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-7-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: grtGLJs3TZOvdPvpcYLnWw4qvBbgAzQo
X-Proofpoint-GUID: grtGLJs3TZOvdPvpcYLnWw4qvBbgAzQo
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d46ae cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=eTvmNgPZDR2eqZchzDIA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXw1qF8tpVoD0J
 dQ+GOnVcj93D20vc+gaYlaue7IxycL3p2kxlWX/k9hzRQ3II+La027noYHAWGIsSYZVgiVcM/ps
 zJySbPDiQx5+wrZM+m7qb5zQ51jVACs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX3c+fWgFEPkZU
 MbWsEzViESRA31P8C5BIafaAU+jbE8rZFU0eveBmXL+lHJEbNC1jGBROs/lbrt83fNHQWJ1+2fQ
 3dvs/tCESLlrjWNB7BOg46qsdBbp0O5WlvqQjThuB6J0gqjw/vArixdqBU5ZG56kcy50o9St8qT
 8/NXd1CDqEhBWy8CVlwtv0ZZAJEJCxAfeB0yajKpb3vnsU0YYUJpgusZdO7pPbIvZarnFY5NZgq
 DPrV7+kBih6+/Sob26wGbpdVyZ6yU1Cetb0WeelvFj6iM0w7lDva1r1vhbCasy8EPBsv8Q40sBx
 Tc/cSIAl253yry6UO9IcOyeKik3KYHZv/x/CBUFrOhcEAMT0qLms6qCLbNbgpzCtfWhx6TJhywO
 cNcKXjdxRKXAWB/U4HHdOBYTM9ubQnO+ta70X1kUHAxBLAax9rrvCgwAOXIcDuJaeiPB5bBOFps
 6yWOWBVPm7h51xsMMEg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8150 the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
