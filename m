Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032159;
	b=YQSx98BVlGNdz18KOY/UMWjZYbrG+quB9ItSJbJ8hWgMhFt+8aSyPdtZPjm3gW1awI48
	 UHjEUSUCRqEGVkkI1eqxLpdlsLP0Eq3dhCcn0WH13JziIuAEQiGyx4E8b1gh2xUuJ1e7d
	 scciLh4DQvbuc7G40aVxBSVnFKo7+N2PLKpBFeswi/dD3dLle8KHVWsTsyXHJf9apqi+W
	 YAfFKp4R5a6lRhJalSBRuE5yhIVernAUPfITI+hQSC5UfY5t9dQUFni2PP1qxqXre3SVC
	 GO+v86aoBeJnZv8o5WOZQwDlbrHaq/LGSDdvOPIYYQefEYHs710rws2WpSh7YEruC+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=;
	b=c8GUi3/42Ix/Miw6GQ5mkmkM1DHay1h2P+bNnhj5jM2xk2YE9TAqYkyJ5y+mG5QjitkC
	 hc4w/eujfkrUsISjrq/9IZVsLgIfHmniXrnnQAzWoJuJkjXqQyHLBo02KeK2FBcgVFXFE
	 SknhhyQYAScxdPTuQvx2lF1Qhm8w/qkUok7ku088T8Wifa9pCTBRElkfBSGPCt69Cw9jV
	 r2HSFLRJ8B5XN/zNDOo/LMRmRKifDXXNbxmX9RyoBPctQVrErNJMcXRUNdmg5UkBBp0N6
	 N5t+molFQ88C2c87nfplFPbecL+ttUmJAwoJDNKCEZdhamvcBxWYET0kxjtVcgH8mOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMtTuz0P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ry8pqEMk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AABF606A32D
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AABF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMtTuz0P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ry8pqEMk
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UqAD2283418
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=; b=IMtTuz0PuZC1KaNm
	8lOf0zX6y/JWH90j5uuKqElfr0bgKQsZ9wBsNmmujd8oPXUGBnt+PZ+9w/+0MA3l
	FKCtil5DK/FLKyawDMoOZvzJ8BLPPGU9nT1Rlf/vq1EWFFuaGZrWHECwr6rliZVO
	Y87mreHpPhdfMJ1dLDf7Db3FdDBiyKlh3VHHVx454jjr02Q3w1+wYJR9RwrxKS8w
	MLrTtCmttKxHOggUE4mGMk7YAgzJn+mT/kmBjua9rAdnwEqUVlgtReDPHYe4txc6
	FZB9VmFwfLkTGPx35yA4DgjwHNhBn0KT8xMqqlQ+rI9zuyqNBiHg6WAMGa6UFfqV
	NH9esw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrbm6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:18 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949d87937d8so46797185a.0
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032158; x=1796636958; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=;
        b=Ry8pqEMko1e5dqUqmsA339YWx+OXukyrzIvjLbuPQ6mYP1B9k0D36sq5/PuAKEBpYI
         bev8k5seIQ7UzvF2eP2JtAdk/TTBh8ztWO9GRRwwdgKUXIRc8bTT6wtlaQelenaFvaRG
         kJAjDlq2jlSafSj2iJqyCdKnfhd+ntwQGipuyvF0/fSHjn5sycEEDLXDPnCOpPaqeoIq
         MOKqkAD3Oya73xqZP0IK+LZNPZehM/co4rqRbJ/LF2fkfx84yc2Y94KU3xBvABzv1b95
         TmL4MRkHkpo7t+85yERLuI5JqYnS1qs7YlFSMKh3SGvY9S6nPAxYMVUSaPBYxFiFtKY8
         Se7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032158; x=1796636958;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=;
        b=J1PGo/BAAQa2D8PJUeXzwwj834e50VsJDgBT8rWmEu9ZSBiKehCApmqWr2oSuzoJl0
         O7EdRZAXRxGUjeWXttOCc0pruyss0CbQDwQvLxiPTSe77QAD1P8QoCN/hR6VIkOkckCG
         jm97SlX8ZxsUAF1BS/t8/zfwXK8fRh6SnwNNVujFEg9tylID6Heb3H5tf724JjB9+Zzv
         W+p9qn344e/xeV4pLya9Zr0cwGoziwftWMnr9YK5WMUq/KOblEEJl6eFjUEnUqulbYFy
         SgdlSdQBDxL6Xq1nGCmC3XZ8pOB4oonnTtvGU4Oi3+o/XWG8faMLaYvlZaJRVN8u+iDp
         pHfw==
