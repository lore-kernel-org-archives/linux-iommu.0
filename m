Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348393;
	b=rBJNQbxL76pVSdfHwBbsFn7okN1QIRy/PWDSmiD1243NNqzb4b1diEX/PVkzR5ISbgWZ
	 8oF/Mjial7B1H9br1WDADw6qOtcqr6LtHrEtKhso2PJS/oeuQInthWuWqgPbMRcnGkj0I
	 kfxww3FJuiO9PWO/LZF/bEfmK/hIiBtgVzoyO123utciYLpSgLxOmqTu0gAm0UKffRgUW
	 ghFiKWlgaItnrq+l2zMP3QyJ9awWPZKSVfmcYkaF+CRv3zqQgeeiw55em+SpQzP6c+kq/
	 R3K859LvGV78TvGoSYpRKjuHSyhn5ZL4w4JVoAApSYAUAp6tcZiII7CBFC96Cdj5lfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348393;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kJeJO8WQohdTCLYgU4XsnloWlnYUDC9fzMwq4Zb1kIM=;
	b=zNQu/dIy54OmxqFoGmwmNUwFUhMoYM/ggAkBxkxbDt9/NdfuJ42yWteRlmdmJagdK5vU
	 ij987hjj9r7oqiOklJWzKyzki/42POBaoRiXZNAVoYcPwhaLTt4YO6TuPqRaAxcdda6hQ
	 qkYGJxLk2egdHRc73pcqNJq707r86H8UA/+zNjeplUxH41XDXzdbD2KtKrCUhOZvOQ/ZT
	 OM5Yw/+PAB8eEoAW75+pqMXLhmcsPGI7WGtwMjwm/e6QNTUQnV5zDdaR4BhF2t0znkBde
	 xB05XPOuUj/fThWg5I5JFoEwfqt6biC0C7wffZQgrZQxGsEfxDqWUwKCEpMptjLtARg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aBfWsHCZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KuTB9vAB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A97F606A320
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 05:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A97F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aBfWsHCZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KuTB9vAB
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR4RKWS2104127
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 05:13:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kJeJO8WQohdTCLYgU4XsnloW
	lnYUDC9fzMwq4Zb1kIM=; b=aBfWsHCZr9g3D9Yftl2H7UzUOCczkISa+P+SWFhG
	3rf2NFrkdKDVx6h37LPG6TuJwmMUKTWpPaNgb5przsFk8roDp8c7CPP/epFBWgc9
	dswUWhsUR4MEcFTQhpEaQ4391G9Z/b09M4vVY2K51aY56eJdm53lhuQKUzd7gyl9
	P5FVk7bU1c1a3UITit9K4SwGkUmkbJ1E4JMVfHSMoLxFiYQ6oniILR6lomzgJN2g
	zbniuFIvqcvMty8TeaYp4b6nN/Y5a+MIzoWyYu1otScBjr4oDPMAn7ukySS3YZF+
	IDFCtk36NoPPam3lhohnhXpHfPm6NafQU8gcNiwl2ppWSA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfhuwm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 05:13:11 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so823556285a.3
        for <iommu@lists.linux.dev>; Sat, 26 Dec 2026 21:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798348391; x=1798953191; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kJeJO8WQohdTCLYgU4XsnloWlnYUDC9fzMwq4Zb1kIM=;
        b=KuTB9vABNFOQAUr67fyYMTv0pGXKGI6u8goJXosxmi+9WX2fAaT8fMaLH+63Ml3JkA
         H/fxuRVD0aFXZiUYLFcQIrgl7a6riQiYNA71GmiJy8F2EIX5G6AnTX5rtoZuvQIDw6v+
         rpqvRZgNV7bilRyOjgOYjq3XIvHj6fhGJ8qy1Lg4IJc24FernqquGvh5uXlUmcbRln8e
         Hy5nPoas2BX4G6SzfJx0HQNubjwPq6BMOqg3dmeBSCLus1PWrRCyH2LsCUPCr/2LD1d/
         NLdPEoanOlt9tfPDM7DY04KUQSDhBE/mUuFWCUteGTgBvC3vsfM253u1oHyB7Z49M/Gx
         ziWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348391; x=1798953191;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kJeJO8WQohdTCLYgU4XsnloWlnYUDC9fzMwq4Zb1kIM=;
        b=K+XWM8dO2Yb/II328dEMtvS+MpOJL87LMASXQO7Y8o5odW5P2/QnIPNc2Sv2QNOllj
         cDmfuuWDhmDisdKQ0xocLYfVh4Xy37Xz8mDQ+Jl+ykV0+oeCjJW+EcLNtfMLe/WO0nUw
         WRg8/7DFZEZ8QWIcbQ0uJ/42lfp2Zkxdl239FUru+CpRLG3zqkdHtEFDy8MP7VdTgVg1
         PTo/rEDZjHPrGjJ1wYWRZlrTBqcTmZUXVOnUTUgK0mrrmwUBAiL4E0aHt9MhsTp3cqEF
         2DXDoNoLuJJwqpLUZW5LFbayEYXUModffvYdCw5QRk8FcyN3BX36ic0XZKsuBMYiUba8
         ECVw==
X-Forwarded-Encrypted: i=1; AL+hErGWX/Jz3HT1BJeLr69ZKk5tUyzMQloBt715jGDw0W8XLFrqHENE9mtRDAVKGXxKde7uVADgEA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHG6aIGoRDd3jtxNhrZIMjnaf+smkvavpaJ2zqYlhapI3w10M4N
	CBRb51j8VNuqXoQ8bEfjFtvNboKAMH1HnCs0xB5qT0rfYmdKX0SPirNl9hjm5ca3EoPRIsq6zec
	M06Pifvs3z/I6BJCggO2yfReCVJIvdVHqe2QIJ99r9ocvfB1O3W/GtKojpw==
