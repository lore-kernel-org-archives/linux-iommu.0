Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117500;
	b=fqd78hlfoWjGKznLWT39s3wYfs6RIECcF41665wJnJp3YzR2fLkZhd+U7bqnUD8eo/+6
	 6GJk0TkAHuPQwqnjBCJu3ca01Y97qrZsSBWAUJdcxxj+Eje1QVp39OnxuY3+JiuYPujbM
	 6EhInyY+OcPzpnuXJyEag84II+6Bn2u7fU5U8E56+zlTYYEgCg9mwQqny0p9BnuHQHV1D
	 qXwgRd4A1fpzQHZ+zRPSUkg8evwhMV+GL7kuLev6s4fynK3SKm2ZEazXpZeJiPT3UftE/
	 IyEnnHpAKO1GyQIb3MchQo8h5eUqU6R2MdFtoHDccHTtifbZVIrjyjleGqKO+HZMBIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
	b=0Bvc2t0spYVThdbk/IEpI4XgIuJiIgf7l2CQmE3kqb7DLSS2/q/FAxjM/SJOUOUA8cGK
	 3//NzNdbYkhEbQdFv791WolQECZ97TeZUnYnTUYRktUNYOx/kXY6do/AImF7GBvtP6dd1
	 RcprZZIGwh5RhYxWBb/3/x9Iss25Ebnvg0+CkmuuLwFsAJZYiOZLpcDwtROd0nN94QTAi
	 4J68RFkMBEL3cUrwF6RSTjf7K5lL+77kxvekf9oA6KIHYOWE0YzDScYicnGdgik9DLREv
	 TCt72Jvw7VDLf1ZYMdCzM9/4EBw/yx0/U3fFqjKVyJZ87U/XGzWBq4KWOs/nwFFccJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlXxUlni;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QP0YSd0b;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AB8606A33E
	for <iommu@lists.linux.dev>; Sat, 12 Dec 2026 23:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4AB8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlXxUlni;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QP0YSd0b
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbKZr072998
	for <iommu@lists.linux.dev>; Sat, 12 Dec 2026 23:18:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=; b=ZlXxUlnipGE+6lK/
	PMG+aj1O0Gffh6SIsQMvjMpcsx1jRro4D+qCTd75otKYLF5/gaC/fJtge+f2Mkvl
	zGQPTPWdqEpPKI/GGOtbKn0sVtORdq+Erp3W93nA5bRvmnCZ8XIqO+ddomdFBytp
	gsgwuGKJ/oSAlXoAcpSNVvGeTPeYE8qgO5fE8r5ldRpHE5+8KSczO0JZDxo3i1/2
	ACSmrzWm8AuCOA0T64/1Fhn6wYSJBdSkNSVdO2yfhYUv8APEXR2ORpxzHSTBO1N+
	mDhFywVg9Rp/X7uYwBBTOhBdNlmy73qcFYPzWiEnQ66ZxmPEBS0XxXq0+1uiSw0M
	L79rFQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhksm4b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sat, 12 Dec 2026 23:18:18 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9213659143bso39890026d6.0
        for <iommu@lists.linux.dev>; Sat, 12 Dec 2026 15:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117498; x=1797722298; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
        b=QP0YSd0bUIyNAhC2qu4VbJBY377TZiEIc+M9qdTc1rAm58lbeBLKbeFwvY+7moj5vJ
         kNSPkwCewkGia0J1xxJwmN19A/zHdsYRhC4JoztwgrJ9J3H5WW/UjizA2TAxDx/s5poR
         E1BzBJ9gC/EjgNTdDwQoxcu7aes+GkbKHNfBjKSHlI7r6tr3ZkXiEbKup8MY+aMOmGPI
         CyhlOTzDtaFJtoU8zrQrCf6ceepd25AzI7USbbnx8nd2e5ZRwLPU9UyUef/IQjlUAomg
         TkJ5XjaHbN6dLhivBdheshf0hHUtXqJVm5nnAd7+qx6dKzpaCjLq8J18OIeromGgZ+Wq
         62Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117498; x=1797722298;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
        b=cPH/a3s98UmOmJ2hZxlVvoVZYNJKzJOowCAkFFbPYbIk8L8zM8+O9OMiO2zzLGLWmA
         2VA73z1srEmvbwVgRBmqqvDoQtHLyIDGbZ6fFDsGqVJtPGoo77HmkFb4bjIlPWo4NcLq
         EL0oVEBBVAi6NNyCtNblTSF+nirDOLvC/9DdC+l9772UNrlnB9srXcEMFW91QpQ/mDRx
         mxMLIsU0nXjkKlPmamB3fdp9azJTGnEqG5w4XxI8i61/eQMCNAqookhFem/dCbz/S+QP
         h3+hhfSwM8tThAjp9H8CPVhWMwYagPJ7ewr4HQNf/UEXck0aIfk62UVTNhOZIkC8l5Yq
         74Qw==
