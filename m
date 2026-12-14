Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265452;
	b=nY2OPsuEtw73+dLfqD7XXDR2s+wIkvidawgaRj9Qj6hBXQDsbloe6KxqwIxOVO4P2nFY
	 mL2NEfsDe1oQnsXLRc/xCBLSFvo7YkAn8XBgYZLIDbC1rdWZW8riQVFFtktIeF3F0gkGb
	 3lFTl8sGwMbTX2uU6Gn1GvaGlFqewFIpCLUCON4GFMenGJSfTek0LRQ7ruWEmo4VwbAvv
	 i0HiwkurIPPnA0+iMDVzx68s8Hbolu7a8YJmkiTdBQotBnhfzwG3czA8uuV1S9BrNguSo
	 ypFgzyVw4uPl3diqAe/+zwwywjSU7uvruGzRFkxBvh0eXT8J7Ju5Lacd9avEXMRRU0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sz8lYFIiAYnD7tvQOLOvJDZeK3etDjdgbnuai/u0L3E=;
	b=TwRt41J9+yE/PuECfckaytIGp2euwlNEHCKZkspfZtWU1RLd6eZKtNWsnFgW83eXlquQ
	 hI1q5Vu0KbqClrZdJxmfav4q42RV9slHsji0WfTY71BDatj/sRxjWcwmb2Fm72GAAcmIK
	 2a7XnNQPgnj3oTsWtjVgbGLM4OtgbKk0UftXJq3smnNM+5vj5KXepBTlsUnoPsscvxtMU
	 DlGZlloIevhIklZvOJROr/YAcuRfQ4Esc8RySa9DRk+PgzcFyvLGW8YwLd8FwaFIy35Mh
	 KixZUS782zJmYqCQViFdPGbqsSEG8oA+nw/ZX9i6HobSytU3VpduJ3iRi3cvhh0CmSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XGjpbov7;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4904606A32D
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 16:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4904606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XGjpbov7
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so2884718e87.1
        for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 08:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797265450; x=1797870250; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sz8lYFIiAYnD7tvQOLOvJDZeK3etDjdgbnuai/u0L3E=;
        b=XGjpbov7Yj31JrspqEoN58nqqSRurSddM39qNutGZHsbUfoLeiOgLMyEDCcCCgMlzn
         r1Re4dQMrDn8DwygUiBuI5BjzKa4BKG7KRB5+K0H4/Qfv3hrMHwNC64eXleGBQLJhPVz
         i+YogZ+CuU2iqr/4T00oHUKKdcLsO6en+hHvvZEBybb8mH8g/g6VGmV3aOszoaYhmGfs
         Gd6zBrDIlhWzuftrRnSV44uhPhSkoejbxoFNK39/u6Nu6M7shqcjzsMx7jIIgUH3GQB/
         J++FLsZZqgbaqrnFQ44ro9l2YwT5+efgRkW9Quqwwub1G0/r7LD69uhDcpk8mkl1tWj+
         3lnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265450; x=1797870250;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sz8lYFIiAYnD7tvQOLOvJDZeK3etDjdgbnuai/u0L3E=;
        b=PfCCZXy3uqjiSQEDAbWweMhfkZ5oLLATNtMGqVLlrEsOjcSI5MFFS9Hzi0jCVlrdzt
         Wj01AfuvjhkCZlR03rkNOLOZ04FuL+1Le6iFpximz/EbNfbHAxfjanfXlHF5LjihIBzp
         kYhFWVaRvr+44FtXu450GSiKiDiw7qa8cGAR4QzO+qFj4Vp5uWaDVSFwXQqDAEoYjMDj
         8TxDdPqR5qC+kImd6HnWk/4hdid2P99e/mKHkDmY3pk5/2mP4Ngd53K2KlZrF1UOQRq0
         iy8h4rWj5/16cycGAdpBZxRdjTIamyfMuXn4ErEIaetTsZDq8wh+Jg1Wlwj7jzqndc+e
         t99w==
X-Forwarded-Encrypted: i=1; AL+hErEgL+3beaFnts0jU9oTVUCGbZ64690aC2oAP/W14Qhg4d+HQthG4xdDQ0olrN6DxWfR40OiUg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHW6lqfb3/jd1E/iEgx8LIU92gOHMJZKZcjBL/jp8tvbqy8sq47
	5OcM1ELNy9hq4TXwZtX8injMOiBmHbj8NTXJ3BgvF4LVb8vmJKjbqO9k
