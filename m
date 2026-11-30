Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040567;
	b=IyYb0+evTm363rj54RNsu2oa1h1iMONAFFCvKXKi/zUfqoDzjDAvibMfthi/K2GiuVwp
	 TwnQzEVy8WydYkjUkYAtLrvnJgZaZRkf9Ylp5DonZSJQjXJjqTGYJMDj6dQj+rtKC0ydq
	 efhJturDp/pQfO3SQdt+B4D9BhAEvCqNTw1eNyGkRO6K9RelpC3Abztv2ni5zDTP2hWYx
	 jemxvGpjKjl2BMmYSbjPXdkIHAr5rNAxkNdKQY3TNl888QXfp+I/+7d/gUEIz384cgcOF
	 HYrfGH3u0PxCGYFDUDn5vkwnFBj4TuwQGWldpm1gFq/Yl0Yyr/Gfcazm5GOmAaOKJOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040567;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=;
	b=DZS0QheIC/cT0D+R27fCZ3pLeMgHD4pOJkpWcl6mJNwpdkdyNe6fXJxQThhD/tS0FFnc
	 L02OJRs1bS7PJgOogwIYjp7YdgrctKNkIiglyiRMAwQaK0M8WKA7tuAjPgVWYwdrXy8Ay
	 HWbJButhNDoCqYhiRUxy664Q4RbeBnT6xe2zpIiIr1aF04q3wQYNmO0YmrnYb1SsjLDJM
	 IE35jbiueQanJXtAKX+UFV61+yD0QgvfwVJHrIYfCcXz2+Xl3AELUiH27bIozYZyYb1jX
	 RAUCI6XMY39B86xNw5z55KxlbEVYUSVKXMOMumaBimE/qyWpoMtkQXuyh/6uwsLzGDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PPDyInTz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GU/CsvXr";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E3A606A68B
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 12:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60E3A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PPDyInTz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GU/CsvXr
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UrH22375762
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 12:09:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=; b=PPDyInTzZ4KYpsd3
	9wrCDfJP8cbV1IUtXe07gMv5Wti3lLnNqbj7Lu2bM0koYFqjWtLW+SJdwOMhVDwY
	3nRCPGqaoYYemLeNtfQL2PMWT6oFWeJS/wxhOVC114tqiCIBfo7GE+m9yRB16Fye
	wsteg3VuERvekXWfsCavq2s2OrmP3xOKWUngnfM5n04Fm2T6/u4mufyPSKPY7LhW
	Jz67k0U2YXGydJ0gdcFNuOE8RAyJxWMA8fQkz68f3zOvmhF7b0OrFBlhrWmIrwD9
	qN/HYPAb81XYPkOJ0lqGsNh3YacVuNKNxJ/aKR7Pvz/0XmcaTYRMnXPSq8xYonna
	iKpjhg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0rpfh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 12:09:26 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93edac5877bso132991785a.1
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 04:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040566; x=1796645366; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=;
        b=GU/CsvXry+LUnSy9tMdY+UxuziJ8xvvzhZycxV0e0/rzijdlOag6BBAvnlFVb8tSWD
         Rw102fPLmu6rKYB8I1ze2UNrgjmEg+7s+2l39/8m76DL+tq8ySKHQv+34sX0Rv4iBWsk
         seBA66jcWdTXl1I4GFHMzJQcv66zRdovf4ZQ9nOpQ3aEmuJFH4SXyVbKHjnABzoI8giJ
         qu0Ai3DtPZZ76yXOChEdQLa0Al9ztMpQhfBoh9/ytAP7xs7XoP3phV8onnCPTYOzzloj
         Ac+rgtmNjxM7PP0+CMIkWD6FFEm4ZYShix8QBQPu6u6JTnq/Rh6glQp+BhQb9Gbc6c7Q
         Y3zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040566; x=1796645366;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=;
        b=c85P0jaqOzYXFOaAVzFQjsk5YgfwZ734Nwt0u9wV6ocEeF492IRaQ4YdxDt0cYSVYb
         bbvh1O7C8910LAIf26ZHXbn9oBppDA+c88jt5bi5lni4JHsaQX3/dap9DQp+InV+8KTY
         C/JaqcBAOqe/zqBKMXCrsKjeuDhDj84/pKx1IzsGxnfSPnwsZhKpipkrmldroGh/rxE5
         /mA95w7rSm7tu4+CjUqSmHik/+tV/30ivHIfcOGbHx8hiPRFGzFSyhGcqyDMnSm0rvAp
         0NJQZVNeVu/iLuNS7wiH4IwJodgHFaW5Nk/dmgJl6kq5q8V27k+p3hYmS4rpIE1jrgbV
         L60g==
