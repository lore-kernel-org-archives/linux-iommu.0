Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338127;
	b=3iRrz8N5ZdiXg9aU+1Z07/wE0uhMjJH6CJlvc2qoJ5E0nKsrif4kpmCa27hPC+l7AfEh
	 HHpLNL+JllP/FzXVqmpy24xPRANKOZD5BuYIUtjsTfMA8MS2PLMkeXdvPtrASS1KH1Guz
	 CbSkfoNdYU2gko+ExdWWyn9bgTPVsUNxp3X8N1N6UK4ni5cJFYsROw/ko7SH0e5dZvRAv
	 Fmu/30dFPnkl2RdBoxZEg1t5pWsrYRnCPKt9zr0lUenQ1NSOMDvbQodQeTLsSwJ1CXSc9
	 FtmbMT5gGaNFnWwkAqagWrBPGkCGSjR0pocz5dUfd8vHMbu4nnDtpIDNgvprRhrqw6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
	b=dbcPqYmUtPgKoJnRTEmW7FXPkJF8KcsXqEhTCSqZSrV0ThCHa7LR9Ug6RiF03/eKkloM
	 QKOj0bBW/eMSm9Q9rpkjIfS78uy0czIa8aHp3DOpwvC0j6Kinp7TLmhPcoHx2QEpYTD0g
	 GbIqIRdmbEVW20n6gym9T0CMuA41H3I4ahnqwgkaz+0NqePf8tI6obnwGPphhXuyZjKlC
	 aua2YYI8SdFWnMeIM5PxpXOPKXdOSqxUTwGqbLqGgf1y5wB3BfnCMWi9Gy/nVLcWyUoT7
	 WmGi3QEYrPAlrSUiHHXeGQsLTYQ7CtL1sWjnVfuFwRUON1kxLSUbhD4SvhoTeGVasDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE6QTtsM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hACxIK/Y";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC59606A324
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 12:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC59606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE6QTtsM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hACxIK/Y
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA6oIT144741
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 12:35:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YD//LBrQTM6vPfjIg9YEM6zB
	ImR9UcG4mszQNvIYegQ=; b=eE6QTtsM33Rb10qHw6VZVhc6rMlIZRv0amDDyCW6
	0Z/tWsM0Fgq+ii6OYB2yq3iiusfyYwxu56uKT1brriiz5sCiEnwD+GPUAquScOm/
	0HbHIsFP/Kl/r//3vvnRNH9Ly10FexuAbT3XcNMyx/NTlo46sUEzSVbUrNVAxagJ
	BHMOvdQWY0IT/scEcHCepRAd/+mjra6ijzIcdRTeIr136WWVevDowNjNWtjxlcIK
	MRu3TlM61lJi2O1Gw2sERsWQhDKKbSoC3PIu2qkWB7dWVkjDWGxB+uWwffb+FTDx
	7VRrlNZ0zpibvpDqIInGqfbhdp6SdzDNYz0G3mupehvjCQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhx9t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 12:35:25 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-560292e4c75so13347591cf.3
        for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 04:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338125; x=1797942925; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
        b=hACxIK/YN1qALgo6uQ7UTADDICBZJujgmr5eaNJg79pYl71d0G0T5lUf7lkQfVMMI+
         MSFWUqKAAePqn3VoPxRfOqnXFkknJYFH+QsxmkAwLK0HagXmyPLqwVJMzvaymrAKp5Wv
         dn+Jo5hGE7FaiHZmwCHakBymjnFE4nK2FzEeE7z8F/Q++2Ncayf1y7tiK1MZKVYoQ/Uk
         JJ/Y2CZUd9rgyOVDbaF93GnBBN2/z2/fQUHXNpyVxr84X0X2FO/E48uYdMSF/cZkIflC
         REveRxmsaw7Shusj9Kc290vo4KgyiXnY1rG0YxMJPnHY8+1HxBCbsqdVboNNvJqEBzLS
         Aigg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338125; x=1797942925;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
        b=Ear2Mw8YU4z24TCghXtg+OnHF9xUi34MEPXhTrX4y2sjKLDZ/uNYaRlGNRV40I8eZN
         QgPNBCyMmYk14q1WynFUU6Qsu+V0z2VJLrE+KZXKM4WGIgC/FpOOos6nzmq42GGeYiaY
         FAKIc9vMrimXPtaCGn1OTiCnyyOLP4HmhnjRNp3+boi+kSJqAVh1iII7duswsR6q4qaE
         lPhdRf4Ie5uj+01oa3v1zinkFh0SdJB5DKLOWy5VhI1gxYMPMj8uzp0tiq3KqerpkGUP
         PJK9UeJwzdisXI5BoV5nzgi8hSC1dHyBvmXM6wPIdKEZzHqpkWtkq9u2d+z4v07nKfM3
         Ve7w==
