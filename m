Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337980;
	b=aYX1oWgzZpiNzZbkDVlqXEuGi3VdO/5uQAs1KjzVZtmAVgjehTum7ueRK6dFfOB2JaAu
	 LA4m/oVjCojbNdpY4yvDMZO3qNI2ZW/sijXW28KD/G6uXgxPxz4a2AeqC1aLz1pPJnI5L
	 /RR2G8BvebK+GoPoKfYx4dcFwcrX3tU+o5fGe421REkFnNgTz6HcVGww0OIDbX2nk6HOU
	 NKsG+woInOjgmJHavzh75DSx+MUWvkHfYvZDs5tSW6qb71Pn4Amt03s3sI2gNiItgq6aK
	 NW7dDKiNIet2eSEGQYK/WvuJq/TCpFhjmCOBIMJHNamONla8FdACDhXOR3IIw3Y9EoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
	b=yYfZ/ybFUqhyB8Ft7xBDFaB1fs1bz+5uV4U05FFrf69OtQEgVdFqjqF5xDdDjl0JJxg4
	 XLtDmrbC9raybYtWX9Zx3g9zyNlVMimeg/DTYdst4yQ7NeisPrcd3godZm2/VfgUjF5kr
	 YTbqXnimtOJhftoWFgHYvkZi82KAQF3If+XA36Ejy52qVuVpHdPwhw4nc0CtmsqYUgLgL
	 0DOs9Sz6hpy68BDp93oipRelL71cqACzkyLFwH5PPYg0y1XSBYPn1lRXLwMylMYmdoQ0x
	 VUGHUm701IUt53PogoxeUKq6hl7S/B5Le1MCW5AwY6WVrmhdUPiqmrSdtfDkHB5xvmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="H23YTIR/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PaeYEqiO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84F7606A327
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 12:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B84F7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H23YTIR/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PaeYEqiO
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF99EZ04125741
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 12:32:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+O8fHpVASKETdW7FIUqRngjL
	gFYD6K/LjrtATzwU24g=; b=H23YTIR/AzLel2hHTrmIpVEs9HGo+FPlnJv5cWip
	mg5Xia53RBFGIR23sdYDzhGnATdZT/XB9ThQ/6w+tOTwX81ALtSjzrA0tWls7s7n
	gDArSF6JwlrguP8jY3bWzeI6WuYz8L0oNI/aT/IezKDcpe1LA11DatR0ZElOMk5D
	2q4WkWKejUfTz0nPIExw7CBglQsmAbW8zuJ89lzZaey0QhDxNQGEGUXueCv+eWlC
	CDB17qAzSsNTkXiMkS3GBF8axsbhau7ycapFcGKnXdlkCdow/FrBHwQwSsrODp14
	ImguY1q1XtbDPjE7uamZqVmHebvrkRv6CgKLSIU3Ewnspg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2tfw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 12:32:59 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2ca2a4489so76470137.3
        for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 04:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337978; x=1797942778; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
        b=PaeYEqiOIyiIHPWxNx5qqOoCaLW/MPN8qbv9fonW/bTYlvcE73iTeWQ/kxaCexjmHT
         2uPS96btE8gaB4b4/Eccyp/8b4eswb3ArAoZ+tNmFXurZFGeU2PodK/WzVBEuD5HNt/E
         jsWtvYstKvcFsUcagAFCWOtykg8xHPwvMw4Ru2TVb8r+l7QoMlI7LTSKvgY1m0WtLuq7
         erm64GIz8fQPqwa3Bsg0iLRwKdm1hRk5xlHUjx0gdseGJ7bs3tPj7FvVtfWIJCee7nvK
         TQbiLDbkjh8sRpMddS5nOylnOOeU+V2pzW1R6kNARWvha+YZH1qGI13QkD//KjIOYRVE
         L8ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337978; x=1797942778;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
        b=LBqo6lT6trYlttweZGE0Y71E5Z2gN0lgITX7UCMwe4TROdr6EZJk/zE7vaiGTE4XB7
         7xn6EhDl1jurtzog8hbZn7Cq0wVIhlwOCRoxwLFvxY8AOzM69A07ezYUmAF7cMcOcvai
         sK+uZt/QkteOoyRRdpiFPcPSY0QznPCLHCgp9wL//0HIbk4vWsD51ZsEPSIVAGQCmcAq
         nE+Y4rIK48c45RNUK9TBD6oHGmzMkZHZVgjCoX1tVkmvcu6drdZh5CRblYQmXJOkKopG
         A3CBXhlWErCcOvtcZtG4DIgZwVbO7MFyE8CVlkAE3+OJs+GFawxYpdxUFDzDF/sN9jso
         6iqw==
