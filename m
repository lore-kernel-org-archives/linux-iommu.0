Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265000;
	b=5fv62SLq7KM00dSJV3CMlnTcYtu529YXNP+l50nguDIyD15ZvVm4+eSybWFrsBnbYFk0
	 iQsUzAr43BjVPrfAmoQPHonKw29Xy9Uo+2psnYJWeJSwXNQMZQsOx8SWsSsr7GYPy0FM9
	 Gevd3VHCV3aJHNXvaE971mGYR0uzf1LdpqFcSVul0x4SYTMnyb653QpEKWp/7K7KqU67I
	 p+jtzMJfIK4NSInr/NzctZaCZFe05eHTDyekUpxRNwBSOqS3n4Tys7GLbuy6o2A52yjq8
	 wFU9B2lo5tXZ7bDx/Kzt2+DNZrCOwrcc3Y7brmzq41klBrhVQvxeAK7RxwInBMw9Sxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=IY2RZzrwUtuXCMstIMXSa7mR1T8n6WI0FjnZd7BWD5A=;
	b=tUyGNyqd6z+tWbo9XnEejTTDnAoBvkmTw74zAx28yRhNgoQd1RkrEzRbj/+eS67fg4Ae
	 86SvPqGYuH7Wa40UbHqE7iKPOjYB/hIbSYDDBi+/bnewnR33U7oRypCfq7aBc+Hcgm13i
	 VhMoHpHb4JBD4XzamQ//up+lVY2UK+z/N6OvHwPNdSCFS4l+Ov7QbY5aedyjE0qrpu/3j
	 5YFMDS5MFC936u6Y+hmmCUigfgAmTbi70xsk/tywoxAvzH4Vq44n+mcIIM0XkzFq21lpd
	 6bT6ncyDphu2GW86JxkRRw4S1A19cBRnS3CokOkN4Ypumd1n6M7Z5ZOuF81RSTr7tMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24570606A32E
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 16:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24570606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55ca0025c1so646555066b.0
        for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 08:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797264993; x=1797869793; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IY2RZzrwUtuXCMstIMXSa7mR1T8n6WI0FjnZd7BWD5A=;
        b=MoUMkdXf+cDepK/L+sm/p6qWGxHirjoxJpbrrLILMwZJMFSlNVaIHExZBMTY7sCyp2
         C5xOPo/wIoL+BxLndLbaiDxjJUHLj3+ShtObjYRB/0YRLi4eDO/4lKzyOPI9iK2lTCdI
         dgrabGfstiidEtGMxL+bT5zcWFi1MuQyr4HLVToUCrpeYcE/DEepwdewMKc2rimYVlm2
         cm4GpYXBHb+LENa7kNVm2Uwv3ARVBM2AzJpgP8IST+7o3rDFAN555WXsP1+AQ09cIRVh
         cIgRmNWERL7dNWGzVR9dAOygHtiECBKSgwkTIOsN9UQvvRsMBdfu5mx5D1GJEpaN5vv5
         jPjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264993; x=1797869793;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IY2RZzrwUtuXCMstIMXSa7mR1T8n6WI0FjnZd7BWD5A=;
        b=TqTa1AqSin8E5ULqqdkUH66Vy8rhSOsGSWxAPooMCoYLnGyQ53Ai1uOA8x3+KnXUh7
         v51T0tlsxESzm6gsLe4/lraOrlXvKSyEHScpCGve5BUhDqZz5pLq2PlTWjKZwQ0xHP3M
         zAPLKFYQz8o7YL4nxfEsLV9b4xpofANroSWClD3OhBZuo7EwPL3mkFtVzrYD4Vd+tTiM
         z26ZetGQWzZ19sLkBh8Lr7xkMV+ErBbJU4FdWxZRFU4wIEikPOZBUvoO2QUQlCSQMMWF
         B71Qfnr60CYz26PwBcTZ+rf2jJIIvLk/MhlMZtj+GXEsaIf2EVzy+Fk3bJhVC55osjG5
         JvOQ==
X-Forwarded-Encrypted: i=1; AL+hErFNrwTI6YAWHLrcqX+BlCdZR4tWbRnZAbvmsPEG2e9XVpHE+y4jtOBNz64LQJ/HA5y1oqthPA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/u6Yv6CQdbcKm3MM3L3wPFgDyNpEd1ropKXKvYA2tkQsvRiibC
	V8HAP7t+0fdsO/n+ZMSw6yh6O3BNPHNgzSvgWb1WszCcXQFpmQAgZV7VdR94yPXZrx8=