X-Gm-Gg: AZFdTZf6nSLgnQY0ppGnj2CCO4/i8sJWzA4HvUnHZqZLK7MeU4fbhkRANQ15lKkuFzy
	O+RDa3g++wgdixg8BSG5rMGmA69bcfgzSL0FO7/1UW9Olsfqkqgi2FmvixOnw76nEEMZElJ4QZE
	PGC0Tw3MOVlf66sQyMJJq/jYaeKTQjVTJRXcVXGSbCEDRkqg6FXvVjEYnwQrVjJikJGPBvj7jK/
	xru7H9rbWFvIDS6gqEkufN8kqdL0/YXWb98IbjDUtrVO5OjKyKQ8lQd2HxURAuV9rqoOW8fVren
	x5bFEPmMW1VfepVFQ5I10K+Sfw7UJLtEx8sDAgygfFamgZbBPrxPYYlNgZyAVu9Jtmnq4lVL2Ki
	MtjcOCJte/ZOdZLWcxrJJTZ0UncU18WN7vGK9Tfyg2+5BmHoMlNhjmyjRAHzmT+pIeh92t0/Lwy
	iI6FRtluF0/71eFYeiOGmqsH/llMMg7TH1ydQQ/RUkbRnH9JDc5KQSaB0Y5XSwZ0AHgTrsqdaYm
	rfUkCqWhmdBIb2Oawx2H6EK5uCMtArvqqFR63Xt2ZxzUNEO8LbqrljcnmkF9yavUfnCipgViXLz
	nyGjKI+G3aC2d7A3sPIhiMcenQZIIqCEvoQHRFRWRl8=
X-Received: by 2002:a05:6512:b1d:b0:5c3:a100:52ff with SMTP id 2adb3069b0e04-5c51892096bmr1949046e87.26.1797265449590;
        Mon, 14 Dec 2026 08:24:09 -0800 (PST)
Received: from [192.168.69.3] ([91.189.216.255])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd1277sm1457584e87.54.2026.12.14.08.24.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:24:09 -0800 (PST)
Message-ID: <e995f56b-cd5b-42f2-9b4c-55be538758c8@gmail.com>
Date: Mon, 14 Dec 2026 17:24:07 +0100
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
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for instances
 on MSM8974
To: Luca Weiss <luca.weiss@fairphone.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
 <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
Content-Language: pl-PL, en-US
From: =?UTF-8?Q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
In-Reply-To: <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 14/12/2026 17:16, Luca Weiss wrote:
> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>
>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>> Hi Dmitry,
>>
>> sorry to barge in but I just wanted to let you know that I
>> gave this series a try on the Motorola Moto X 2014 (victara,
>> MSM8974PRO-AC, PM8941 + PM8841) on top of v7.3-rc7 with the
>> msm8974-mainline patches and "clk: qcom: mmcc-msm8974: add
>> GENPD_FLAG_NO_STAY_ON".
>>
>> Display (command mode panel) works through the MDP IOMMU. The GPU
>> works too: the Sailfish OS compositor renders on freedreno (Mesa
>> 25.1.8) through the GPU IOMMU, and I don't see the reboot reported
>> on FP2. I tried 3D acceleration, and it works without issues.
> Could you please share your kernel branch, .config and kernel cmdline?
>
> Even trying on exactly v7.3-rc7 with the changes I hit the same issue
>
> [   63.961164] msm_mdp fd900100.display-controller: [drm:adreno_request_fw [msm]] loaded qcom/a330_pm4.fw from new location
> [   63.963249] msm_mdp fd900100.display-controller: [drm:adreno_request_fw [msm]] loaded qcom/a330_pfp.fw from new location
> [   64.963997] [drm:adreno_idle [msm]] *ERROR* 03030002: timeout waiting to drain ringbuffer 0 rptr/wptr = 20/12
> (and then many many kernel errors on screen, but USB is already dead
> apparently)
>
> I'm essentially on a branch with these commits:
>
>
> * ARM: dts: qcom: msm8974: add MDSS reset
> * clk: qcom: mmcc-msm8974: add GENPD_FLAG_NO_STAY_ON
>
> * dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
> * iommu: arm-smmu: add global register definitions used by the QSMMU
> * iommu: qcom_iommu: extract context bank programming into a helper
> * iommu: qcom_iommu: support the short-descriptor pagetable format
> * iommu: qcom_iommu: handle the SMMU global register space
> * iommu: qcom_iommu: support non-TZ-managed instances
> * iommu: qcom_iommu: restore context bank state after power collapse
> * iommu: qcom_iommu: halt the micro-MMU while programming context banks
> * iommu: qcom_iommu: allow faulting transactions to terminate
> * iommu: qcom_iommu: program BFP (prefetch) settings
> * iommu: qcom_iommu: add the MSM8974 instances
> * ARM: dts: qcom: msm8974: add the IOMMUs
>
> Kernel cmdline being "cma=256m console=tty0"
>
> @Dmitry: I still need to try your suggestion... didn't have much time
> for this platform lately :(
>
> Regards
> Luca
>
>> Hope that helps!
>>
>> Thanks,
>> Michał

Please bear in mind that my changes are entirely vibe coded because I'm 
way too stupid for this :) But hope it helps 
https://github.com/VerdandiTeam/victara-mainline-linux/tree/victara-7.3.3

Best regards
Michał


