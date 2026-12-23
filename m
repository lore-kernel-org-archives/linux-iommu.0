Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039472;
	b=xk52U3z56g1LH7jK8QlCXrX+4H1UWyuAy5vZIqbpT8GiRybkaUTUeL7HkJQE7vDtZ19I
	 Ktei0XUxAYjKIH4H61VC/Bz69byvSgWE1CwbrC8w2um0RRWLqP8o7GTFj3l+E+ewm+n1Y
	 51aIgkGFkcu0GI5FSRYqgmXczZ3QtzBYRt4nWP3vUrBBK1zTL2kpJtM5UqmoKCVSGKJrw
	 8CEhfrAejQOaPyW/PvS/+Ww6QCsJ0MQACuwVsaRlMOEq7JlFUa3/TcAJzHFLURszfpP1a
	 c9VKjaHF8l8By41e+pY/yit8ZAgp6XlCxHvh6o3xtanuH5vMfNIDFD72rYc3vw/C17A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039472;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TLyxIxCGsbpT6wlF5owJdXeYciI7+R+6pGmeMDhvF3Y=;
	b=RWhKyQBEfT2Z0lznQHppdi827zw6cafF0AbCkkrYtX6L2x0I+6pMQwnMLo5zlvH+grls
	 bEqiszKt1HT3AboLIIu3SyrdZL5gwimmib0vXPWnSzgXwimIaB3ZigT9Nly1VXl1cSdtI
	 SB+BBN3Y3qoNQShFJBWJMETkYhlG3Fh8hsrJJnxDTxNFCAFEU9gEa+PibnFT5isK+RTUL
	 5rwJWICElwsxZFf77Hd/6hbwcE8xS1EHpPi5HgaVkWC8LJ4yRC/8DMoLDSHrrzY7HM/WK
	 U5e/p/aA6qFbheSeBnbWLNFTfz8e37imlPvVYWi/mai6Z6FChWIH35D4WH/rJOycS+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DeE6KEZW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBzRj07Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3A0606A333
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 15:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C3A0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DeE6KEZW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBzRj07Y
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCaNWt1159856
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 15:24:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=TLyxIxCGsbpT6wlF5owJdXeYciI7+R+6pGmeMDhvF3Y=; b=De
	E6KEZWdnqFrQQE3WZCEhwE8vEOimUtr3zJUhDLPCTcSm7syQVkWs+7/92QkUw7JI
	8umGmpQ9dw7KtQ2SE+0GXqKGNHY7LeCdsRZltWdxnBC/Aj3LXL0ydnFwF8AKRSbX
	Cc1H16G6jMgnJRyd0R1/qSXdX9l5n5F7s25AP+MI1B93hMP7dZ8AGgwFIFKVVdlG
	iZFZLCiv+nhxqqA9/OVo3tNFM3ooJszwS+JqLzp5scL+f4edF2NM2tP1mqX16QET
	mxRzmXLahGkD2netkU3OmYmLkqXVeQcv9jcx6w5GPbUkaq19pxiNUBg3NZdVccCV
	Qh+YL4HwbGhU30/k90/A==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0ryt6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 15:24:30 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-6820ec094d4so2849317d50.2
        for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 07:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798039469; x=1798644269; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TLyxIxCGsbpT6wlF5owJdXeYciI7+R+6pGmeMDhvF3Y=;
        b=jBzRj07YPgCHr0h1Dd964/Fck9nVTsKsbPas3lvbFX2vYgGl2GVVLzOBGJ0rgZQ8Gd
         HPxXhKvpEcDrtTM4Pgoyv8v8xREX/9+O5QYR7hyZSOTryKvC6NMUN7eLDQ/5b0CzJEO/
         10mtTTor4DEkL5cNY8He1aOt9YFLIpG/cQSqRK3e1h4W+jq7bYBifyOaKjEo8S+TBL3k
         egDQ63/vuv72qlVX8p7pUDPeJmFJBSpVCz8CHZ73SX7xwE6hLsv8S5a/5NgR6AeVuQTd
         GgWvH+dS1tEPjQItC882bns6OW6/XiX93n9ykcUDzREuD6/DtGaiH3EDAEprr3wwWh0s
         VY4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039469; x=1798644269;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TLyxIxCGsbpT6wlF5owJdXeYciI7+R+6pGmeMDhvF3Y=;
        b=dWp/3jFzhC4xF0jPQdW2Ek6P1ZtpFgpVtRky1y9rr6qv4oorWGiTjHm+qXpClrlYRB
         yhaY30pGixcc9Yl8FOog6viN3W2gDpGql13gxvckZf3WUPTdW53oqW8/wZAulbwWO/id
         3azABLoRs3+QGzJQJ/3BTCupOPj14w9q4rS4zTKbliLGnJcHxv/I8h12oz3m306C6AoF
         HiR+a7piJ8+uuepvhXnJA5wMKdDP71JUxiF7n22CAKxqqMcYO4K0p7rH+cLXgv2Ljh+n
         1QmF8cs7l8hnqIHY2xnHn3AtEpJuCY4nxpA6PymgS2tsI515r25H0juXZQtQ1BMsY7E5
         zhhQ==
