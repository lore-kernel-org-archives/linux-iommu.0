Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002192;
	b=KLJ06AynLidnncIcLc5/ZLZybibVqbUO31lZecwApd7rLrQor03e9ik26LQHwabJxhDL
	 08N/F2Bb3AEb7qmBox0Jyu2DcL2ey0flwqLQ4Ag+22jL9xSrOJevQ7it/UduIJGaO5AkZ
	 rX3pegnS4b9gt1xvGbsbSnHlmUwq/+d1xrCqIxTexhX/b1dvs2xrFh7KAMt4vvt1pBZjp
	 hr+qQVKiB3TE7zg7Pq4PoCi/6bTew+1f9pTuhde4IFeNKX59wda2yXiWrkNs42fh6qoSP
	 OouPUFAQ1eJKgMAzsuEtEcBSs32a3c//XwRqZPJBIdk4K2K885vr8fDno2fh3XNQ9lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002192;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A1d4sXTrDXE0lCOrnVb8sIEhBAL0cyYVXNtAegcArqk=;
	b=UgFsfaN5qK1DcSJE3ymvp72JziHIAaF0Ito01JxIKYswvRoi1KMsst7rpb8QSLaaLPZW
	 L3jZwBSDe6JvKCLJN4OEzlY+MYjEz5oZ69k5v+oNaY4F5jm29WGJWRm+CcqL1tkInGhwB
	 XW+EJwCnOmOHJrNGgQ+KIzFQdQKCM3mRvJWXl7/WQAuZqAyxtXQl3E3uroyyMJ7AEeFxx
	 a20dQsjMqW1BmyAouOvSuBZJix/tgItOkpNMQrlfPVVDKMKiTX89g/SQjAy+JZ37leILi
	 6hQPzBOfyh2KabigbiDD6kyRD/XwC1fL+gIpQNvCWa2dbDmgvD76HgESC7r6w9Gg3XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XEU6q58L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DDxlFlb7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE03606A31D
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 15:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EE03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XEU6q58L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DDxlFlb7
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvPPA511216
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 15:16:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=A1d4sXTrDXE
	0lCOrnVb8sIEhBAL0cyYVXNtAegcArqk=; b=XEU6q58LalkrOiY7Qe8iys3UyD/
	b1UzPsE8iFn8ih8dDoxbti/DeHLwC1QzFGsO1UCDkDPkfRbeo3ckCaZceOh/Vhm1
	RJNeJXCI+ueCY2CnWnAkNjdSDGMwuDKRzeVb5L+6snusrUmQm5/T2d4hspeADGUe
	ZA/4TKG+pXSGCz4Z1SkVGB63L1mHJSiIjX5GfFO2upKjQiDlCvtJRYyZlnwoZtNx
	BjUmDWXBtzffxzB3yG9JgSSROs7b0sKxgHaBTeZAYrAZAgSSvhrj0A89sXeglvT0
	fuKY7Kks0wLLHM8wSE1vqovf9VEhpWvNwRGknmCT9yXoqsNFumw4SugfG7g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1utk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 15:16:30 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso1024481a91.0
        for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 07:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002190; x=1797606990; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1d4sXTrDXE0lCOrnVb8sIEhBAL0cyYVXNtAegcArqk=;
        b=DDxlFlb7ugMj6P3VCTxaGaS24Kve49lJqoUHjQ3k9uHBFCRaXGlv22M0HTy+oSiwY6
         0f2O+RDIirvZcHt/DnqcbH0VkPU9PE52ko490tNes8GYMSS8pXR7Fz5rqbC0CJxvz3b/
         x5A654HuYKQfxsZRfQmFZOYz/y35+FQAj9S+xSGaSzmIlffggB2ENO0XhTdSsOFlPb5p
         CooDGyUz+xP2Miho1Pxs2VvdpnO13m6M/96faJDHTTwp5mDglHm+LR5474wmb4f1xQIN
         /lSbsu3BTtz5X8ElJTCQr1SdizTugGAJs9N6mLC1TNvpQJcHCX6AKKmVzsVV6NVYb3pg
         eyBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002190; x=1797606990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A1d4sXTrDXE0lCOrnVb8sIEhBAL0cyYVXNtAegcArqk=;
        b=ZE9X83ZoFRl1t1+w/SVqvtDxN+HuI1A0J8ep9ClnJbrAF07E1s+MDiLLCP495/rhk/
         xEHHkGJaoYmNG4cLRZlsZDCKO5r39IhgiWhE7i1V3ZIS8mjNj//yb3yNsR6wdzXCcI5V
         e4vvGP/zfn/8DQ5JOQce/slseS0v6YUtIc2YkxFpn9VkTnyX5qKbn/ECTeqES74Sxwy6
         gv0/elJL+ojsN5SaMrQpAv+P0Q6daBXrNhDqXQ3CMkIuaSrROlFMNN0YpWMPTjTmQY+j
         Pwl8OMkqB8k4/cgFEHhmZu1fpjtdsW/MeO890PG2bTVDvPepx/Vtsp0sRsThhozL3eFv
         kxzQ==
