Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831145;
	b=HrmIReSC8bAGXf/M/5bTlHnDWcv/XrmzA44dW4vw4dV7wxUNC3FUwkjMAYcg5gWhTbpt
	 pEPpJh/aXlLhOiyL/OKq5YV433MQREriQyC2WFYAbq7po3BhXL6rvE+uc07N/ODsNF0k1
	 y150eJIlEMFBZ0OGeJOn0Fyu7oG+DIz4kMZ0t0n8IDaxnIxk5N9GYovnTZv6uy1H3is6o
	 GmIeMFR1ttx+9gK+ZGJL4X1AzpzJv5vxFL0audo2G3g2NUW6L1+ZlCG1B2v4i3g0tCNYf
	 pdVRzTWpr6WBasWmbIfk5yWOkPAtkgMzB4mQdqJPEWBvX27IwHWwC1DbzAR5Bn/VOPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
	b=3c1BwHQSqedN5zaky4aTfaFF/ehzlOTC/vODQwqNXs3W6td5fippZkPJL1b89NymqkXg
	 GEVUIzLK+y1yhWVGhIQqaqR0ynLcXa9ENk5MImtdOWI/GLFz/yMnwAxuUukCSFLHSHrOK
	 C19yQ2dpNroFTjspAtsmq94rCXba6RRdUV6ue7c/ogZNjde4Qi6hYo4Q9Rdt+AtooY86z
	 gmFYzYGs/eL5vPascPmbN1JapDTdQ2ndrMNqKGFBRzZGNM1OsZFxuZOxMPURoS2k9/Dd9
	 b8WIkd/2HRlZ4hbuu8pwWZxzQzBpR6FizDGatnAy8JGjHSHeZCvRoiV6XxvlrAfJPhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XymdgO54;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RPrsxRw0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC72606A334
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 15:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC72606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XymdgO54;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RPrsxRw0
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASRdE3665745
	for <iommu@lists.linux.dev>; Wed, 9 Dec 2026 15:45:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=sxTGXALZJ7JENmVnMdzvft1K
	sGl7ybtEKAf6b74A10o=; b=XymdgO54A2+aPhbf6f90dxTk4IREm5Rs+uEjKdBV
	uUDgyzx+FBjcQ/ReTCIu1JutkB6onyiYTvJgUf0rfQyMZ82t3q9MUfSz8C/2fcOF
	8b52XlamnutyPWFuPDFLUDjlIoj+jduKz9hE44RqflW2pFOUdJTEsoYupoPdfcpY
	hlQqft0S68MsXO/NB/lt3fj4dJ1Km97Umb0H20oOfOHPbOujbWL8pPMhipO756s+
	LaoO326TgrDGuk1KSGYw4WEpmR4KvA7698tzLW4AQvYWlfBtpHYITUujYAkdUnPN
	Ymv80L6Qh5KPRg+z6hUowHVoyQmsEDfQlbefPlhDbua8Eg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9abg4m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 09 Dec 2026 15:45:43 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53661e036a2so19321291cf.1
        for <iommu@lists.linux.dev>; Wed, 09 Dec 2026 07:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831143; x=1797435943; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
        b=RPrsxRw0wvIWJg6/fqg03SskkT9XBE2+tHs69LDQ40gqrsvPmzfpTmErs/hRDubn0S
         JoSZpoVU1ZInVd0EiUtzuBsSYIFPUBelBfByh9P6XrCqsHjJ63zFWowvB+Y2RNL2ukKK
         fdT3W1RT4vyfZ2s38JaEfWxT/VyrJBFuRuizNhYiLvvlxmNLuibCIfMLWA1LbZ3gaTRZ
         qHo21pxeIyEM7MbnsDBjr9/Wlged8qYqps+YVglvYVfGgKBSfFVSF7GLPqroiBlaH01y
         bqPxnjzcDHADupF8wVtE9goURywPsuXXyZSo73RVc0kYFmDcROULXd7eO4/a+Gh2AE+m
         EG0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831143; x=1797435943;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
        b=PIXDlmBC5zqkJETz3X5inA6iDZlOvErkSeSS30Rw7SgpNa3Jo97hOlZLw7wdITh10V
         MT1QsNCp8lew5XsYcU/sZnztXPg0g6yd2aLyZOmB16GxEks6UediOenAlD9zaCP9hS0n
         ayeYUQl6SoLlQV0InJq27dLKdcV+HMXgx50iK5Zzqy+qeyYTA2jhQ1pH6jg1fcVuhjpv
         m54tAG9ZfLL8hMTCBf1MayZQ096xQKtc7y5u2Z5eLSrRprAE/M8ph0DxHFU78vidPMkC
         8Z10SGcrHdI/tV4OZMF77M+apf17AHSBKoWWxXFmre7ROtzPQO+u+w0eVxt+uRTte7zS
         T50A==
