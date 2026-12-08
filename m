Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760547;
	b=cVxnqxmcELUzf3jCyUBg6OcJ+Oq7EY/IA05EbIDaGdg+mY7mc87hAy6pseiX1LUa10Wh
	 RMoOHI8OhLB41tXr1X2gkA/Y5HvynQf0MUS4/995G0NFKBEzlmYPVZqTzoVXHUkAyUKLg
	 RQJRdbySgZzuSll+P6zVkFJ2n2IFJWct1Yeh5y2zHyE9Fba4J4yAoXb9yxW4EcOogSVs8
	 USadB7Y8xrTeYMS2h2B2JzZAaErTA2MF9N8db5bfX5E6evwK1PKpxlEy04FlDHquVWv3P
	 /NPY2LOHfde71bfc0Ue05SX6xbd01T4JYA2c2TdHb9tw4aiFWyitTWtKo7yjIqVthTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IVkK/oBvmh6wEcCMAWzgcMfbUVCrAjz2pW/JJNyR7Pc=;
	b=yFe1iMrQQqvdou8UOnhU2i76thsVaQBs/5R4BQZ7FfyzFSfiNnfwv1nvabfVRu+1FP8x
	 e9CAblrz1Nnd3fov9q7HxH6DKoJQeUJdYeDGSZupPOMG/qPY1MJbEmaMffmuU2ETSfQDW
	 fkExT98abxM62eJQ99lUbV9IN2K3uLu46CNNw4aKU7951/yX44bunN7VV/U3JkJb724e1
	 /3Ob3glhprURGPVgZb1+uIgFXQLy5sxnt32jA21q8uGR+Couvx8+thC1gpTLnZSPPODnn
	 AiLlkX3xMVy7YDDYpdthwowtt+IoLgmUPCQx30r+8HsoUmT6thNV5Yfh0x6Uj4cZt7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Is287UKL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="IAh/qcJE";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3EE606A339
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 20:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F3EE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Is287UKL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IAh/qcJE
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8JrrvW1789299
	for <iommu@lists.linux.dev>; Tue, 8 Dec 2026 20:09:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IVkK/oBvmh6
	wEcCMAWzgcMfbUVCrAjz2pW/JJNyR7Pc=; b=Is287UKLe57oiNqd6CeovTpCmFp
	1f+tzzW5apcIVADkZNKOHVCS08V0d7CmeH+7QwLQjI2FXCg2Jdqqzqhq+K36eOve
	wRpdhgPtl6GqPR4aOS6yoKlvaPXinQwPkmdugcrGPRyklIrf/xKXodOHDWyFuuqN
	VpO/L8bCjt3zpgO+r8tb2nnKCwl/TcMsLvvDOjXmbqWr1FOJ5hicHYuBMLJqU8wL
	+CQmxqqHwLwjRjvG+BAd0N3be1ZQBDu9YiEQeXJm9eJjjh9yL8mwX1o+odPBFSqU
	dx7IPxFGJzCGUWluXoJg8f0ydA11md2vrtllq8hOUFnrskVy4tAW4H583Gw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf20219-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 08 Dec 2026 20:09:06 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so15111a91.0
        for <iommu@lists.linux.dev>; Tue, 08 Dec 2026 12:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796760546; x=1797365346; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IVkK/oBvmh6wEcCMAWzgcMfbUVCrAjz2pW/JJNyR7Pc=;
        b=IAh/qcJEMlq4INYkiQOW+RkrJ0iD40dpVZDhcYPh/RNv6UNev03dvZpv8ddOIDlnm/
         J/Z4piaI4IRJnA5WlXvzsuBbbnxcYrVry+2TBChL8GYq/9fO27GwNF1Fwfz3tmAYtxPn
         gKc1vj93xLVHaJQ0f3JAQQWNYUPFyMpQpgGyn7N63QwtU6rW9svAql1hiM4Zm29l1519
         kJMHj12Ul2Apm1/8YIj2fwla1/y+ESYI4mJHV4S1NFFTFgqvYtKqBv1lVPG5C5w7V9+p
         9z63oOGJeuFUi+4LvTY2Ex0V7qIMB9U6Y0IfKxn1JVoHFgy1eLKF90Xwe4rMtgeT7Lux
         TTlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760546; x=1797365346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IVkK/oBvmh6wEcCMAWzgcMfbUVCrAjz2pW/JJNyR7Pc=;
        b=NmaFBCcBy0aOFiEqTBdRnpiXN/s7+LAm6PSNuGYXwjXqgZkOIqy8ghCw37U/arIdVB
         gmuHnTvvcciBuIVqV0nbVUAgJQexgvu1bnAcRPuTiSXpMzZ+A50jDFKCUgSYA8rbaG+J
         /yOKmUeeTz6nHBu+25gl3fED3xZaojZ/1dA/9zJMAtXHYY8R0iImZnDH56hxEdXGF2Zb
         mGWQJd1qCGY+BjURrXEGm6mZlY5JI5VPfI1PuoMY7akCJiIaHZS/WjfnkB8OB5MEPjyF
         tek5XMipXFd/RBt5kEezNo+u5E4rM4ISWadGO//pdTxfjDPvSQnu18XfbZ50bCG+g39V
         TsJg==
