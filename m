Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411790;
	b=TvmXqVga4uZ4Nr0U8YX49KVB8/WYkW/SN/V/Y4LoydGSumyWfR4bnkfjHlg0PksM1fOK
	 fmY+Yy7gC3/5T0Km2CzaSqwKI6rQCrhSkuQX0gdmfnqcKVQTTT7mctzwsmf51fCobaGM3
	 VQtW/ADR7EKSbftGCbHtaRQvxi4rFQkwI9fVWnYa8k+cAVVIEgaS8fTgULryooij3+HCD
	 4LysP7xLXp/QZThDwlmppF0Bn5WPSALeLTiXkG5x3wWfgI085juKbqjuOpy4AZ1qjhljF
	 0G5mg/APbTdc1DGpFc/BFuh3WQ8SdREFj+1l9p8du5kFvWTjd+RKYxY8LAnlj0Dlg7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=kt06A0MH+qfG9ZvKxjypQZh5+ddUmNw+wBhAmL1WFHU=;
	b=bS7azp7tArDqgseyAkc4VzMAxBE3WWvc+H1IeKbTkRfiDp36UYpuEZd7moNOGIFk5EJ0
	 HTfG6Wb/wdQ+DsnmOPqgsc59J1irGZgB/6CUACr9lDvuRqtD17ARwE2dVx0c1+Sw2mqHy
	 wRfPKAyiY1C94XW6ZtbSQBVGd0jIBq40Cgske0I94RZ/C3YPix2Xpbfmz22sMVii8fXf/
	 hVIopvM/lhSU7sws5aAvlqOAYX7JqILo0s/TYzcLCuolc9+iACXQCZgfu1nrDym5aKEUN
	 96BKoCbGtNWZm82fJUyaYL583XtTQUatz+n3Ssy/uOr8dKvtfFgduUbUtmgRw+c6NSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=r6dq5k95;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00873606A31F
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 09:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00873606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=r6dq5k95
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c566b9e2899so133635866b.0
        for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 01:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797411787; x=1798016587; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kt06A0MH+qfG9ZvKxjypQZh5+ddUmNw+wBhAmL1WFHU=;
        b=r6dq5k95PtQ21F70Z86lxALw+1brsiXUm2W7lZQa7jtL36ttAvPvHr/X6F34SXAXh0
         2DCnEkSxVYYa4ifugiaIwHCp97AUPtw8B4nohuCtoJCf3HF0vBMG6/aHCiGgT1ofdbvy
         TpeRdIXjtGUKBt7CFpLX+L5f+4LxPt9dLxz9V6KlBUklcywjk251vzDWjMrWpNVtbqp1
         Kk92Dh2A6f5QZjU05IooCCK8ya08jr3jrME/oFvxiDaCeviSSBTwp/9IbHUiMYidnjeK
         VtZAD5/SW2DSkSluzXHFo/HUvS3/GyqtnH854igPF8qXx8lufO8d39O9SNKlpm3gqo3+
         MNuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411787; x=1798016587;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kt06A0MH+qfG9ZvKxjypQZh5+ddUmNw+wBhAmL1WFHU=;
        b=DFP+qJMN7ooVo/ymOfx2yPV8qUZrAdd7MyxwAYxJ328LNGgHQ7jPd8wAOrkVqP/Ycx
         cVavFbx9WDz+VP14QOquLvGpszhthFLYC8RV/4cxPCvbN2QTN0fbv635bWNTMm0Qb+pl
         JnpLdbOvMxwaHCUcUvlR3ACwWSIEG7W8BF2twbDn0txZJ4J3uCW31+RRgvPu69Gehpuy
         AGtIzrCSIzrQr5bww3YkeMlEl2nG/FPiCEle1YXf0Fw0yZ/pjHPIocMeXhpfr17YLHMC
         xEvFkN64p0RfaRFetMu6EKovN9KVSyjhbTduyoeun6tbUH1lRXgvraBLkmnk4FqXUTQJ
         Iabw==
X-Forwarded-Encrypted: i=1; AL+hErG+/1kTf2Oi80aE72amrLFSr4UEg55sHjyXGSEvfdEqYJGQ49hbA1FrekkbdVFfY5fDevkw7A==@lists.linux.dev
X-Gm-Message-State: AB4q+uG0hcLhHV0y01ZEK9NXXdY2vYtf1l3PIZDXmPg8yG+eEQqkYJlL
	iJGCNlwt1FMbJfCzBWlhBJYw/ZPhEKhNp478VRtbjQO9N97cTM/63RIpFDv4SbS1m0g=