X-Forwarded-Encrypted: i=1; AL+hErGaY0CKxr4vQ4MjBuG18RRXA5RlVq/ibp8abIMBcGtFDnrT+xVZZyvZxZveXXyP8FkHn7bYjQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEzRBdf809k/wVrb/QV+Sk+XxnNtHitBeSoI4XwJSrYyBEfe9VH
	GffSiLZkOd10K9xp88FVFyrfjlQIYFD2ePp0p31deDyElvfj0bVX6YKsyJLsompmKUaMqQO58bX
	+ysc01UXyaNxAiNDmNYIAARk3eb0RsovItWNVsmI2emJrqa3zP7nksBD3Dg==
X-Gm-Gg: AZFdTZcta65eA/GGNxtwCy5H1SqKDZfd1h+59yQN0TYThV4OF8tcz/b7zfQE2jDWonq
	FkiYP9D4SCyZ8OCbAj0gPuQByV1t48geP1uSHjnMhyhQIwg64t9VCzBww1MLlqT/EXO256yw+hT
	Awc+vGTjfO8RVe4S9OYa4SC9rZpskcAXcGdCKEPGJrOZnqtlpsNWoH6vbOap5zcRFfdP9epe2wN
	CZhjMKuWEjrqXR34g+0YHcw7201+zENbtIReKGEAjzSG6MYQqW78/oslVYi2uUE6EqQmX851yZk
	IHMdmM6poqsdg9YhiT7Mp3LineU12lR8fDPq/T7ODY8F5pO6R27Cr65wB6k7zpNzKJ4cVsBW7Ed
	CcYsEaX1HFr0i3dTmbs8GIaxL3m93NQNZQ0JVbTy6T/5BB5w6DTMFHI403t0cosJQxOHbOtoRxQ
	==
X-Received: by 2002:a05:622b:204:10b0:560:2bbf:8dd3 with SMTP id d75a77b69052e-5602fe3b76amr27484251cf.70.1797338124837;
        Tue, 15 Dec 2026 04:35:24 -0800 (PST)
X-Received: by 2002:a05:622b:204:10b0:560:2bbf:8dd3 with SMTP id d75a77b69052e-5602fe3b76amr27483651cf.70.1797338124183;
        Tue, 15 Dec 2026 04:35:24 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm42987865e9.9.2026.12.15.04.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:35:23 -0800 (PST)
Date: Tue, 15 Dec 2026 14:35:21 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v5 10/10] arm64: dts: qcom: Add Samsung Galaxy XR
Message-ID: <yyxepecgjfgp6pwwocmzpvy4y4kdwzvlvkuhmncczvhpqxirxt@rybqzxuhmlat>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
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
In-Reply-To: <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
X-Proofpoint-GUID: SjyFnbutT8cvGbN62AuvbVdKm_2WSqCQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX5B55tsnDBeB2
 UtulqmPJRrBm8Gf0DLYEp+areKRvYx6umTrd/Wd4PEaLyA4GL4RdPXwdZuh5Ii52UgO1TzjoiP2
 x7sKeYaVus6oeEiNcLZD2cFcIWjjEwFvpRA5DTt+QZ+gGwsIWq1mel4soH7qBqmfb85GZIFWsf/
 KYISMkOf7zmCwrAmKgqVG2J+cFJMnT6k/G8j1o3q3PWgFsE68AFIw63nW5B0+NnASWM/nL75JVm
 Ui+SUB6jWBuxNG4N0bqQv3OVzaeBdzfw8S3oYtUiTjh2e6frgLjgtOsHmiKFjdm0/zAkKykT2+U
 LHjuhXL1VN5Qt3la/jAL0b7vETugYksof3uZnNHvvW+dZn/5ruYn/5nAvprAiryvVjlqIUwuQFy
 oTGjv8LBT5GP7XiEF0hW/woLDtywNN76C+AKpZz+Pjf/i6mbKQTji806jN6Fyj7/JoHT+1k/UCS
 IGp7fZxmklUUIpZSwVQ==
X-Proofpoint-ORIG-GUID: SjyFnbutT8cvGbN62AuvbVdKm_2WSqCQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXxy/kRtemKbbh
 oVqM0LMLQ0JzOGOWJB+LnJ/KHZvrTbuSzje3b5qj+JsVwEUhSYH5a5yes/bOW22rRgz2YozaIMx
 JanGy6E/kBKPj/ZfLqeu+qWiZhBbLxo=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b21340d cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=gef0e391dJ086drW15gA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-10 14:20:50, Stanislav Aleksandrov wrote:
> Add the device tree for the Samsung Galaxy XR headset, which is based on
> the Qualcomm Halliday SoC (SXR2250P).
> 
> Supported so far: the PMICs and their regulators, the power and volume
> down keys, USB in high-speed peripheral mode and UFS storage.
> 
> The vendor firmware has separate device trees for rev22 and rev25.
> They differ in hardware that is not described here yet: the display
> panels, their supplies and the DMIC drive strength. So the two .dts
> files only set the model and the compatible for now, and the rest is
> in halliday-samsung-xrvst2.dtsi.
> 
> Tested on a headset with board id 24, which gets rev22. The rev25 one
> is not tested on hardware.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