X-Forwarded-Encrypted: i=1; AL+hErGOOxYCLbYVXNQ1NenqOzgnJs4PTzX7CN07K2RHVOPdwSA9qYpBqHXDApYLYf0uRlM/Lbzlag==@lists.linux.dev
X-Gm-Message-State: APuU4Z8JmA2ft7RuXlZWsRtDgnbbvZ+Lp2avLHDrLGN27ig32fISKbBX
	sV/r6Ahb/Rpdgdhm3NEjH1BJs2DI0cqpl/yfbOLhth+n7acQaiBZrVk0brMhbu09T7QmZ6yCMFj
	0gQZib59hAC/G0LnN8OkCDSLeAyrGFJ2O1Vx92ZAOapfrcW+AOGya5u0poA==
X-Gm-Gg: AZFdTZejNnzSaHoTAE2ZTn2FWV+Fjs2aplOZK/WlDbBe6VBQrpNysVHkPIMXa2Khryk
	JkQDXW2JBhVCrw0viTT1uvjbmp733gDoVxvlzqH8n3nzyXeYW5jAQ6lB217ZOrxP+d9SES5s47E
	xeeopE2LMN5i9gYH3R+evrZ/ZlESQZV4xcp/AP8RFh8ZjewLsE8tU8TWrtiXWoVFdLyKk/+B+/x
	tVVUW3VyCpe4WtefWUOcBNzmG3DDuFNBRKLCyGBzd4W3lh6rl0kCtKX/6oaFRCWGIMbvR0wZLym
	iskYLSx2RhnVw0IuoL1gIS98XIObC3xqlJTc/PkT4vuzCtY8rC5JqO/HScOWlAgKJXkxX1KPB7l
	4R3swG/tlG4nrGCuxpJu9zKoLj/o8u1sWwP1t1BCbm9p9p5fmnRzSUjNUnTm8+NUak8wlRSCDDd
	9xCys/b/I8utLOb+9UgAH3FNFRwm5+0eTYhkXDM8iYLa/etlYoWeGEFVFP1RxOEg==
X-Received: by 2002:a05:622a:1b8d:b0:534:8eb0:3158 with SMTP id d75a77b69052e-55eab4d1ecemr39004711cf.5.1797117498359;
        Sat, 12 Dec 2026 15:18:18 -0800 (PST)
X-Received: by 2002:a05:622a:1b8d:b0:534:8eb0:3158 with SMTP id d75a77b69052e-55eab4d1ecemr39004001cf.5.1797117497879;
        Sat, 12 Dec 2026 15:18:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v9 0/8] Add Initial Support For MSM8952, Add General Mobile Shamrock
Date: Sun, 13 Dec 2026 01:17:40 +0200
Message-ID: <179711279315.3092400.272934749394255256.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX0+nbqmMgKbBA
 4Mof50OpVczVi0cQpLB+Ef2HWrfpQV3Gw1Lb0N+3cUlFj6vkQbCgeyMq58krblWRsbKXZTQHZZu
 koxikQV3/dik9l+q16gzdJlvY5chkDI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX4KH5kC70Fbvs
 c5OcVyCuaA7cyFPteDmriGKZKrOXQ27j6qpyyxBmImOhQ6l8tnz1gG6JXxtk8Iy175qXIH8Jc3O
 r7X3r56lJsaA68F0ag9KAxZ70guNA6kLhjEm4/weQtFSPUe92PZp/PNKyBfjSzUi11mpO69MvtF
 CDCVD1nHR4C//i+vuMjmW1vTNu/fpn9UKKpJmt9YAnToH5SizHdg3DdqKK89w4pJUIvqkwmhKbk
 JKCQTDRlLTnIQRQ6DSZMQiJO9kaM/vYFH3EMGNAyE47SbJU5s6O/YESFwC3m+AUywQOWfcysqV4
 JevSuHvzdFqqadRv1sNzNws1CeIGeW0SYyDGdwqypA+ko948j6qlBRt2/+O+qdc8OruSBOZhrgU
 2Rt/dJgwsAH2QCiPVW9/Nvl05hHP8SaWI6+wuWt4A1gGMVatswWeH+2Vo7jwANkIP3T6aTDzYJr
 w/SYO3YccsVjdV+GDQA==
X-Proofpoint-GUID: ypZFKKX5F_hVjuseZCfg1v0wkpHOMihJ
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1dd63a cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=e5mUnYsNAAAA:8
 a=wl9-AYqYUya4xyHZhrgA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: ypZFKKX5F_hVjuseZCfg1v0wkpHOMihJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 01 Dec 2026 22:43:42 +0300, Muzaffer Kadir wrote:
> MSM8952 is a SoC with 8 core cpu and Adreno 405 gpu.
> 
> Ported without uart connection. ramoops and usb
> mainly used to debug.
> USB is not enabled in this series because it
> depends on the not yet upstreamed (and not developed by me)
> pmi8950_smbcharger.
> 
> [...]

Applied to msm-next, thanks!

[5/8] dt-bindings: display: msm: dsi-controller-main: Add MSM8952 compatible
      https://gitlab.freedesktop.org/lumag/msm/-/commit/203c14dbcfc1

Best regards,
-- 
With best wishes
Dmitry


