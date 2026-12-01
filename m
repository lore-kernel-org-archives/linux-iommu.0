Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143382;
	b=JRByv3xaYp19t3KczuGnNT3OmysCjz2mMx3akxxuc2JyRmEWMCHOhjMu3yxZEZM0gVX+
	 FnElfRr3+NLfulxXMFcifWllD7+AnMMlsGxNagOQriPz58oDTLbhaUpSHN9Gb95pB5SiE
	 tKle3UwF9zK1PLZDyAMAPNnXPOfAnoFTKMzF+PojrzCV2achnjxIsdj5JHzBYsrk7R5/v
	 Xi5Gsp747McZTkwBQciXEqONeFmDNZXYHN7WUxfeVSyP7W06e5tD9qb/vHRUSn0v0uYNn
	 XjPrDCeupV2OuxZO8fjiAqhr0cJ9CaiuHXX3H3nRGU/s/iILVtTwk2iIJazeCDUK0OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
	b=eIX1XZelYVb/xp9NFgOk7TK5ADBSJjqKztlfQ30qUw7Plt1zgK2mdgKd1bQSypc5A71v
	 VKHqOvWpIrl+jeIiU5XWhyfySIeHg3L2O0C6vsdp9Fhd1sI5Ho9kXYyqzaiybROgRw3VO
	 6FESA46+U+zZr4VHM9x8XQXMkef2D1SvcnlJ8fj0hTS7xPqg43uSQ3LjKwzrVMc0zE5ez
	 DXZh6CjdfPCx8nMVAe7BO9K8A48wcJMRyj9Q5k2usAwTBoOWFw8XK+l0Jev9DqrBMISHt
	 Y+UW1UIpcGvZEq1LSJiDrhZBGG2X8FCrMI2N7m3xqxTTWYVfa3vn2LkMhIMnF2CNKOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hBBeuzHx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GuiQ9tLK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5CFB606A31A
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 16:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5CFB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hBBeuzHx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GuiQ9tLK
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7Ekq2931595
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 16:43:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=; b=hBBeuzHxrMh8lA+I
	0M3NXHWXiye7/zkdWl7r7Id9XwD458sRmH0VlWj367v+1on0XRPxHOH8sw3mTiw3
	3wTBo89wFw+EFT2GjmLjDhDRll4/wnpGPUL5vuyV9woIesONoINVR2X2GBbdgx56
	y2rTo+4AN4GVCK8CcADbNxC6e7Gu6WcpfPPznqSbFksLrbrpblIlo2B0OnrQE+u5
	52lS3eO6GtCRV+iL8up3sKcQBi8cTgdA4JWpxjHdAZ/3snUIammKDHZ80jhE4jha
	pmB2fEhdDrSEpBXIlkYoqP2LYQtvCjk+Ca7xH7orQwAzePSsSp8zuAN3b7BuOsmq
	riNZpg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb63d6u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 16:43:01 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so487650e0c.3
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 08:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796143380; x=1796748180; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=GuiQ9tLKkGaB8ryCFRW+Y94lSAvPO1YrG/PDZUznW3/kSEQSVTud8DToaam8NqrCv4
         I1BIMiwVQcfGZhJhk8Y/mdxdO6s1tZwKjIlL2Fru2CJfZnuc01D7biMMAvBswPdVIG7+
         vVuYht9VfEByIMT5aqJhBKqqcsrwhy+HyUDhQWgIPuow9SptGyCxmc48h3DVJRLUD1Zw
         lv/rAU+FODiwggEq3mfhGpb/r0QSqNVOVMGHN/vcgPZBnCGx4Jcs5SFIaP02KEby4G4K
         LFxr8+xJZTe1CONoxvpJnJLJDOofAvB5JHkjepHCD4nmTLRL8oCBhI0XYHj4LKRooEM0
         Wf7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143380; x=1796748180;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=GakwK468QFekZD9yRh3nVLLDkI/fYSfgXJlvfb5YgVO9VQ1GBNmx7hHYlsus2LYkB+
         C7ZRgN73nFH7XjcG5I419TU5tndOpMA4bJXiflHiBT3VHjsJVNPhahcSuu5L96RLBckn
         LFbJ28sHwR9BQZRCIfmU7PYk3LeLMmZYZ0oEb49qHVL944e+Pd6MGaz8iFd9X00u5S4v
         DYInNOuhDu+SI+VpYV/aZg4NP5pquR3WqtCogXarzDfPpzqrTrw06zxAZqXVCzl/6ABw
         JyNZIxhMTd9BOCF9wzBZ6Z0RUCxIsqfk5seMwYh9dYDmcecKxstK0oqCIeezR5zgtXyI
         cd3A==
