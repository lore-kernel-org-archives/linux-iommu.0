Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337946;
	b=tkCt1P6Xst6Ye28NZJ867Y5V/MW/ldEpoK3uUukrxVXfBVZXof3AG7LJLOQwox55/Z0+
	 jg1W1WkRhObMxnuKTIz1J4NdslFS2XrulqL9seMKmQaHFqFF0JJNaM1AaX3ObPLwifkqn
	 TRyMwo99XnQk5UdxVrE/zjSTj/k1DIKEWMk8Uu/AGoJQJCXX4swQioKE4kjvv8jnzcn4P
	 Ia5VsvTNv6DZZq6UOuQNMAY8Gdq8FhGd0pyMOxgkBKqflR0Babw2j11LbrDAGe+39GuA1
	 uJOP6uspICn7PtyQ2jBxHpwYXqKq1ZHtpNvWqX0bFoarB4JPo4FmbQ5qfVhqriUhVLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337946;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
	b=4ZK68V/fddtR7UuFyqS5L5JNxiaPOBmzlQpAuVI7G4OsmH2jUJZOgFRMUf6xVqmzk28D
	 dvpU4ql8Jci0ifVQ1pvkHmEN09Du2UJrWxRaMooCXZ1aNnjnoL5QASdyVUGW1Mn8a6iu8
	 0drG/LCyDOCXKYaQewx3zoVK+zTlm8qJs6fe2mlryvjZYIeghOjrubMKBi73jtcEFUeJy
	 U/KWvo6KxM91IEt/j4vuofmOCs7HwUTAsbRjlo6KS6m5eNAszw581n7MWw6fUwQ8cP0F2
	 3/v/cF7gDdJKxiHJD1AaPhgyt/TpcP++xkr4O7ZSFYfGDsoZ/4MiiNOnzpZc3OatpUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkBtM9K1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jMCplXNd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DAF606A327
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 12:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21DAF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkBtM9K1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jMCplXNd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFCK6HO2477440
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 12:32:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=jisOBsymOmWfueR91NVJcgK2
	g9PGVKffGZMmZe1GsZQ=; b=MkBtM9K1HN0KwcIaIOhts5wpl44vDRmZIzbpOdfN
	sOlP8dHuvCH5W5KQhbzR+Fu74qr33UAe3ieZPr6fLvwfJyhHqTc3tK1btIg1zWL6
	adqZr/8tdJvw1XJPLBta9g0ipxCcoymxkuo7YRg3xGDSM2/iVMp18ZCul9OQyxcG
	qlFqF8F+BT9FBliK4qpnzwzfDFEii72or4KZuUYVuMr3QT11L8E+M1I0mXEdzDlp
	6+6DoM6N/3VRdAX/Ir2vTVnZhwGlHLsz8g+5Rvx9HCXv9CBQuLMO3wMVTi6bN/L9
	M5VMvGpKXCD5NLL4OAqwXJGrn4R9+XIn+PM0ew4hQzOppA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41x7h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 12:32:25 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f016f59024so187894e0c.3
        for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 04:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337944; x=1797942744; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=jMCplXNdh67Ee7UwL2jAih5lm/iyhxqYdCgOo/okK40/KfbqoSEFV17g2C93jRNe4E
         Xz5bX7K4QjuJxZTcNFoQCI/D748iQoAdDwQtgdO38RCxwIuvXH2bsJ9e3RhHXq9t2Njx
         CftTMVQUOGCjlM//maJvZ+uAlSqLukabIiVL9mGGET2LEGVC8DwuSC7CS5wxLY85vBoL
         eT9/a617yPg27Pf81Sh4YbjqyP2vnAyxJH9lBGxd3AGrRg25m90qC0rMmlYE7SZG36YI
         92zLNMFB8ibBI7cIzgwj4oe90HsrlgjdgS4Yv2ueVGVT9gclvGNh2zFhBv/F9cc+PVXv
         8g9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337944; x=1797942744;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=a5bxCHCCRPoOGEFI4iwEMMIQ0UJibesiTRBkAsRAmhlKHFk+k4zJcgvGdhCSlXMI7X
         RoKEiSCHNHgwnvhtaTr2OTuta0xb9MXLXd8uZnmUtR12kwQBd8LYTcxaTiMtcsj1gaaW
         04xdrMJ00cMCzkjet0ile6tF3Xcx2DI4aEejXxdExR2ujG/I5W+Yz2MHVv4TS1z0Zcin
         4U+Q/mEnj0pSnRwFO4+Hd19mgVblcU1jcCvViwyavEGj+It80asCllJH2wv+T2dgr/Ws
         fur9VWF7bHYmJS5fRrXfEc6bUUFnnkcpdHSvYKXSYy8wFx3QjgpVRciBdwx4uu5louTP
         sg5g==