X-Gm-Gg: AZFdTZdcxOhShc0TAgAThs6ueSfC3vpWWygxSUXMYlpKjXPnHwrPendAYe82hdvpleG
	oZApaPLk6VUWTpQAb1CHUPAW7WOLlwarP42aE75GwtE1aJ1vaZr3RX2ho5D0pexhzIpTDWMEDEU
	EipbmtKFsdqT/iNrJnd6SRV1QcSTfRfeJsFkRAaemEmYeikGdGgdd0vP5WAHVyy3Batasv8WzH3
	r0RCMiLb6PymhkkAQezuS7y5fRDP7L7Gk4y8FXxiFYiaQeOFaCFOvOsAfKtptUx/wFJm509/PGd
	VyXo9LCVn6YHoaOESj499wVJ3f7PVGrj2F9Eehs1elExZtTGHVoLkeMcteVJWKMrMFOTVs9vQSv
	E1qPZDOfKn+BpSoY0d7n7EJSYTlfk3gE+A1EUV1r3ZI7QfcywVVKfQXo3yS9vSsg4NkOWdJ64oR
	7u+eXh1TN9p3rM9TGwHZdOuaeENxsxNcVLGcdIUgJto4n2G7D+is0cUqhOdQsM+SJ4Vu4W5Snd
X-Received: by 2002:a05:620a:258f:b0:949:94ff:9967 with SMTP id af79cd13be357-9562c000a09mr2790384585a.82.1798348390675;
        Sat, 26 Dec 2026 21:13:10 -0800 (PST)
X-Received: by 2002:a05:620a:258f:b0:949:94ff:9967 with SMTP id af79cd13be357-9562c000a09mr2790382885a.82.1798348390204;
        Sat, 26 Dec 2026 21:13:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c2f76e6403sm33234091fa.35.2026.12.26.21.13.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:13:09 -0800 (PST)
Date: Sun, 27 Dec 2026 07:13:05 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
Message-ID: <5g256hazix3cs3wnewtq6gxv7a3aa5m3opjf77atfn62f2lu7m@tfx2md55bsqb>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
 <5fcefaa9-a2da-4f6b-8121-4db7704099ed@oss.qualcomm.com>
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
In-Reply-To: <5fcefaa9-a2da-4f6b-8121-4db7704099ed@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX8EiYlK620J/R
 97be+ubBYYvJGo0M4mfrARVL/vWfmb1mFSBX0HCSBvNyJklQEKPYqaakgsMwEzzqVUP3R0Mu5iC
 uzwG9dAber+DGRs8lUj+rYRVhX2e0BniGZS5zTbM4OR8jYfikqCOxUvqRMfdr5kIQceu7hdNJar
 qHeUIi9KKH0RWhWTKUnD+DN9aF4hML3i1kg3suK3g7KJmS6A6S5UtzCZ4+MwsuuQyweFpiSok7S
 IPqWK4lzmPWlLHPRs4fg1fiPTukXK9hz3a8nnDFdxyHOCyeezNQy6jRFaB157BbAUdMDLLwJz75
 KwBMK2PqGBiOS1lNBtX4Ryn6okVvrOtW3ppOyXMavX3CYraZtts7otWMLVaWdv7lyoOB9FVy+Xn
 6ZLVYHTJPymUPhC72J2R1dkFvt4pOXaHIshSPiso2zrwepwOEXGVezrbf/neZu/JqDTXjovzU2w
 yb80lLcytNgRYA0f+IQ==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b309e67 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=vo-6GfheqGZHjQ5e0B4A:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: TyK6IwB12sjuBpQ5xbpSMxypVYx6U7mA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfXy0dSNy5UYJZR
 Bs9QTFh7krW1eeTo/CAEWwOKhSTI6Zkzd0zimjeNffDjCsNvu4w4LT9NMguljY/BHucY68nuyol
 /BBjlVamAKjzLwpMKueHVnlq27MiHd0=
X-Proofpoint-ORIG-GUID: TyK6IwB12sjuBpQ5xbpSMxypVYx6U7mA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270020

On Fri, Dec 18, 2026 at 11:06:15AM +0100, Konrad Dybcio wrote:
> On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> > Enable the SLPI on Primus. It needs a memory carveout, but the firmware
> > is relocatable and the Windows packages only ask for a 20 MiB region
> > with 1 MiB alignment, so place it in the free space after the GPU
> > region.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  arch/arm64/boot/dts/qcom/sc8180x-primus.dts | 12 ++++++++++++
> >  1 file changed, 12 insertions(+)
> > 
> > diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> > index 2311c5fb44e4..d6c09e351d4a 100644
> > --- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> > +++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> > @@ -162,6 +162,11 @@ gpu_mem: gpu-region@98a00000 {
> >  			no-map;
> >  		};
> >  
> > +		slpi_mem: slpi-region@98c00000 {
> > +			reg = <0x0 0x98c00000 0x0 0x1400000>;
> 
> The reference memory map suggests base=0x9730_0000 size=20MiB
> 
> But since you say it's relocatable, can we just make it dynamically
> allocated?

I'll update the commit message. The image is relocatable, but TZ doesn't
seem to allow it to be relocated to other addresses.

-- 
With best wishes
Dmitry