X-Forwarded-Encrypted: i=1; AL+hErEL5ibmT+rlBoh/aHDvnC+vdSLDQaZ0Zl51KmgRrhcQ99u43nU4J1zK2tCNQKrtcTJbfhohgg==@lists.linux.dev
X-Gm-Message-State: AB4q+uH8tLtU6TiNZUUNttrhxmvoU+DrMl054sTMx/IA7Dxl2MVk2DED
	R+j+MVTspX1CWptYxS1l+f3RAaGcAUOcm5El0kwsxLlP4+2TSqvkKBcU7lLZgtPPfLTLu6cDceB
	zAX3qT1o3JRd3ekmO5ZaesdMt86QUsdeO4wkjLxT2A8hrckXJp+Rixpd3Dg==
X-Gm-Gg: AZFdTZf6HQPdgndJfXcg9gzQs2XVaEWvq9qaOjnQqDKkJEdNyMCm2ZDBz75BnbXQPnW
	MPwdAQUlrfi+eZDI5JLyJOy61vk3W3gX+U4SyMz365jO6PrcdbmJzFhFmSgl3R57uD3GvgLrWuN
	OTMQ+v2e5W8/JbwclEr6iuREgEe3zAgqD+8QeHEwyJEdxY1l4PZFFanAZR7f1pmKswp0sCvCXO0
	N0l1p8zz9lPzGVZkvOIASdIC0qnorCy1j0jWw7auXbhABHs7cuTVSaun2sfEikelw82ffYrZ8tD
	K0ehKt2/fIVFvJvnD6JzWaL58tuh8iFEYTTvutDYV02UUiDELvc9SRXtNIwCjMKh8HcIEktfgcV
	bg/Q41C44v/EWS3SkoqNH7BGPKtTx0poWnVfGs2Qfa6PjGXmmWaulGJkS15dE74us+suZ0s/exL
	rpt5nqDLbQNiTOqoreXzZqiUIMf7Y9YpoZucHmryzJugAdFW3WbTrlnLKo
X-Received: by 2002:a17:90b:5868:b0:3b8:4ad4:7fd3 with SMTP id 98e67ed59e1d1-3b86f861458mr684128a91.65.1796760545882;
        Tue, 08 Dec 2026 12:09:05 -0800 (PST)
X-Received: by 2002:a17:90b:5868:b0:3b8:4ad4:7fd3 with SMTP id 98e67ed59e1d1-3b86f861458mr684101a91.65.1796760545402;
        Tue, 08 Dec 2026 12:09:05 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bde0d4dsm5773890a91.14.2026.12.08.12.09.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:09:05 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: arm-smmu: Add compatible for Qualcomm Seca SoC
Date: Wed,  9 Dec 2026 01:38:58 +0530
Message-ID: <20261208200858.938271-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179630530189.127483.6907180105246851634.b4-reply@b4>
References: <b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com> <179630530189.127483.6907180105246851634.b4-reply@b4>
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
X-Proofpoint-GUID: c3HbAn22M7_dYzmVak61Bxg5ppkbfG4U
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b1863e2 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TL66iaURr4ayr_qNRisA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: c3HbAn22M7_dYzmVak61Bxg5ppkbfG4U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MyBTYWx0ZWRfX+C/8OUO/4NTL
 FL0m2NHZjTwI+EiZrMG6c8jKUDZfpMq55Cd0IKrKstPCHqHVYvj6lCxOXBCxA+qIN7MTaLExG8+
 ef1ET1fixy/3vBonqzKJOqXXAQMCqFuxKTg1/qLaanM2fR3DSHwec/mf4a5Is0AtaWTTK5n3Bvy
 rJFLBtrRw1htPTwJFFMO4s51BR0nlyFY2SF+WozkzrQuQLUZFkn23ZW6NiRGRd48XGwbMJW8B6N
 o/SQv0wvkq/NZlyXatSma2/R2K64EoBqg8P8s3DX/GrOzjoWW1mBOx0XuGkPNIMGCHG0r0FFuwT
 M1fK3JfIfYjI75Mi1RHrW3jl/VL/8U0adnbGM9iZkomsw7GUpXUyot+qn0rv9hoyj19RmFUU3rT
 plManu7mC7HMIR/WnTkF3kRcJpqnGKeUhB3SspXliYOkPRj7kXLvgHZ/2oDUieyA6AYUTucIPic
 W7Za2LT7bXYvbzN/jtw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MyBTYWx0ZWRfXzmA8pJwKqCAS
 yT8gqeGjKa3EwVUNqGeOEG7pXPALOyiscuS3RiifIRc51qdJ5jgKc7QSHLd3cY0f5NBYOT/PCil
 fJPDbnb0lkgK+G5XZ9ew3XXW+oK8zg0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080073

On Thu, Dec 03, 2026 at 02:41:41PM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-02 18:09 +0530, Yadu M G wrote:
> > Seca is a Qualcomm automotive SoC.
> >
> > The Seca SoC device tree using this compatible will be posted
> > separately, once the bindings are in place.
>
> Please slow down and get at least one thing right...

The SoC and board DTS using this compatible was posted the same day:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

Sorry, my note made it look like it would only come later.

Yadu
