Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588277;
	b=hJqh33F/gkcoMhETvhS42WYWkSUGeU4JyXPTe2Gcz3JmyFGQQDSY81Fi6CIG/oDGYw5T
	 SfiIeKQneeYw9D7Uyk9GqzFVyM+xYns+EX/wpYbyBL3yBx01xX87+fJheR1uBiIMeN039
	 L7wfjStg8SS8Qui8b4eufxPzrL//fTzwcNjg+mZjufh5BtzISMcRfVhvEvgaOsjK1Ykfz
	 2LnGN3ftR9qXerL3uOITUtNQKoUifdz4Xu+dtLzM6BBvaeChC4n30NOqE8TZKLNA75RPO
	 8CS7W5Xu29vw+bA1CyQG1HmoluACMejnVQ3qj7nQnj2HshuXV4Zlb9rVw+rPIuXe+/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588277;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=;
	b=akuHyCid8yika6Pz/BodJB7jGRJiWv0bJWy1wQA+8hRborD3EXFatD8THTRP2G5SwYyV
	 dCyeavEkDcj1TebH9jV4G73CkHEyR1VJdrc54YF5uCnry7j7un4wCqWaEt2k+gr/ibNMd
	 XEnD7cHjueRN/1PTEtM+kU8NkAaj+uMMO0Xc9UCTI+zs1PSfFSPC5DWgkNn+g3vAU15vm
	 LGgy7nfMmidlvCgB4dnqJHfACt6AE7nVLvHbrkwRvx9X3s/x0b97rGq6GlhThTSK03C4c
	 uuBVsLb/SB6dM+BltCu7gEhXt3ayOVN6ifmwc+w/eyvgEhLRzLfAay54BA+2CCXVX0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kVzlS0d5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="LX0ZHjX/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95B9606A32E
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 10:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B95B9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kVzlS0d5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LX0ZHjX/
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q49a923260
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 10:04:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=; b=kVzlS0d5xpkHeZ/R
	iwTbLTcc+aQtopR8P5RgNVjTUW9edBPpsBHy9ulxq0+0hQ8N7RBZQXsygA49LJHi
	ePbnqqDOtks1ESOKLzTIcNES9Mz7B7FMwuVfoXa02KbqZVFWeltTjB+h8Hv35x1x
	DL97JZrF82qwLKUmSSBpsHLSc6EyRxVlOus58m6+gc2onQdo/9M3m/z7Q+IvVv2g
	CGSgVQ6GNSUj3agrzdJ0yJssPThREKrbphSSVU/LunW/b1R1EBJClcdNXMIEyzhV
	5gV5KbQo6XCiPft33O4R+XFvOpliru9mk0sty1OPlheYaR6PcTnC3WaIcJoUbBKK
	h7CJOQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hu2dw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 10:04:36 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso4409671cf.0
        for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 02:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588274; x=1798193074; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=;
        b=LX0ZHjX/UlKasozFeidScF440ihjrAZBr1QLi+WtloooYDd6u30wW5U+/lR8NLbrdO
         5JJp6MwWyelLySXgHH9/5Pb6otKanoJv8GcKqqWp/vu6RQyuV7m6c3XvNifHYSc5irzW
         NBHnQsxR7eVXNNaaN6auUUEOC3NfaktgCYnGyGATAv4LHIErc8WEa+CZnJKESnyIsg9E
         I9BplKDVc4w/JhwQyL2pfkeVK1LDrAR/YqI5VIReXDD1RtkpqC2J1rrpFiNk6eIg4jAK
         M8VL/lpKG6CPQ31mwfChDWCI9csoqe5Vkasi6mT4Hyxd9l7X8qSusU62yUFJSJm1WuzH
         ro1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588274; x=1798193074;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=;
        b=OKWpyAhNpV3MabMjLB/tsAVZ2DTtpeWIyLdExIJAusUcgAUwPYLWPKSHMXG/69oq7q
         BEFyw7ShwQ5sqDHaPmeasTxqWd9gI3kdEel1z3qvFVt2yuc5H3sf3Z09uG7LfApivsmk
         I9g04kjpskkc5QJq7B0r14gTr2eLr5BdAKAiK9PpNLarsvlOl5imjSTjvxeETxYMM30V
         Yc0qw1jCkfOqAdp/YnYpyed2izxO4raLEfPDPIY7uZWLSPxmJLOEuIYUnjYGOb0Jhb4O
         /+bWsTH/dMt3dDnnKPQoctb1IyZ17CWFKOu2a/b2N5TJgKq7tIIiYo5vLsxaC+v5du16
         5wKw==