X-Forwarded-Encrypted: i=1; AL+hErHqUKphajHOiBU32lLj1Y/KIt8oaPNWAeSDRSpv5tjJIRdnpsExx3tCk+jG8mjpOGO7k0kwbg==@lists.linux.dev
X-Gm-Message-State: APuU4Z83sHkRQArnEgfepw0zwj1MfQlnuRMs1AqcrTg52vpBw8DOh3jt
	tpTE1HX5dYEJ7XtQ4cCT9pm0CphXaUStFDGzQjdc3Mt26Vd0ibbFll8RK/f/y9+hds6YnmQOTaV
	U4gcBg/oO4Mrydkwc20pRTdiwREfQJa5cObYiUNHsjscKXVecsjZnaBwdnA==
X-Gm-Gg: AZFdTZe3bOpa8+tR18pqRS2YiE9hXAhlqM+EraNwHSpPCvShUSBwqL3xShsB7IDpYjw
	L6uGkAyuA2dxBo6fQHV9xvMhLGlX3BEuOmomsC6PvrgmqaC3aoZq3dfUoQhZg+sQiVH3VCxLH47
	CEHsN4oJtDiEezX7TocsBDEMY9sHvvl00gEG/fRZbjpU5fyP6PqJnEMv1gPqnQeyDJs3EAVJ1sR
	1wIt3GjD9h55GQUQJ1460KtMXdwG0wn0wAODZlDkJ4d/+uL8j/FchVAGW1EBZK3USLYbszGVSqu
	uI9UP3cQZdwvjXtsD5ADrqtOUrnB13isKastVPaKIq4jvazoYbPvgmLYyYlmQGex/q/jRUfVHR6
	k5+7fekThvpeuTeJAm+t+iFf0mdDYUp5RF2TxRCy4mXJxoSDIDKkbeIhtk8Dpb5Ec+SzE3B8=
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5534608585a.3.1796040565653;
        Mon, 30 Nov 2026 04:09:25 -0800 (PST)
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5534597585a.3.1796040564784;
        Mon, 30 Nov 2026 04:09:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfeda1sm1206494866b.6.2026.11.30.04.09.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:09:24 -0800 (PST)
Message-ID: <34fd1f24-0bc8-4b72-9544-ec4d74312232@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:09:20 +0100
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
 <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
 <20261130103715.791471-1-lightofmysoul@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130103715.791471-1-lightofmysoul@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: rVaxtPyhVPVLEMQhON-sjORZ3fmmkS6E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX0nO6xJ0VLdZ9
 LSyuTVkP/3h3pKKBrVAFEKOFWM6hJ3Bkw3gjjCL2KcR1BO5/L66iBIUVCJ7Cci+mNxqKsNsHkPk
 SXsGRhyOWuh7qxgELXgbIzagrEiRAvs=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d6776 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=jk2iGotJ2Xi8wipvegsA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX+Eb0xUX6HgLf
 4moG6E7+a+3oFaacXFcbQvhuHVS/A2vVU/RHH2t5hgQ8VNBl4SEZibziVuy11NfrK6GKyXOVutK
 rqgYNMDUgKHhaq/5/ZUPM3tgsSplM+XAu+bYiXTgeqtwwAzKlsAbW8lhf4vKX/k2EPPYG9HfSDR
 zR+LLxFSVgqE9SGoEl0aPe/Vtk6nui2EjQfUFAOebjzyr/IHimQtEJNQq4MQU6DtWpGyHQXKRJg
 tGQN6bE8+ZT+c4eMMg5QvcmjUVjxs4LVHx/2ROLde2B69g0K6RVyzX/HDSRpYleW7LBja3f+2aZ
 Ll5ms69VS6Z7It7xczkQgeHF4N+SQRKqCtogzti+xxuTDUymb0H+kFrjJb+4BL8x/J6C65hBeEK
 qXYih4GVtDOpRHdsUf9cIUV3vomiXSStpixW/fOKBcjlltnQZoE0zGRCbFUlhfTiUmiBavPy0sa
 bgb4g7nEc/3+Od4P5AA==
X-Proofpoint-ORIG-GUID: rVaxtPyhVPVLEMQhON-sjORZ3fmmkS6E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/30/26 11:37 AM, Stanislav Aleksandrov wrote:
> On Mon, Nov 30, 2026 at 09:40:08AM +0100, Konrad Dybcio wrote:
>> Do we know if all of these revisions shipped in production?
> 
> 1. The vendor firmware has r00-r22 and r25 devicetree overlays.
>    The bootloader selects the highest one that is not above
>    the board id.
> 2. My headset was bought very early. Its board id is 24, so r22 is
>    selected.
> 3. The r25 overlay was added in a firmware update (I610UEU2AZCI),
>    about half a year after the headset release.
> 
> So, I assume that only two versions of the headset were sold: the
> initial one with the Sony panels (rev22 overlay) and rev25 with the
> Samsung panels. I do not have a rev25 headset to confirm it.

OK then it indeed sounds like we should support both. Let's
split it up.

Konrad
