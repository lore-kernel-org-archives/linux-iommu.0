Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600062;
	b=GES9uBkmVSeOxd2qs0HtnfBp1MO2L9rDFg55uogts5CWpzW15ny3VJF+tjFs6EjgVvnE
	 RljQNgNCbhVLjhZPIBupg6T8vnuqS9ZQBJ4F3ACRbVkjAEX3gSKKDJki1HFsfa5P39+DO
	 msTrgZdY+NypaD633k8UV7Mt+W2u7Dm64PYHLPHOO22f1WECbdheYuoGDvKScdDE1scXP
	 Unc1Ana7LI+XMrt3QkfrI38on7HtrmwYp7XfPzmAZPEKAxtnrVa8Wsr/Bo2mtzsR8zOXr
	 jmyXuJ1Bn13jMi/5lhMp8U3Ym5tEQwOQ336N1fSJ+HsLdJ8fhyVeazSzTXLSQ9w5MUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
	b=5ks3b3tZOclf3Fe8ey886R/XDRIg0jUXchZQNUxYeIbw7RLDWGSq2eUUNTHjDKnMtOo3
	 pzKN07Qip0ltXyjMAHsAwaM1wd0t84Skj0ptgLwqj5cDSbSvvkI46/KV+eyw1kkBHvGjE
	 FwI+R5UoEd6OiCBLcWtgpbEskS6deUTsbccP+fWoKZy/MltUWhzy4q1xOVm6fdtAizAb9
	 ajCsHal0dntyDQ+78ST86wKwXvC6iQKDwOGDAsDyGfKdXOBY9xQnDhxtkVczzJMVEO48K
	 5Cp/pj7aaZBlQu/I8CtRBtXBR1WIXUDJkYOiz+AMjpUCQbchITtTfaXiPfQljbNQpNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2PlX+Ve;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CN2e4ETe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC31606A334
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 13:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC31606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2PlX+Ve;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CN2e4ETe
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg7441084690
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 13:21:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=; b=p2PlX+VeIaqGn4YX
	/6QsyPCMX7Sj4LmJJawSLvUImVC49CJ3NyFV7nuLJEINBUjWqj14Q33ZdyDX/RBF
	Ak3yu4N7PzcM+71jYB6GwN8D8EjD6SsKZ8I5JNcqLKHahp3o659mt61XTKcdvwk+
	APfpy4TTIXcEUfKndLFSOJlU4rDdJvuvL7Ae28ZHowG0FYIGCbVfzDCXdxUWrGFV
	bK5fXJPLq2C1YUJ7PZtGSqtdN2zk0KU+QX7ezVQhawwhPboA9xj+0UoMfgjAfusV
	cZoZsS/3O7D13xHT0CHXSFkO+v5qDBGkVNWYZ4w+xcKVT8vlcvHylRrjMCf3mmQY
	J/kJ+w==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbvby-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 13:21:00 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1a52f8cd1so101633e0c.0
        for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 05:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600060; x=1798204860; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=CN2e4ETefno8Xd52XelPfTMxbGEm5X6jUIw/KoWqliVFXQBxXnLVzMe03nMQeJ7kUb
         WIObbb55MneJwZPcwynQATTF7VsbvlZIXdk01u6ncuscN7sowZVdi+JDcJ5hoOxHJG73
         DCFTTenW1pY3LQNWmo+EPpHK00dHBsFjARZMHMKEMqXMEOKr/0Jvg99YMsUNotMPEj+J
         ISkEtHmCJgkyZijwgvvXdQZidzBE5oQJs0RdPyG6zTwX15TEY0jehlxn3iIdkgPIRG6U
         aRaDVr8CDLiMBvoIYURkqooeQSQZz2ZuWM82YiWoKlugrwj/cZdfeg8A6+Q7R+wW+ofr
         h5hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600060; x=1798204860;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=flGq4AlMNvOpsdMONxc6j1hVc6u6cWEfMKjcYH5I3IQNVneUST8s3GHC5gEGhtKsNC
         w5bRCGAPcFFsJdHc3+dSGOh6oCBLaTeFqa3bB11qPraoxVTJHQ4nUzEPt/6vDac3Rlc6
         geEgFe3qAbrN0bQBWId2BwJByO1mQwZ8xJ8SHDh9zhMyG+lCn9SPNyas1BnwLJbGPtAO
         UVdT7LyyZWxr24FWpDbHzTDtrCGeGOs8W6ba5O4l2CN8xHO4QWSDA4j9Qr9BqeiNasQK
         f0NwGn0PxXRS3Jn3b/M/ok6e2MVQblS4WSXSyn5mvbik4KjA6FN51xE/4ySu7STXn7AP
         jttg==