X-Gm-Gg: AZFdTZfq75X8qhmsp7OA0IYOQ5qV9dK7pgtjB099D49UzKx8QumAXqqOixzpVAHDIJd
	sCbLzFPsRe1lSVZFI3zJlZuhnk5I9cf5vILelahH/25X2wkX0PFW4mAEO7KXDxXPqVM6Ak8mdna
	ZYwnRyfugg21ZjaYa3rh/dUDEMs4zp4+prQL+lkVmiEX3QzPQhS4DnpjldG3mV3VxSG9E5tm4yw
	f/Qn2IdvrmgoYeVv9dIw/z9B2XGVw+gQoAgk5Ux0GgPCFsK48TT9vAe1EGAICIWWCGauB38B+aM
	9OVbyTPTTpRwauk7CalQwBW0FUUC2+ET2m9DOt0Q8uislYxnIy/iQMzx0A0TqjlL1jehRE/RjGZ
	GwqZSnI7+qDCkB+hIwgODvwZS1H2D8lZi/eEwnuYaFWHC396myy1QiBL+HFg1XY+dSiFwJsg1Qp
	ctYgyjbdSlv6OgG/qfoAGLm1fr6vnXO/x19Jl9Ct2ubmCz3EqfOGYW+pharbwlkfuM2OxKG4Y71
	1+Ww2B6RUDybHklUMrcrsCfsMuW4bxUl5HGb/jnsyDgndlZHjLiIkpmshsfwBpJ9jTojHqN5hb3
	s5KBrT0RfarFiGRoY8XYylq17QE1ZUY5qKnZdv7NGvuM2SSNKfrqe0MkXAfoIBxVJCWOozCgh+/
	YvcSMlaOvus+2eOuhrreQgZMOmvSuGq3B1zsXFoGH
X-Received: by 2002:a17:906:4fce:b0:c51:9ab1:d1e8 with SMTP id a640c23a62f3a-c566e626aa7mr188778566b.47.1797411787100;
        Wed, 16 Dec 2026 01:03:07 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90830sm61102066b.14.2026.12.16.01.03.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:03:06 -0800 (PST)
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
Date: Wed, 16 Dec 2026 10:03:06 +0100
Message-Id: <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
Cc: <linux-arm-msm@vger.kernel.org>, <iommu@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for
 instances on MSM8974
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Luca Weiss" <luca.weiss@fairphone.com>,
 =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>, "Dmitry
 Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Joerg Roedel (AMD)"
 <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy"
 <robin.murphy@arm.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Rob Clark"
 <robin.clark@oss.qualcomm.com>, "Bjorn Andersson" <andersson@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com> <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com> <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
In-Reply-To: <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>

On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>> On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>>
>>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GP=
U,
>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>>>
>>> Hi Dmitry,
>>>
>>> sorry to barge in but I just wanted to let you know that I=C2=A0
>>> gave this series a try on the Motorola Moto X 2014 (victara,
>>> MSM8974PRO-AC, PM8941 + PM8841) on top of v7.3-rc7 with the
>>> msm8974-mainline patches and "clk: qcom: mmcc-msm8974: add
>>> GENPD_FLAG_NO_STAY_ON".
>>>
>>> Display (command mode panel) works through the MDP IOMMU. The GPU
>>> works too: the Sailfish OS compositor renders on freedreno (Mesa
>>> 25.1.8) through the GPU IOMMU, and I don't see the reboot reported
>>> on FP2. I tried 3D acceleration, and it works without issues.
>>
>> Could you please share your kernel branch, .config and kernel cmdline?
>>
>> Even trying on exactly v7.3-rc7 with the changes I hit the same issue
>>
>> [   63.961164] msm_mdp fd900100.display-controller: [drm:adreno_request_=
fw [msm]] loaded qcom/a330_pm4.fw from new location
>> [   63.963249] msm_mdp fd900100.display-controller: [drm:adreno_request_=
fw [msm]] loaded qcom/a330_pfp.fw from new location
>> [   64.963997] [drm:adreno_idle [msm]] *ERROR* 03030002: timeout waiting=
 to drain ringbuffer 0 rptr/wptr =3D 20/12
>> (and then many many kernel errors on screen, but USB is already dead
>> apparently)
>>
>> I'm essentially on a branch with these commits:
>>
>>
>> * ARM: dts: qcom: msm8974: add MDSS reset
>> * clk: qcom: mmcc-msm8974: add GENPD_FLAG_NO_STAY_ON
>>
>> * dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
>> * iommu: arm-smmu: add global register definitions used by the QSMMU
>> * iommu: qcom_iommu: extract context bank programming into a helper
>> * iommu: qcom_iommu: support the short-descriptor pagetable format
>> * iommu: qcom_iommu: handle the SMMU global register space
>> * iommu: qcom_iommu: support non-TZ-managed instances
>> * iommu: qcom_iommu: restore context bank state after power collapse
>> * iommu: qcom_iommu: halt the micro-MMU while programming context banks
>> * iommu: qcom_iommu: allow faulting transactions to terminate
>> * iommu: qcom_iommu: program BFP (prefetch) settings
>> * iommu: qcom_iommu: add the MSM8974 instances
>> * ARM: dts: qcom: msm8974: add the IOMMUs
>>
>> Kernel cmdline being "cma=3D256m console=3Dtty0"
>>
>> @Dmitry: I still need to try your suggestion... didn't have much time
>> for this platform lately :(
>
> Quick self-update: tried with this diff that I made a while ago and it
> works much much better! When starting up kmscube there's still a hang
> but after it works.

So I tried a bit more now, just oxili_gdsc is not enough but ".flags =3D
ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
that's the parent) is what's making it work (with that initial hang, but
still)!

Dmitry, any clue what a proper fix would be?

Regards
Luca