X-Forwarded-Encrypted: i=1; AL+hErFY4egJSHlIPufOnMgRF2G0wZ+MX+iksv/Xnxb8qOOsSwXlIt6yqffsagbZh8+qwNDIEgJxGg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEYdd6TmO2I7QLQDQjW5D3mrUYsANakrrc7rP7jDGigRjprrahL
	/n9GcfrI7ZviwqDU1E+I0+IJ1MpHN5WiJAQpht6wgPyrbiVS+d07+9T2OHHpbOa1l3T29o3Q9po
	sUA0C63DxZZuJJtSQTTd/fxTqXQQySiwIeMHMOxm4W38mKpbueBFEiGQICQ==
X-Gm-Gg: AZFdTZfO+5hGQzVg8HTjb9ZFjASUsE6Tb0dwsjN+/76z17IRj3uUlj2puxReZ4c5RLh
	ojiUnjohrjnkGVKUrDKWNhQ0MTeGwFBGOoaXVpmHPPW4eJkUh/dXlWFvKhWA/mhs65Zm6KcMMM3
	w0olYO8o0IRwf1p3+NWLtMH/KsQGFJZ9tx6S7LWruvar76nAhozJW3LUjWlPccF/66WgkJNzPUB
	BCtw2Yw/sjF7aUIxEuOgd20rNip7NB4V1kxEVfnuozWu5dpLQlP5Qy+QCSdKKu+Z3cH8PoCBXh3
	JMOywL7gtIdLUZvbVQgiLV7blMXJHnKduzKzCRNWVjrqT0k94BQ8JwiwZKA0sW0MDHESJPSvra8
	VkXmuwLcFOzeDgtoSMSuSuD1OUtBeWFfji6skZtdQg5dSksrsYjyC2jjJooIR5csNZOrOxXr3iO
	2lheN01/Uv5I8IBpTBqWPsSkjtwJATT96jbg0MBbVRVJ6b2hjBDAoY+2Q=
X-Received: by 2002:a05:690e:13cb:b0:682:8de:519c with SMTP id 956f58d0204a3-6820eba1a2bmr1670348d50.95.1798039469101;
        Wed, 23 Dec 2026 07:24:29 -0800 (PST)
X-Received: by 2002:a05:690e:13cb:b0:682:8de:519c with SMTP id 956f58d0204a3-6820eba1a2bmr1670334d50.95.1798039468449;
        Wed, 23 Dec 2026 07:24:28 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94a6e29sm5730009d50.8.2026.12.23.07.24.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:24:27 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Fabricio Akio <fabricioakio@gmail.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] iommu/arm-smmu: Fix interconnect hooks assigned to wrong impl struct
In-Reply-To: <20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com>
References: <20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 10:24:27 -0500
Message-ID: <179803946763.33873.17570688648482780350@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1OSBTYWx0ZWRfX7xnsCHx1sCjb
 LohbxFYYgAekHeDehQolFI51Cr8kZrKUOr0bB7fy5unztFGO4qp2LX0fXBNXZ2+aKHOREm1WSTE
 aMRowHzXURLfWk3ZZZ7pi1YOY7PcqFIDXdATel4mZKiMkULI/oBariGQrbrn1WqH8G9h8puRyKc
 PFvlX1BVl3qSqU0sSWMEYo5ryKjwlM4NMpWGFkq8w83r1gouCTsqMyyPyVB5LltVGl4Mz/zYHds
 393ligjGD5TjV1tOfJ57uCKJY0NOt+EXefz5AmQlrLKTyEwNloZhmqMk+35jAeYO4LHBscZLRcJ
 wWW4lbswCTP+HxwFT+qxU/NyP92cKMAh0MKGvSR3JjrgODW4gP/8i5umYH9wL0OR5bZY5vope5W
 6Vo1iZVOa9j56GVBlQ5x9pCiaen94qCEIfSq8yl2hBgZKZ6BGbVZ0iNJyfjD4ukHk5HUjMAH0n2
 KxhGVDfcwwByg56z88A==
X-Proofpoint-ORIG-GUID: OJnZAE8fvhGJCGmKsgEDlCl2cL6Tw8S6
X-Proofpoint-GUID: OJnZAE8fvhGJCGmKsgEDlCl2cL6Tw8S6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1OSBTYWx0ZWRfX+qgH+xtvwSWT
 7HvKLXUgQVbBUNup5HDZ+jN/A0+Tq6sH+ndIVWOX1A0gIPvaZEpZLbjdyprFon0jcwtIT/QLQ9b
 O/vsKgPwZL/pXTD+BAPuNVFHzx9b03k=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2be7ae cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=JDqJr-3GTbhpcMmxW48A:9 a=Epx66wHExT0cjJnnR-oj:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1011
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230059
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list

On Wed, Dec 23, 2026 at 01:48:42PM +0530, Bibek Kumar Patro wrote:

[...]

> Move the hooks to the correct struct.

Tested the same change on the Eliza EVK and Arduino VENTUNO Q running
next-20261221 plus your v5 device tree patches for the two SoCs and a
lab device tree for EL2.

Without it, the GPU SMMU never votes in 20 runtime resumes:
https://lava.infra.foundries.io/scheduler/job/741784#L2025
https://lava.infra.foundries.io/scheduler/job/742029#L2225

With it, the vote is set in 20 of 20 and dropped on runtime suspend:
https://lava.infra.foundries.io/scheduler/job/741790#L2042
https://lava.infra.foundries.io/scheduler/job/742030#L2253

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