X-Forwarded-Encrypted: i=1; AL+hErHtmrz3Hc9MMenCOXmSq/2HDliDTIcVUvZJiSrhBnpFvXUzUtTNHKELz+5aiZ/f/WwN9Bt5DQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+UDes00RfcNXk856x17TD0Et+iZAkS9j4BMSmNvMd9p9K4YdLB
	1NrVZuhB7+wvS2ORnrGfEw03dZTrsLDjhwL3XzPlCsgIQC4LJGrR4UOE58xo5RgKOppdWu5VCdU
	vb3Ek21BUUzHvpr4Qg+vhFaVRFEKXO02Fg/XW/745Wf8pm9aBFmXnFY/5Aw==
X-Gm-Gg: AZFdTZewGODDYlEk/fA6XCSEqRbAgZfgQU4uVk8M4gG1FWFLTasKBZDgzTfCl2qwe04
	UAtch6jmC3VNSiOcb7uWp2MveQi8hmWkGXTMXgymxyz1Xsr/MlGiE6ie8HfRuY1RiQ3MB3fE9xY
	6AvHQn5VDWhJylW6dO6mezNMZ2oyqjwguN0fxK8eP4dF/ANeXySHbT7SZNONsVy48/XEFjqMhc6
	rXzhu4xdAM7JQP3Th73iU+ptgqovBTC9hb2+eI6qG8HMJpCVFX44Q6ipEx1KWWaXXQgi4aR1cts
	5CDRJx91VTdn5ICuycveW5/dkxM/wfOMVgiVdJ7h5qHFkYvayl3J1C49JRA1bBLOGoJM6MQ/b9K
	VydeZwdtxh8Mw6rXcbICe8Kx2JDSAniA1XWHc2rqGtRcAt2Vtv7Y944P9hSEmRlre+vnqdAU=
X-Received: by 2002:a05:620a:a8cc:10b0:939:8148:1e3d with SMTP id af79cd13be357-949ba891b7emr5366361985a.2.1796032157770;
        Mon, 30 Nov 2026 01:49:17 -0800 (PST)
X-Received: by 2002:a05:620a:a8cc:10b0:939:8148:1e3d with SMTP id af79cd13be357-949ba891b7emr5366360085a.2.1796032157376;
        Mon, 30 Nov 2026 01:49:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:16 -0800 (PST)
Message-ID: <1d0a932f-8f7c-4b45-961a-49fcd6ffa5ad@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:15 +0100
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
Subject: Re: [PATCH RESEND v4 05/20] arm64: dts: qcom: monaco: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-5-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-5-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d469e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=qhVLKEijZB0Jjr3FI-kA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: oETmq49znxkksWOduEMD0ItVMleA9nul
X-Proofpoint-ORIG-GUID: oETmq49znxkksWOduEMD0ItVMleA9nul
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX7rewz7nGrdzN
 71WOBxJli/0X7rTxm4/wtknfgv6ALdfp1GZMHn3bMsXcSm2epqP9+0d2lz/wXMxWgK/aQeroayZ
 +ZEGX4ZWr/WXRAqfNv6hJQr/vzaaeQY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX2dBT4jULFOMf
 FKuW1wHlBnagau+eObe8VF8a55TJd2mQTRQz+aX6yq6axsq3YnPI4rb03UPSkoFPQmwX6NrvyGD
 6vJLG8/IgWfQhYrIXUWxloVYg1ni+wcQSZwVdrq2dLb/Dja8tHFkT1+kREBepc4TN6pjR01/AtO
 MeMsP7/3066ZGweFf4yr+lThx/Ar+ysKs32t1VJk728LOwcGxWXSixTAvBJcQBfIJRnxjyO5WFX
 jDc9LSgks9UF3wLYmmP/sNhrnm/orgWiTuNO7oOlMrNxJXyMZYggw6Vx4e8WpW1q+u/qIrrIX0g
 gdp/+b6xPddIVP0RUauJy6u9312XQkdv3nadzidJ0ENDkvnaO94IaEU3q55vXg8Sz3GGCK0hX5v
 AQr+RZ6Gxdld/rpJ1Efaa8O9LmcznVMO4wLB7TJ2w953wjfDfdYiIbtidKrn1DySWR5vQsYmfkS
 AvtkKcRw0Lf5Y8QRYoQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Monaco platforms, the Adreno SMMU requires a bandwidth vote on
> the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
> are accessible. Without this vote, the SMMU may become unreachable,
> leading to intermittent probe failures and runtime issues.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