X-Forwarded-Encrypted: i=1; AL+hErGBIux2U+pPMyI+df5djZLNSvlrKDLv7ZSKckkCspfqyLi6z6AWOrHo1dZDIqtmPZDlDiFhPg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG52jjbay3Px8UOOtLmjtNQXlvBG+47WZQtVACTKjUjZkLR1Qzp
	7GYvXz10Z1mYBVRot6dRyPu4ylHiiwGlM+0hRMZkdFiJdBeyBFjCLUZAdlxeNxWlpX+1pXOGSgG
	3d6vtDaGi2Y5RzxCXMQHCmXfVOXdvQnNG+KF9PLgmd1M8CWt1kbH/JEQQJA==
X-Gm-Gg: AZFdTZfDble/vFbqCOwLGTHqZInTqNPg9WtK/Nouz4sGbfqVj/KW2xDvLY/1fY2cPtP
	ra78ceK5DIrdvKemyl9WHLqMdInhqmXR9TqFapGGuWr4o/BEIrWg1G/zuWQ1bbwEWtS7Gifcur6
	OnmYlukpKknMbUK9Rfig4QpBHH4nYZ0T/fVXJQwqf0uGP5SJ8WpoNXn2xUvIHeokEaCCo8iENOu
	OOdxd1gsdnpvuonanbaQxMrIy2jJL7rQGDPFFe7m6+nwfD6e+rImbcNA0kJLWUt/m5mTDJaq1jY
	STtyh95VUZhknLW7m6DX6gVDKGJGck8xZQm3RAV1IYzpYXXSoTpaQhHg4ToA+GWmM84YjY9A7OS
	76eva/j42d1se29VHtXStFMW6WJV9/45HCRph5vcOC1s+78P3U9OvrSMrXHrsJW/H3D764heNIY
	Q6Mdog5g==
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr75476761cf.2.1797588274187;
        Fri, 18 Dec 2026 02:04:34 -0800 (PST)
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr75476131cf.2.1797588273546;
        Fri, 18 Dec 2026 02:04:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56ff1c7e6dsm28274566b.76.2026.12.18.02.04.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:04:32 -0800 (PST)
Message-ID: <9371d52b-7c2b-4326-8e49-33241de258c8@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:04:29 +0100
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
Subject: Re: [PATCH v2 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b250534 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=rbNGVt9Aom05c9ncFicA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: bABgKWl20AK1_TslXJryf2fKfhum6_ml
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX5cCrlQnz3j3Y
 wldz83mqgFFDJPn8MPfShZDGZMZz5YvcZ9J5c9mb6FQX3ehdOTFbKtbDF0rMJMbqQbfkU8WfRNO
 IxwqjmfJBBDDjqRdjpmDmmrVwpd974cW0EOdBRyEk0rhQ61kwTgo04zYpoRIqSwGDqcfkz2P1+9
 HYAYCBL7xjrlFY3LGeY+TIcbTy4jtkfYWx9bDCrNuHJHTHNPpE3BifFC4GPFhQY1AXf3IK7aXUw
 yddpg1rdP+8m+IyydN8xU8+5HWLa8zr01MK3dbWWYvQ9rTkHkSyGMvIDFGIvUq3c1vtnLiN8NF5
 Yw83Vjo0hHQftnU1C4IpmgYSLy9h3qi5jgBKm/itadp4CM0uD+w0wiayBj0n7wn9xeVKd8ZUQaB
 Ze7wTyBzkfjJ4Wx8rA2BvOUuJieKP89wXBlzh9bLrN3GTLKHqBMVsgCJ/v3DY9Ne5eoSlA43fMT
 KuQ4lL4EAG199ykiK2Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX7QifGP1Yhtgx
 ngV9SNkrxlhVj7n29K3VpWQaN0aS59iE7oPeU3kVBx7dISOJoNtkXXzEzDvrwkjKj31qf8KHEuv
 ljt8UrKrt3lUZ8m/0o2UyJZr1q7dbdM=
X-Proofpoint-GUID: bABgKWl20AK1_TslXJryf2fKfhum6_ml
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
> which runs the sensors stack. Add its remoteproc node together with the
> SMP2P, GLINK and fastrpc compute banks on streams 0x5a1-0x5a3.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

[...]

> +		remoteproc_slpi: remoteproc@5c00000 {
> +			compatible = "qcom,sc8180x-slpi-pas", "qcom,sm8150-slpi-pas";
> +			reg = <0x0 0x05c00000 0x0 0x4000>;

sz=0x4040

> +
> +			interrupts-extended = <&intc GIC_SPI 494 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
> +			interrupt-names = "wdog", "fatal", "ready",
> +					  "handover", "stop-ack";

One a line would be best

[...]

> +				fastrpc {
> +					compatible = "qcom,fastrpc";
> +					qcom,glink-channels = "fastrpcglink-apps-dsp";
> +					label = "sdsp";
> +					qcom,non-secure-domain;

Do we need this? Or could the driver use some adjustments?

Konrad
