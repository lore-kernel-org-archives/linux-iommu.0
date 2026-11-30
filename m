Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028018;
	b=34qK3n1oQRwICijxJ8dBwCJUR7s8PxLpoANiufy2W/+8ObzYyvDbFuU6Xyi+sFiA0TVW
	 3NidZvr2PpCm93rQiZ3/Qx31RnarMMseSvzBYcidEI3qgdGPce7dt7Fq9UhQZVWLCSD8h
	 gRHu2Dm02Tgx37R8suYM4oG8BXYS8wIMdeKjMrgqsGkqs+c5in9SHpr4OAIGbUMrYvXYT
	 v8VDUlZp+2b1jCT03eTAofbc9fIaoCrJ/RJjlMw0r1RflAiZUEp65zictDdMjp0xeHolG
	 LDbwhsPT7YyCRwYH6PZPbLWd50KpDyIz4bOd2OHZWFtNKDx4xA212s1ZQyZp3e6n7Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=;
	b=Xc0OjFjJmikWzQO4sgVEu899w3qrDHx58oOQH8WpESVZXskryk1AKTYZBqVigaTKB7dQ
	 k/lv9/HThfp6dtHjuUTP2xL/E0OGg0Mgl3evTU9FYaMIBDJyTWfatYvak+nGMc+zgthp2
	 rPuRPLo9E6F7mS+2aPcQxWy/yb3OIuvCteqsI3YPsMJwv0JxxCgHgoWSYte8GvVISbu9z
	 VY2SIqS2d8cG7FvLvJeKv47NwfT0D+AmDaRMZ3zCxOeM7r5U2MD4UR0oi1EKrWcoCAxXL
	 D/L9DYC96oHWK8PrEj5pREOTsY9M2TeSGhHHon5U/vkuXuxewHiEwZMt9P404uoESRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bQOlEoy2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RE3Sb8ha;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA88606A336
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 08:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEA88606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bQOlEoy2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RE3Sb8ha
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GhdX787200
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 08:40:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=; b=bQOlEoy2klWIOKsd
	bVVRjwvL9Xeew0KgEznX86oo3m6sjG0MejDlMvdmGV3q9/uBwF1rQXeaAfsjyiZu
	q1LWyN/Lk7ZbzsvoAT9ljOp5JjK8xtFF70CpZdU4+gXcffWD4ZvqK0t5OUfZ4xH6
	sjbaKDoE/NLpE0rpy+PM1olMpf+vDaT/LwEBOJxDfhmKvfM1TgEQNkLC8AwhE+fZ
	boMh50AzhFxCmitovUaoJhntPQl30WPQYrnB+jCWpixpxOGC+Fs34Edicu1GU7mz
	rPqOHkfIudy/VWRzBbKj3rhWxoF+HayXOAuUlgMBxQN4843LY2rgapj6A0qnYwyJ
	xx+mcA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89d9dj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 08:40:16 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d3ad11f50so14244881cf.0
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 00:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028015; x=1796632815; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=;
        b=RE3Sb8ha3nfzxlHnir9c1DK8N8smbgz29HAx+97OOkCsnkuPaQHVr6smyB8a0YxiIV
         vZ544kBRaUY3+1iO741zyjquRPpGFiecm3/TEEroKEPvbsPj6Et5mB7wn09e1ONFnnB2
         kytIsDPQbQ2p4b1XkjYeBdsuTeqwaSg2PNzBClovCLAuZJbanCXVfilbsTIHv3ERb2aY
         q+xHj0we7UgAnsYSpKkWMEoWdFJrqR/SZv7c1VrirHZrQLf62Zf3qIRu0kFkPqphJ7HU
         FLpPMVlQ/Oe9ypxky0NkX9vlxvOcY5paKAq4NWcQ0kDqsSreHvwGWdBVL4UitS9hAtEz
         v6Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028015; x=1796632815;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=;
        b=C+PhBFkxSP8/jDBVZrSulV6+z7XheyKecpsOGIgAv33IjRnjhN/zp5JxqPc7Pxn8LQ
         j9udj44vO2xHAu7IfAjQWFguW+gigzQvfARPdt6k/Zsz/lEzvZgJolSytx9LGNSmM7jG
         hP8N1rhfZ6Ywd+3cIUBzhd2TCk/p+nbU0byl+AkphV2d2Jp7hCQ/hOMaEvCgE06NVwOv
         XrYOX4GomyE1eRDUhxMIpTB3+chxtHs4gITRyIvtJrLvEbqSptCjaRAaVQhbtrUjuksX
         zFGQym6noiIY1jy5C4NX0HcmVNlXRiFMfNm++tOGosnmzvv8S7fwHIaQupfFjn6kXHNR
         3eLw==