X-Forwarded-Encrypted: i=1; AL+hErH1uYbwQuJ5xljjJAjyZHrqZO5amR7vjib+RqYVYF+e8ECpMLKyNElYIU2bgjr/r6MieYyrHg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGdVmorMKQhYXJ9dkui1trdChh/nR3Gk8fsnePwSTz0iaRdkqmd
	PJCO4caCwQ49w1IymPOyvYiGyUsw+Ha2lkKF3g4mpNLo9k5w2sds1+yXUR6C7wOBzochbjNDzpN
	hh94raYKOJ6MSk67hs9JlPXfW1mCswkIEuqgyyvF+TkZwwYy36sPqXP9viA==
X-Gm-Gg: AZFdTZeAKoJttGffnJAqZmbdqxSbjDyDAi9aXm0ilgXPgxcPzVqSBNrt0x+u+Z/fqV9
	hXKNqcDqK/dbn60DHNJisKk/2c52D7PkFrOfDpOq0ln/4+a+zvQRXFWdb7WRib8LBxk2w3L3kY2
	u52iIY0SvkasBzavZK/Fc7FfBfOQ56BOs745paD2+q2OBn9q32N307Cjof794h+PUhKSlka6PsR
	unzUEdrvtBf+lZA/++hQ5BzheD4IJnOR3hHCgvunptwojAxgUUElsIzmTGW1VDVc6XZxvTiUuQj
	NeuwQzbmChNHjsWyIwh0cuXt6nQEqrOBvPZz0nbjh0m5p/6zcFFLmH8jm0DbvYf/MyuPGq8ATMM
	mhvr2X3bLDxjgrKV5jBFlwp/FPY/NF7LzIfrTBnfbfPgCqbnC4C3zIWObfMN8gMtKMIDqmQiQ/g
	==
X-Received: by 2002:a05:6102:578c:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7db8e181b37mr4454346137.34.1797337977778;
        Tue, 15 Dec 2026 04:32:57 -0800 (PST)
X-Received: by 2002:a05:6102:578c:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7db8e181b37mr4454323137.34.1797337977181;
        Tue, 15 Dec 2026 04:32:57 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5815sm3299426f8f.24.2026.12.15.04.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:56 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 01/22] soc: qcom: socinfo: Add SoC ID for SM7550
Message-ID: <gknv6okhmi5cxkaghinwfzbqhhp3q4zob6vxjskm23c2qgutpl@3d3zn5uksqau>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b21337b cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=e_63XvbMukAsnnsCD6UA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: ABaNeERP4G5oGyBGNcZxaLkz7ZzSQomY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX/XcN+x4P0/6Q
 hKDJPRMup2V5GhCyfPfqtjmlUAwGpq7//6C0rYLy3A5kVF2Bz/IP8VzMygxl5SUd+cnc7U8zQrR
 WYH5AnrB1OqD8dI6rz3h9fmweBtCTJM4F8X1UZO8C63P2acSBpzmH62n2HskVhVrWsKgyIeegjj
 ri0Xh7AD3/KoCMqtczTv05T6dILNPhAUggCRCojBLpBc/BfRqp95brrnk025pDORmNvlW+Ur8kP
 ozEEus+4PLQ4qKJyAg12dUTIp5Ttn8KE0eanjj3MgbR3QG+a9aeuKibHkCW6M1UmXVQ33rshZCd
 FslsJdgD+iyxa1p5RFlmgMmhM/l7OaA94mltAMXLi89N8r2g6Kx8SGv0+HweEcL49fR8LUncq7q
 hki6+AjG9ScHTRO7ezKSpXgGr0VO69jZfyZbwLNaPf5w0Vs498n0JW/hPpKF2QqqYM6BgYKrC/j
 7WGAZUbGXPNz1nS/Z9A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX1USQn8wLZdME
 4Nnt1FDarAcI2xFkEY6MAd2fix4UZVAhI2I/Cv+KBalDRTeAoGwtEyAkS60tIislMMC7sZ0KPyd
 zwYBFL83yMnwFexMxD52Vo9CyddZkqw=
X-Proofpoint-ORIG-GUID: ABaNeERP4G5oGyBGNcZxaLkz7ZzSQomY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-14 11:06:19, Aditya Choudhury wrote:
> Add SoC ID for Qualcomm SM7550 which represents the Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