X-Forwarded-Encrypted: i=1; AL+hErHTuBqNmi+zxrXphvbKzxvBOLWIL8N2SXiHiiyvbBKNanbBpJdBvPPwAz+2mjJF8f7IYGfNgQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEakHpWYpg+gYhRKtrjKZDFfZG0otI1sNuHbipI7vtOWOygTyPX
	zFJFaCq+L5ZhZ01gAK7XCHcdBxrjLrC1jb9wUKstUJbsdnQ+MJMmGz6n87YWNF9BfYZfrlJ0gvk
	beEyOeshOWjXC8Zkk0xugc7ZyOYFaP2OSXBQkCDSOJ1s+uBpEJwwQ1Q2CyQ==
X-Gm-Gg: AZFdTZdTchecyIvDyjFHYibvE2GpVSwmcw3YFsFEMTNuX/2Q5unDBiKUOFmqYtiHQf4
	R4PU6eiSl2+3lYWFsfk2COgN8hLtwoJt69csWo6cdZuMUoLpwdkv8NrT3HNbXQuFuQndo6cg3LP
	K87wvXd0B8bTSLhglXCwqLhQu3J/aVtjwEoWgLRyCf2RniJUrU1cqzjzTYb5QuRf8Fk9NW+CAiG
	OH2sLGBV7j5KiB6sZIzVuuxX67p8fqP6dDAltDu6FIK2itXNIdxBMHEXRrB6KnZKbKmxFTI7WBl
	z1QyLkeSQ/EXqMrN0fecGhAfzUf+1GpFOFeevhYidDDPkArPNd7ctgXGMXmZjdieAAMShMTIXu3
	77dKOcKQBW3BCRfnnxihNPk+vSDDNlZzkS49D/ub5eq5+Y/tinNpi/Q5O+ciwIF4bQVQj2DQPQq
	dXvhKLObz3XLTCbf4tWmlAGXPWywJb6Qcul5MkGPfMs64pBbI6eEEonsYu
X-Received: by 2002:a17:90b:258d:b0:3a8:59d3:530f with SMTP id 98e67ed59e1d1-3b8ba87434cmr2745477a91.57.1797002190096;
        Fri, 11 Dec 2026 07:16:30 -0800 (PST)
X-Received: by 2002:a17:90b:258d:b0:3a8:59d3:530f with SMTP id 98e67ed59e1d1-3b8ba87434cmr2745449a91.57.1797002189577;
        Fri, 11 Dec 2026 07:16:29 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm4345638a91.9.2026.12.11.07.16.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:16:29 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: iommu: Add Seca SMMU compatible
Date: Fri, 11 Dec 2026 20:46:24 +0530
Message-ID: <20261211151624.1275021-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <27f6e560a71f770078ef26137207905870c6ce58.1795517644.git.yadu.mg@oss.qualcomm.com>
References: <27f6e560a71f770078ef26137207905870c6ce58.1795517644.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 5cfLfK4E0To9Xglakt_7WxGDvsVHQvnX
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c13ce cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=oAwfCX5uQv-oFphl1coA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX50duB7wVId69
 En3Om5trPby5k3xPV2vGFvqHBpcnrjMONgtgrCJnTIa8jpzoruDnrmdQZdioOUM0OQw68pfu1kU
 JO7XlZ+yE4ZelCcrFbjQl/rzLCEx3i51mk9+ZL0NVTkqvaVRVKs8KHaynyVGQvobRJ6/SXRc8L1
 Y7RtXbX4HuG8IX6aMZFazSf6pnIecxC7j2UPOACbcNyja4xMWpY3F43dBiw8vt5s2YYiThHfOqF
 Wrr1h2qhUtwLWSUhaoQ6J6uORpbU4tdOU6PNJou7uo+I+7bzxNa3g46BwqrHGAiGxg5Rl2nI4tn
 C+HYZ3NMUb+ZLP8PPtMGwvDbyqALyt5W/lSgjD1wLcLpNewPOGt9cA9InbVVDjcsd8hiXOGHv0T
 tnqZ+8VV/pDjdo/6Nm/S9SQzDCMPzq1mVdQhLgw+luT0s7XMsyifeJMaC9XZzSyPGySD79t6inl
 wywjYSGrrpRH5YWHhuw==
X-Proofpoint-ORIG-GUID: 5cfLfK4E0To9Xglakt_7WxGDvsVHQvnX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX5vhTnZ5hXHYO
 ZN5KsehFmL7n3cGbR6/hRyUbP3JxiOiA8KsClOntfD/S+AfhnQsr6P5l2M5lfZbQu6zVHj7+0sG
 sBV+Go4PkxmoSQkfjoJXFV78I17nfJI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110060

Superseded by v2, please drop this one:
https://lore.kernel.org/r/b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com

Yadu