X-Forwarded-Encrypted: i=1; AL+hErHYiBfnDtO7SEIklo3RjzIo23qCrAPSPb7hc1B0eoTpa3u33ggjjebwKNMDgyETzYHC7YIGfQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9EgCF6SMKwuojrBtx+tk3b47yJoXt+0saajruhbgcmOClTinRz
	5cUpMNmDR229rxqFosSfQ7p0X6nJH7bwDzE+Wze7ptx9m5W4dQuhXrN5ZJaNXPPO8wox4HZOJzS
	hqLz9w46Wq0Fv474cSN9gc9whGisW3Dwcg9Ow7XwBVOaahfqodD3u2UZvIQ==
X-Gm-Gg: AZFdTZeiu3Ax50gkpvjEjQN/Tg/b3U/At634h7PhHcPtRJIFIznZoymbTdOGPuIKc5h
	Osh8AK7cjpB9qhqugKmp4636NOY0dT+4xKSusj6rle6ZKI08vULpJsy6LrkZpiUBDGSSjZauImQ
	IZO/sv0xjabGRaePk6oGGLAWRS93Ugmi+RKq1HL9ZUeDAWerAQslPmiWdz2oryWqkP5MhYtDOTE
	9NO6kcuOpsIv2iwkvULgppvv4qEGqtM7SeqHZvbGK6xtFLwRCWmFRCL1BBDE8Z0OtB8MfzJO0Rl
	vbrA0WoRT5nmoPfw3o7Z4nRTlxw33RZ4YYcIzhobu/X8YNAwGORaOJxMwN0C3B4+wuaEqVtE+Up
	3gwFTTuSC3/3w9z5PmXLqIesq9gC9++74H9nwhEuvrmNnH6/o+Ft/5jW2l8SsfFaVSvbiG4M=
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr580978711cf.0.1796028015278;
        Mon, 30 Nov 2026 00:40:15 -0800 (PST)
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr580978291cf.0.1796028014776;
        Mon, 30 Nov 2026 00:40:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b00117dsm1129622166b.80.2026.11.30.00.40.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:40:14 -0800 (PST)
Message-ID: <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:40:08 +0100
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
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com>
 <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com>
 <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com>
 <20261127231445.3623202-1-lightofmysoul@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127231445.3623202-1-lightofmysoul@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Mp-4ctgsaK5kqvAhN3_HPh8pHQgN5zpV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX1JmyfMGa2q95
 PwORzxuHTs5LrQETTqP9vgOE/MSDgRu+gfPYTdNyymFSODEILCX8h82P8ldmvcw7Wjelz/PpYKy
 VD+kf19qQKhDKsFNYPeU107HazRyARM=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d3670 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=s1-vNi7zKW0dCdZMMZgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX13h7ZiPdPwzp
 /HkLIaTTt6FShFl+46og0Zl71pWpIQj0mX+v1GdE03wzzNQO/OwR6A5zbJq8HCDkaRlnLpV99iA
 5qyCNr2MqVrC2igi7W0uXE5MJN1HaFt7YzdiqPu0AEYZ6mFe9fVsbOktFwrBrYxHAGpDsBk7QUW
 2s7Wydl1MkaQ9umCMcBfMrooBB7FjfoiEajbkBsJxt5ebfR0qOYBqxg2s8k8ert3V1NLRtwG4wH
 npiW7vR7ohI9W88QI8E3dOYD1OYe2p0nXLxmaLerJZYRoy8s98RwNIiCtNSNXiQGPRa8SHjN6JL
 eNP9WOhu/Ji6SiG8HAY+BvPT7sbfuiQa9luR/ydgZTJKaVglY5wwmn9dufkNnCP4eGnmroiSlmo
 H3Uk8gpa+HY30BgsDkSn32zr1weNG49ktQn9dT4unHckHFZVrpfzR2DeAdu6SAF2XZPS+d7+TvE
 RGHRAW4bmlIJul3gbCg==
X-Proofpoint-GUID: Mp-4ctgsaK5kqvAhN3_HPh8pHQgN5zpV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300034

On 11/28/26 12:14 AM, Stanislav Aleksandrov wrote:
> On Fri, Nov 27, 2026 at 02:58:40PM +0100, Konrad Dybcio wrote:
>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Thanks for the review.
> 
> I've implemented support for almost all of the hardware in my
> local branch and I have found that the headset exists in multiple
> revisions.
> 
> So, I'd like to make a split:
> 
> rename: halliday-samsung-xrvst2.dts -> halliday-samsung-xrvst2.dtsi
> add: halliday-samsung-xrvst2-rev22.dts
> add: halliday-samsung-xrvst2-rev25.dts
> 
> The .dts files will initially contain only compatibles.
> The real differences between the revisions are the DMIC drive
> strength, the display panels and their supply voltage, so the files
> will be 'empty' until I send my sound and display series.
> 
> Is it OK if I send the split in a v4, or is it better
> to do it in a follow-up?

Do we know if all of these revisions shipped in production?

Konrad