X-Gm-Gg: AZFdTZcY/5rKZiRCZKKw1aztMFkByyZ6NWdsphz4Lz3iAIZJKr7UOKKf/U3orQ+aq4z
	ZoqDJw/n9tzEiq5tgQiV7VtaqQ+MnsfesarillbGaG3Wor2wgerlIjnb5benPqBWPLwfUYEEisu
	QxKg2iDKi+zt+JHLknbB9XcCAsQyChbeNUxrIBz2uz//xDjDkKOlNIPOXhgJ9JBeqc9l/udW8np
	qISYXnl+RK2wIIlEqM3L3tzDXYqIYvGk+sw6cvsRlhdw0xerbYZpKt27UWZOy26LxnR2OktNi2j
	3W/NG0zZdj2Fpv4McJmz6d+SRf3TYh4iAi4dr53JrUhokwcHK7ffMdVAJgSx5YWKaX43Qsxsg/K
	jLfCnjiREBt38uDtcMIZHCKOefgiG5L3uKy5/5l7kODsjJvAAigXufEnCEGZKd+WVR7TVkAT1UM
	/NoaTvDX7y5QuOLPkYXYUhY/HTbaWzIMUh2ywmjfR07rDPjY78opwifQiy7qq0zPBg7PbY2B6nK
	32RklU/Ag4k6MwJK2quA0glDmu9PJRe1Uo8ZMiB1u+7j6otPLW9TA+H1cyk+14oV3l21AUw1w9c
	w5570V5VRizq4oSG0lhAu4VXI3CBSsYVc1tCA9UxApgaEdkGu7DdTfDfEcKKQ6YYP7CCRaRJ24a
	dUISOCfqdlKwdfLUN5RY=
X-Received: by 2002:a17:907:1c84:b0:c55:410f:73a8 with SMTP id a640c23a62f3a-c55f38642cfmr433787166b.13.1797264993302;
        Mon, 14 Dec 2026 08:16:33 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fcf6dsm198621166b.72.2026.12.14.08.16.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:16:32 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 17:16:32 +0100
Message-Id: <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
Cc: <linux-arm-msm@vger.kernel.org>, <iommu@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for
 instances on MSM8974
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
 "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Joerg Roedel
 (AMD)" <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy"
 <robin.murphy@arm.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Rob Clark"
 <robin.clark@oss.qualcomm.com>, "Bjorn Andersson" <andersson@kernel.org>,
 "Luca Weiss" <luca.weiss@fairphone.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
In-Reply-To: <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>

On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>
>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>
> Hi Dmitry,
>
> sorry to barge in but I just wanted to let you know that I=C2=A0
> gave this series a try on the Motorola Moto X 2014 (victara,
> MSM8974PRO-AC, PM8941 + PM8841) on top of v7.3-rc7 with the
> msm8974-mainline patches and "clk: qcom: mmcc-msm8974: add
> GENPD_FLAG_NO_STAY_ON".
>
> Display (command mode panel) works through the MDP IOMMU. The GPU
> works too: the Sailfish OS compositor renders on freedreno (Mesa
> 25.1.8) through the GPU IOMMU, and I don't see the reboot reported
> on FP2. I tried 3D acceleration, and it works without issues.

Could you please share your kernel branch, .config and kernel cmdline?

Even trying on exactly v7.3-rc7 with the changes I hit the same issue

[   63.961164] msm_mdp fd900100.display-controller: [drm:adreno_request_fw =
[msm]] loaded qcom/a330_pm4.fw from new location
[   63.963249] msm_mdp fd900100.display-controller: [drm:adreno_request_fw =
[msm]] loaded qcom/a330_pfp.fw from new location
[   64.963997] [drm:adreno_idle [msm]] *ERROR* 03030002: timeout waiting to=
 drain ringbuffer 0 rptr/wptr =3D 20/12
(and then many many kernel errors on screen, but USB is already dead
apparently)

I'm essentially on a branch with these commits:


* ARM: dts: qcom: msm8974: add MDSS reset
* clk: qcom: mmcc-msm8974: add GENPD_FLAG_NO_STAY_ON

* dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
* iommu: arm-smmu: add global register definitions used by the QSMMU
* iommu: qcom_iommu: extract context bank programming into a helper
* iommu: qcom_iommu: support the short-descriptor pagetable format
* iommu: qcom_iommu: handle the SMMU global register space
* iommu: qcom_iommu: support non-TZ-managed instances
* iommu: qcom_iommu: restore context bank state after power collapse
* iommu: qcom_iommu: halt the micro-MMU while programming context banks
* iommu: qcom_iommu: allow faulting transactions to terminate
* iommu: qcom_iommu: program BFP (prefetch) settings
* iommu: qcom_iommu: add the MSM8974 instances
* ARM: dts: qcom: msm8974: add the IOMMUs

Kernel cmdline being "cma=3D256m console=3Dtty0"

@Dmitry: I still need to try your suggestion... didn't have much time
for this platform lately :(

Regards
Luca

>
> Hope that helps!
>
> Thanks,
> Micha=C5=82


