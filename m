Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032309;
	b=l6UizJy94y2E1Mw22vSLvuoKdqe3SZTnUVe+fEm2kfTTwo/AFGIqM2gtVQfuQjJQ+Bwj
	 WLZ95YACNcHTh8YRohMaSpW1zo4YRAChCukFi9RfZb0qSxlR/jxGpDFNLwBNNiUpPrdl3
	 2D4JHB4qZ2jOnylbr0sro6f+RgzRxKY81XE2TJvv9PdZFaKhvGEDrDgo+Yusb0VkSzZAg
	 av5I8zpaMOdqZCW0ZSLQQUI7zUwpjyOy+Dy7cqIP/pPYEsDs/u7Ve7x9AXZPEoTGKAgzM
	 hKsf6JOc9VZ8K1XRoUpF/da1M6JgovFOrDWVh9daKMK5HJKOjTWMqPbmxNF1pCZB9ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032309;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=;
	b=lU+pijZUjjaCzO2T6wt1FOhA7sc6i7JLvxQ2/x6n+i+PRr4JAShWugcB6L+CVCyj/mEx
	 KbL3r4H+d67OZrW4NodwoohZNqpgZqBzclubXmTyJ5GEX24TNzQGTNgUR81RFkzAkwoWE
	 DLoI+IoX9lw2EuiQeOzTilKS9C1C7/z3l6N+i7mNZVg7dg+bqtqZIi/rm+jeOELqLt46i
	 O/CM1AP3o/TtI262zupwqPIB9+CLxcymf22LslgyT4hO8ZRxwK7fOn2Eh1hsZ+vTwyyNI
	 FfSLN09J9IszMX7v7TLZTkvhwfEf1SP5PAyErxjY0t2eOtqMkLWlOSYQt66TSRKsh8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VB4doc3H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AExosXS1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BD1606A69E
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90BD1606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VB4doc3H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AExosXS1
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UqSG2375753
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=; b=VB4doc3Hb6nXHtQH
	oM9icZ+GWD//q74TQY2fzhi2BSffmiBJwZ5EvZWS9KW8PVd7DWRgcT2XN854CCBF
	Z8vWuCRrt9NRgexmnyhoQRU0ehHT2sNg0TQCDlhHYkefqA7wFNxDtCat+WkOgSYZ
	zhDtGT413ATWkD3EpsfHfVQ4QGz0dV660uYwTRGET3Ehi6T1BNEak6Gd8qTNbzVT
	q42YMwEgl4U+gX/bnrSnQ028vSvv0AR7jWeFy455w+dkOjZXwqRo2RyF5I/eagWL
	1kpBzl/gE2VVPVe9JxUEfVdwI8/yKPOg+ZlZsLUIRnXiwA03scoWxvJmXPMxI3vX
	qFUV+w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0r520-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:47 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94964828890so94803985a.3
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032307; x=1796637107; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=;
        b=AExosXS1+DeVqEZj7x62w6yqPZzABCEz/KS45lJYkt1yoY140Ks8spWFZE8nI+ZoUG
         Am+t8SmQ80/rpbRKSDfEnvj5LrkOcxCWVRyx8EesM71upiya1AhJTlzuy0RfjrdOGNyp
         UhSKg9OTBvya1Ez61Cvp8NPzfz4jUK6ql1xsNk/hCrE34oAMiMOqJ1IHKvXj/8A01sJG
         3Q4tkRxDBARTh6KrCJzs8tC3U1jOe8PjbvZkbuCXpUW6Jd79znLOenLYhfn9bJskExTX
         2CH3tFjvRAYyBauYM/dKPfl7i0ukOgZCtfAZTcF2g3oMpCh4ho2EkCTQ+B7nkzYu25eF
         KmcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032307; x=1796637107;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=;
        b=lN1FK6TBzYQv7UMJ8XL0FulFccw4UQbe2bWmGMzpnL37WJ0HtoCOmKUQmk2SSqaDvQ
         2oHTE9TvHsTEH6VkR6xgkwPKISDHojo8BLTahP++U1uJDxApFHIb0KnQDyhCdK83jbJc
         aBG3guVXEbnOsy4pT6LHvlW1EhHDpEa1TyjoVFFKTXriF5/LQMgtu76jJdIX57UOt7t4
         gFOBHl4LCZA1DhQhScSAz9634oe2eDpIDjaRqGUNhkKf26zO5yywfs4AxvxORcdeCRec
         aSigDh4ktFRrQtBrOYV/UMkgv50zxo3c29z3XSkScGPvdgT+IhE8nsIRTSRybAqDD52h
         erIA==