X-Forwarded-Encrypted: i=1; AL+hErE6Zq+KKyFf2PNRdoCPuPtwN8BlwJx3MTiPFdAgpYY7hdVoQmPvyf67D8Jvy3YtSsydBkScCQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGVoNvxeQe+zI7gcURDcipC2h57ZpkW6J+H5LvMNus9bqcZvwBF
	74ZoWQK0Fa0J+WmbkHuvfah+lSScXLEU2jYLpVXvQzI+wgqsgh/K1k9SOL23qX7PHRBeZ7NdJtZ
	4upzOTmHf7L7zF/Z68GKavlMIYsZhy2+lEw2rDul9YIRLMrkbgyPCfOGXHw==
X-Gm-Gg: AZFdTZfXpPPxN2StQ9zsK4MC2gSkuZL+dOxrJA0KRQOe03tBr6uLQb3zPWxQW6FC5oe
	Kb6C90/Q4t0B1QEznglWdAqEzwHyhxFdlijGSEA7XMkGWEnWUhf2L5P25lWkH0KKQbixnIcz+u6
	jRiFzmq25XUJNTXUjAbkn+AbKn1JJ4hcUj+uy/DmPhX/aEHKErr46F5LqfSYJSLBSYjvkcknSYG
	6aICEe11mDaiFE83yss+i+lGKXgYgOnONVAKhfNUNHMHO+n2OL1qHbHY6bMuv2ga7IRM2PUFlQE
	hg4ALVOD7+x2mvwXE6JSlNeRpE6N+rle1H2dBVJF9ouEuIC9uHN4zDTq206ECrXBHQpqyLDZwZk
	1+f/uPw54CEwfx/IDw7tlFQYy1EnCi8u5ixT7AzaG2DyLKnYJaLABB1Ogil1+oQ5dWx/74qEesH
	FijpGiFQ==
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786908e0c.5.1797600060240;
        Fri, 18 Dec 2026 05:21:00 -0800 (PST)
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786860e0c.5.1797600059679;
        Fri, 18 Dec 2026 05:20:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cadeb9sm267971466b.7.2026.12.18.05.20.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:20:58 -0800 (PST)
Message-ID: <b44270da-035a-4ac3-b589-ffc420f2c682@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:20:53 +0100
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
Subject: Re: [PATCH v3 23/23] arm64: dts: qcom: Add OnePlus Nord CE 4
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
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
        Krzysztof Kozlowski
 <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX7BFZVlTx9e7Y
 V9uuYvjo/JsjG+FzK9PjfhePeGdfXphYiEpMYx/JEbfHthT7fzb5421t5NaAjelnwP9H2wWL4VY
 J2b1VKaaPYgn3JMPO/KK2XnNJLSxNr9Ib7uHk8qWcWybasZ4ZVeJZNz2C3qrBiuDuoN9ytjHEuD
 BtcWIfhbCkQNMKVJYZ2s8MYwKByjBrosdejYGCJkh5chIhLD1MCQjfKE5V4Yj37Oaul6wFA51cS
 XVGcnQLjeIlUxeIfVHo7BtVPUhJ9NICMN5Y9Q4m09jOfiZqkhnL1V2+CstN/MnnyAlazG6MxHCd
 z2AuMTLRcHTJuKvJqLWCy9jp+/XoSoKVPNgP6L8PIU+gWZ2MwF4pqz+MmVMutF8IJLG3IRcjhu8
 SIM0XY5Ifg8yVIE5pbba56I+/fXk41mmQCftrW2kvFz1JJlWouZ3ZSp2CG7tlX1Zeg/bxDM9TsG
 U266+IvWS5lsxZc5pRA==
X-Proofpoint-ORIG-GUID: SyPGyCRuvoMQrPRPeLw6Aaw9ZAF_ZW18
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b25333c cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=nBubgT0UH4RciWPBCZAA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX149/Me4gZ3Qn
 5DyotFH3a0xhGpZSN/5UWbnfMvBjANPf7VZFvSjO+i2H1FI0QPv6J1lDgXAsUea0Nw+8NnUswPt
 iU2f++S3kwnV/nGi8qFC3s5Gt6ANxHw=
X-Proofpoint-GUID: SyPGyCRuvoMQrPRPeLw6Aaw9ZAF_ZW18
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180053

On 12/18/26 1:25 PM, Aditya Choudhury wrote:
> Add a devicetree for the OnePlus Nord CE 4 (CPH2613, codename benz)
> smartphone, which is based on the Camano/SM7550 SoC.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