X-Forwarded-Encrypted: i=1; AL+hErEufv3t8g4I54tPZG/gMKm0NJOUKgvsG9Ds8SccfheNna5vjL9MK67Hs5UV6w9lJq02jqEwuw==@lists.linux.dev
X-Gm-Message-State: AB4q+uE2kYjczUSNjsddpGGovg256g/tYaCRtS2WnRULgcn/xRcGuvTB
	aYU6Vgb3TZRPdDzVBVPmqka1miVwUJ5CjzVc8vi/x/gA8cYUP/xgn7JxjFQFAUyofsPYgd+S179
	B8VZUh8WiUvnGwZdLO34VfQKjnRcAQqm/wBKcIaoLyhqlIqaiXCBWIXPDfw==
X-Gm-Gg: AZFdTZfOP77MozI9UBPw1I6JR3x0Gk65yvrbRSn5qoHqCpNafwSl+jTqZv3yvgA6mtj
	9Qk7OshuO1xmyr6APUDTdz/Ub93UkENv0I7h45cas5cRvpdxBoHje07HxIXj3X8idG7NqMbcUZ8
	j7MJmt9rnYa10MehvmMPTkvuHuWY86dftplsB84a+CViDwkLR/rCmkweYxrpHtpbhkR3twGhrWb
	KH7i/VU5EGkNN+kdOt0EzoY3iyZ8qP/WWB3QWshRnAGGyFZnOPkPiB8MNxDA+pEqwLJoagrrAd8
	HYcwLZUntXLTDdZb+1lOZTcwh9BvuRIyGknTVMjA9lxuxC/9Vt+ekPOlAx674KKHcRkljAQ5Ak0
	6H8hrV44s+bMDFxH+F9xxMHfYqaJl/IW+uY82XjCASoiInUlMUwvXrrMtLCCt59VGygkwkVi9VQ
	==
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152239e0c.1.1797337944061;
        Tue, 15 Dec 2026 04:32:24 -0800 (PST)
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152226e0c.1.1797337943508;
        Tue, 15 Dec 2026 04:32:23 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm3695339f8f.10.2026.12.15.04.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:22 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:19 +0200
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
Subject: Re: [PATCH v2 02/22] soc: qcom: pd-mapper: Add support for Camano
Message-ID: <njofoi5kfadenksoiz3bfov7qjsy42fsjmxsdywivtpneilpjc@oqbbersdvuef>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX6n11TkOkFlwG
 75UehfwUbFPctUWYh8JHOml5s4LeoQI8CTvGGNdNMqJ766zH0echyXkcBGXk4ydtl/dMce8EgSf
 xD1TWc7xM7Uvdxrk9+4B5QjPtYrq72g=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b213359 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=pcp_vEgg3rxU9ewbONEA:9 a=CjuIK1q_8ugA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: adHnzsZyZ-pZhk1ZtqHo-Epz4HNcT3Rs
X-Proofpoint-GUID: adHnzsZyZ-pZhk1ZtqHo-Epz4HNcT3Rs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXy+9lQJECei2x
 tPHhy9INaIEaM7yVITCvvH4XRGdjgEyj6BPfwlgTEDVmdR40oTKs4r2ZvInxzUYChfUh8CPUPNT
 FkqsOlv1ZdNQP6zIMYfFloFe4o0AGFWyAx3vGyoRp66tDryoUqq0lcGORHR1s/IOq25x9MCLzT/
 NgPDWkC7CUzYZ8Ygzip39P51iaQTw6HYSea00GzKfCj8t1RNusBiY9rjVlucsbsV/qFuk8hCRC6
 VFwRv+hWUL8bohgoSsNXYvPDqtIFrQEi+S2jiHSiSVlJtXpE5MDhG4OKZkTk8temvhFkwRwUg3C
 OM0HcaDSubHmivqha2w/dn0fYTPccksNxgfhVIZ5zVo2kf7SifyAVeKRyr6tHJxR5fijXPnJOgd
 9yU+y146c8yzdJL3HP1GH2/DyvEkLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 suspectscore=0 malwarescore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150049

On 26-12-14 11:06:20, Aditya Choudhury wrote:
> Add support for the Qualcomm Camano SoC to the protection domain mapper.
> 
> It has the same exact protection domain configuration as SM8550 SoC,
> so reuse that.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