X-Forwarded-Encrypted: i=1; AL+hErFoX+G0Xri7gW3J7g07S3qYYEn43hLvm/wIDRsC3jz8VbQna8AKFXIQb8Wz0EAYK0D2lYj7LA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGHVXwx4QbssxUq2nJtiwEQvWyxZBLCwtXHge7sbky0bXvg9bl3
	5+VCNnFtBky8TUbD11oomhDzrRf3tm71h6dT9SWTVK6ynG4RrEZL2Ah9cIJRfpWbetPvV3Raz5U
	kF65MDJW8+t+/YKk+1SVXCT+c5mA718hKSLmSYrdqCPUeHr/oFsXfYmkueQ==
X-Gm-Gg: AZFdTZfITLKMTXWTh6dBYtkZu2ndw6em2jEGTIhxWz3PC7nBVDJrELu3pRyx2cEKut+
	Q+Ja2Im8pkNx11QWizB1ly6yqpFGh2byCWCnx10GrRcBP9TChTYG/TbEyI7t0V5B/AnDFsIOFCa
	yxqlcYmuEqatJynm7Txy00gRY7PyW9zuxUq/6uopa4TZmYE/2WKmsm1ye/V5dcr6JQ7xbWmrpz/
	8Hp10X2UkO+d6EUpwqgybdo6o3MzAY4Na+5y1u6ILiS9I6u8eSfULeXvhfNePiBZWuKwo+XnU0h
	godbJ5k0Jzm1pgt5u4dmhMrbtRnb8R1Pu86A/nah5fpzbEsVS7TcSQ9ntRhlz9ZyCyWY83Oxoaa
	7G5bEL5Z75+2ptWWwzUSBdXqxMtGrWNyotyWKMmnk28+y8m9gYdgB1AeMCJZohj300Cvm
X-Received: by 2002:a05:622a:408b:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55e7da50926mr41900231cf.46.1796831142486;
        Wed, 09 Dec 2026 07:45:42 -0800 (PST)
X-Received: by 2002:a05:622a:408b:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55e7da50926mr41899291cf.46.1796831141874;
        Wed, 09 Dec 2026 07:45:41 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:2e9d:5648:516b:2d75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed0bfd8sm51769655e9.0.2026.12.09.07.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:45:41 -0800 (PST)
Date: Wed, 9 Dec 2026 16:45:38 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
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
        Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 07/12] dt-bindings: thermal: qcom-tsens: Document the
 Halliday Temperature Sensor
Message-ID: <axl3oiFRf6zPAylk@mai.linaro.org>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
 <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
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
In-Reply-To: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b1977a7 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=FpJZ3zaJYtZe58H0xY4A:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 6dBpSQGTyB-Di3kn4va8B85qNZRe4GtU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX0vefYRLw6c29
 iV8kyYFIsO/cwz/xiulwTWxnoVY+fNQvZ01OEcwdc9ro/HgCV2wmyUvsh5YWwXepkc0OiNlDbW3
 K4fMtUMSPIfAIlrw7xJgFt0KthQH03I77k/4e1QifZDWOfT0qig19xiYgY1cza8hwbgKzCOfPoJ
 KM0OMFo9lu4YNzAM+zh3054y4sdJa/Lby4YX2Xe5K3Rf9ao54d1jBeEkoNbSHw+rLo3uRsFgn6j
 Bt4E1I+lB+kxtGk5VjVTg4iJXzKg9JYU6Jr/fK5m5i1yjsfdKbYX+m6NgRyFZjMP0lBISztnvgx
 YsJ7skVfRUEALZpX0PxzzB12W/uc+MmjrSsr2dxXAGjuebQFPCi/TtY+/uu+OyDXmotfUB3d6Rk
 +3kna21PZB7KTK15U+NWixynX3zaTjHU5F9feuWsNqLasCCgCPDr3nGj4JBo0YBl4F/r2NjXJQd
 dm3WPxjS05SAV9wx2lA==
X-Proofpoint-GUID: 6dBpSQGTyB-Di3kn4va8B85qNZRe4GtU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX872FJ9QviqlH
 OEZT9InOKvk/8YYPj3bZSq+gHWSExDtEw7pzg8/FQht6TKByBhmJCLVxTD9OfPRQzbQix1hmERS
 n1Wr1QpHUdL0ickhFkbonK4xOBe7MOs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090058

On Mon, Nov 30, 2026 at 01:46:21PM +0000, Stanislav Aleksandrov wrote:
> Document the Temperature Sensor (TSENS) on the Qualcomm Halliday SoC.
> 
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
> ---

Applied, thanks