X-Forwarded-Encrypted: i=1; AL+hErFJ+jGz99Wy7VL40tdic2xajG53PYt1cnkE1ZfQk6+WR3LuEGhadNl6PjQ1vPpTK9//5S9t2w==@lists.linux.dev
X-Gm-Message-State: APuU4Z/YmJhfXZBspS6xXq6DmZnVLKNtG7uqjFtHhdHxFZN7dg8WBlVd
	guMxw3KXNANjBZIqs/N3kkEzMGpIrjW8WmoaDhRCcVl/jiFAftMDAT+W9r5WFOLQAHBCtAYXQBt
	ad4zS737Sc57NhfktpAEq1xK8PeOKMBtL2vG2dbbicwdy+WQSFUNpseUVtg==
X-Gm-Gg: AZFdTZd454ce61a5w56AFJ1thMO7MJIre4DRrZuyZrN7UuuWSP4w/bd26TfgVd8m7Q3
	olNoxrjtqomhoM8rgP04SXNi5hR40mbnVo08DtqvZw04Io9CEAf7Zwa6w8yXAW6aR/mcAIC3Fy1
	KlZsoKS5MgTIOpxP7p2x4jyBw7/ZSkx+U3VeRcFuX0zAsviTpovGamCVO9qbjOSe7ky2zMdNZO8
	U78WKwTB2/8OBq9i+WLuAbnw/9J240hDkxJt58n2q8IVaQllGz1Wx0OCrPXvCiv2QwwCYcTkVx8
	vBGb+1qd3LnYB9jm+hpuwsWxEuaJ65YPQw6kOmA5zDoo9Og82VVWxNP8tgtwu7MdwYVyMQiUseY
	3gynPUlH8sB8fYO2+j0j1MX5aoZ3hwYftM45Q7nTrHkNgc93mJ1HopleBV0vAf2KZv2kbGsA=
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1219709785a.3.1796032306835;
        Mon, 30 Nov 2026 01:51:46 -0800 (PST)
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1219707185a.3.1796032306422;
        Mon, 30 Nov 2026 01:51:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1124342566b.37.2026.11.30.01.51.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:45 -0800 (PST)
Message-ID: <d5d06e21-82d1-4388-966f-149e68577c7b@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:43 +0100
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
Subject: Re: [PATCH RESEND v4 19/20] arm64: dts: qcom: hawi: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-19-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-19-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Gw6K_8ktySAtzDmNlXRDkmrKpGa8asF5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX0ZBRy6gzQktd
 zciWpjUqcji3W6LLcBV+hYVPld+mJ5+req27NuYasn4OvQ+3sa49FyZPb/oANMy0PjyooS1gW61
 7Pmz9HYoHWb16v7H43iWBjAVv6JU2Qc=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d4733 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=EdqLEfvIscyUhf1CPi8A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX0yfx44J9BR84
 3dqw/hX51tO/1bNtpxb4c4JNtjeSkZi1dxhh/Snkxq3a6B3Zwfxbvj+lomtru52LzJ4iGy4SUnd
 CMCUOI5CJq4J6bk7CJ9uElXnhKPbwYs73bWoIxaN0fJK0q2G6oBfNzLRAUqLSuaT3MUW44oRNeq
 EtD/0bwyHtIta498R+B/doXxNwHPIaos6yX9SSILhO63nP6bRMdC1plwmZepzcmarKW7Je87yt9
 EOaFOJl4LrOdxX3SH0tniliP4caCYbLxoXCN81KR7LMLk3yCbRp0DVuhWqIQ5wlf2ooWlxN4xfU
 QJcB43UEhG3Y4oKBLWNXqESK8BLqK4iv6WPf3d3rK3WQeshOzYnpSjEQeBXu2fcH9INjpAV1Yf9
 ZeOl8spvN+/Ig4Sff5impoxaULvg6v3kCdBW/Efoc0HR+sQu/VrBHpLLe8+y3PsYFKE7iEJOWJ2
 fqWEyQCGMFUKg5ao4sw==
X-Proofpoint-ORIG-GUID: Gw6K_8ktySAtzDmNlXRDkmrKpGa8asF5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Hawi the Adreno SMMU GPU TCU is a separate hardware block with a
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