X-Forwarded-Encrypted: i=1; AL+hErF7tqo0f/A77znz+vkfqKzLCZ5rJ0S2isHAskNfUqy9s12IU9KsDJdU1ehJ2plCgA3LEgb/zw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9CHcdWfHfFZZheD72+wtxRt65qGvi+R8WeYrrDbVc5P3yP6KI1
	wQjZXMwmsy6ngH4KevTiRDU2NLFYiHEvZ405UdNMr/BZIExON1rFfV26oZtn0XnRKd69tsDNtoJ
	TI1it74JQFqNCS3BY0+p8Bc2pryYk56E8+rtayG+FboQ7af3Obr3MbB65IA==
X-Gm-Gg: AZFdTZeYBebqKIP4m+4KeC1rbIpCxbkThTVv4lDVJfuGZg+uwx4AStxmWW8+vkliBbV
	fFlacSBamOD+VvEuSVOlG3JFsK0H5evVdTyJVYONv5pUaWh0+neVzFnhj+8fafkPF9t94xE25Rb
	8tg5rFa04ifNQS8B4RQ6RXMdP5001HVQgnP8ABAYErSZlR7AwJLnx6dwM0Ru25ONpqdENtcDYp5
	Ag8/NlsVJ480Iz2MZw04nioIiScqvXk1iPDrG4BNnJqSC2ycUW7se2uXIQJH0jsMD3wbPdVbV71
	12ORGvn4ODv8gf7H2bXujZxe3kmdjcA94i42kkTq6JlkKI2Ki4k9fMzhk86yHDYQ5XnCWlBoDWt
	oPat2YbWh3jk+clU5xnGmFThzOWRt0cHA5Yn9GoT65dqazj+gYUGHij19d3pKBh5PKj0mNA==
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr24495142e0c.0.1796143380034;
        Tue, 01 Dec 2026 08:43:00 -0800 (PST)
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr24495109e0c.0.1796143379558;
        Tue, 01 Dec 2026 08:42:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1257436466b.62.2026.12.01.08.42.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:42:58 -0800 (PST)
Message-ID: <b640aa76-98e7-4040-9605-c63d4268ea14@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 17:42:55 +0100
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
Subject: Re: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC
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
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
 <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NiBTYWx0ZWRfXzGQau+Gtdf7E
 WPKcPGp+gW1uukSpf50tX+UmstrDZ2Xjr1OmOMVxA72iYBnc7kScgiFAle8E3nhd/0XEzWysalw
 n/3XcHt5I7MmOCIRAFMU5nQfNJa2GU0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NiBTYWx0ZWRfX2LP3yOsiSA5r
 Pq+BX/wxH36cb5hkxJYETetek737LT5RFDn6NawYm0sixuc9/FVXIb9V5EkQx7c3DAnCU7r3NK3
 NGt/OtEDac3Zrm68FN66+4JZtoEBxw0Av0YzLc1Y/x8hqnhqitlq/VplgjxQOJjT2/ZuluP0qbR
 9StrzulVWNHSrVwTstb6oLA5urp6P/L3yN/qXPL0XO2HFPSsAJwpO3/KZ/MDIIsq7QjhI2Ri2HI
 8Fxm2Qd7s6F2zJFb5DKdmTJ/9csXwOjX1TibgHVdGFoDtfUmEEC0frYOrqIsQulGSW5sRerKBZo
 t0oCc6AkT/VvZjMG7KDzw5rnH3BJBYtotopIT7p/3rsPZj79hC/zUWyWgnGxJSMMpJcWETOpOgS
 pZnAR4wSZYVis/BUY00aDG1kVIPEandVEvB6Ck0WLFAXh2nCHqGVTRCV7oejOhV39YW/DVMQdWs
 jD49AfCImznRSvjytoA==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ef915 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=jAy75CqWmSRsgNc4pWAA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: a2WDwvmaDl0tw92a1Mo_YhiYKQSUGPd4
X-Proofpoint-GUID: a2WDwvmaDl0tw92a1Mo_YhiYKQSUGPd4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010066

On 12/1/26 4:31 PM, Bibek Kumar Patro wrote:
> On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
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
