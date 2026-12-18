Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594912;
	b=kVt57Baq3qD7ji/p3P8XvlmzXndg+tGj8hkYcGVw9wUre07MKDBIozfMtEoE24AH6sKb
	 ezoZvB2VOewanNb+C4BpPrdfie1cUBuJDWwUDQGvEthAHKVVHTuL3FWmHWRDVmmaaLPCJ
	 Q0DsDZm87mWpkPN6fmioEbOh4ezH9u2Vl1JjAzgGV36Z0NeCXcbLpr8LYRdY0Vk2kAbNF
	 NnURC3+RzIJnVtwlbaCM9waHdvzDWfc85UcEexsitQcJ9glK2nqXboMj76Y1Vzi0vp3um
	 u31jBis7TndLEYakk6Kl2mChO2zUuhjIfOgdvBPJB31Z6W2aCHK8gSaZDZvvtOxlqHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HMZr1m3GlbcLByE5J/hVhsWH82SJVJPtg3xugaka0aA=;
	b=0PnSumVsZjRwlN/YDCyO0uwjtcbyXEJmmPDnAcU+4fQ2nZZ6dJ3Q5iQtM3ko/gHvqN8A
	 QgarK+B6LJXHoWD2cO7MY1fajjzL4xRoWWSy9RvmIWDkdKzaXTNg3XhNglKDSWbvTQtxI
	 aTMDd+GaSxzIX3b/u3KSqaBDF5m0TMTWwy99pUtLP9Bxbxav3yPga/CK/dTWaeUmPgNrD
	 bcLxoP9/OQE83iP3+NQLD54LiVD4QnrNbIe+tA5UHbErqLmQUYhnTpvozqgP0t0GBKVrk
	 nKLr4nQMhvkL+a8np7ZGlWFwJQ9tdKYL91nbuaRYI6eNAytU5Zta2s3642VUc1gwK2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KP0WnfdE;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C92D606A32E
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 11:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C92D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KP0WnfdE
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c559930c761so263975866b.2
        for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 03:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594911; x=1798199711; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HMZr1m3GlbcLByE5J/hVhsWH82SJVJPtg3xugaka0aA=;
        b=KP0WnfdEhpB6OXHoxS4xYrHN+kqJ++wxMURIC1tl5ENn3AWLoulSQ2ONKqdqyRiHhN
         rvUBNTe87+C0nIfd4kbFU4uSPtwBppR5ogT88GAu9EPuV1dt/QeE0qgDZa6SPUQZhY/j
         Vnuv97p9aCYW+asNUwL4FZMfWNdSnuxgWFPFmUit8E+4N21/JIAUEyS88Luj33DUavKF
         3Z6udCsVUzMhUKM4D/PrQSdjJO3EQS96D7OeBh0yDVaMInvX380VN2XrdhcnngSTVH0B
         H08G4WDwULbKyv+/9sZHhoNDV7IEpl6Q4/rEbhAU6L0o6twA43U65pumeIyCubamvrtt
         4omg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594911; x=1798199711;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HMZr1m3GlbcLByE5J/hVhsWH82SJVJPtg3xugaka0aA=;
        b=o/QRIGYpmCVHGalh5PjMFzSrRosjkIT+2R+TGV77I+myd12UrW2tHZKPRZh63u1LvT
         JfVjnn+RkoAXBwyrh4bMOvh+yjveekWaJ3y0qHRFNKD+2YED++6tI+/mn1VffO2KV+zi
         hCUVsQqffNfITLqbstmiVhWFLg8IhqG7PbNWgu87NoEmX9gxSybQUDk/NyFGgaCzalOj
         7WA2qVzVTzDl4igf89gHbSRMLctNFnxjhGCuwEoJHtEVx4OxjzsEvXTpe6iKDGxtTsWO
         Rs2U0VpraBzrYD8R7c3UQcqy5G5hMHVXIubcjdAgUpWfbowCNsVAm/fylVFa9I0LmVIJ
         TfAg==
X-Forwarded-Encrypted: i=1; AL+hErHis7HuQBKVug6nz1FQ2j3xkx5QnN8n3EaA2Xz6FW+0ajc1b+h5AfOw72GfFeuMaD7XTAZ/ng==@lists.linux.dev
X-Gm-Message-State: AB4q+uEPEgbXtzokvo7Kc8eyJ1rT0pxFk0RSx1ReUTXI/DGwJdMHCVM6
	NjMSJ3uJFVLYHHxF2z+bBaMOXnaOEBSPNN5IEOI0BCLCFbYlfGK0qPLm
X-Gm-Gg: AZFdTZduVZOAJY8B/r8JapByHkMpZbCbGZhOKkJqlCBs6M/QcjXpi/tfjDot7ctbEwa
	cEEef3qHa0XuLLJkdBP6c7Va0jdfImPlimlrzmUACrbGRPaJlmQOYaIh5FjoIlEIylBVr7QaxW6
	0KJWPbV7xhAi5axRq5X+hV+Eo16y40kWBuNxi0pCjz7hdC3fVB2LhpUQOeFQnutEU15GUr3jxbf
	6NxZ5UOeXQwgVV0JtcbOy0rdsb2UOgoKZfN+oEhvFwgtmzNNT6LgEHtj0QDqG5odeCi4MrXzR+G
	n+Rsxu3ljN3DQIe4kdru8P/aoTDQNLPJh7+eXdxOOvdbaI9KBxnkMrKS9JQfTS6noWikYluFwEW
	9hQ+Jc4oGPvhGfmRQ2zhlZ7miWrLbOJxJHo4XA4rOAHDrWgz/Xo5yegEdIrH/l7sMC1yp6hk3+b
	4AuLrHOqdEoZzz3iRl1i8Us0+Q1BAbc4C6U/kZdpJEiKohvnqlI0xk65wEeYtMrN9YyItrR1qxY
	Jbtkfu31XIA/ylV50FVX5LG6tgrfrgl0q1CzVyJG7psUk93s3FbLbUo3Vm3KOuJjfWhekvaJ5gE
	XzkJtBrhFwqdSg36DFF6OGh+Zfph272gIJfBoBzSEufMjPxRQCCyV1X5GBLBTg==
X-Received: by 2002:a17:906:4fcb:b0:c55:90dd:4aae with SMTP id a640c23a62f3a-c56a3278da3mr361778566b.5.1797594910559;
        Fri, 18 Dec 2026 03:55:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567078191fsm260962366b.0.2026.12.18.03.55.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:55:10 -0800 (PST)
Message-ID: <31ed6eab-d237-4233-9fb4-5d7a3f2be71c@gmail.com>
Date: Fri, 18 Dec 2026 12:55:08 +0100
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
Subject: Re: [PATCH] iommu/arm-smmu: Work around Qualcomm SMMU-500 TLBIVAL
 granule issue
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
 will@kernel.org, robin.murphy@arm.com
Cc: joro@8bytes.org, kees+treewide@kernel.org, gregkh@linuxfoundation.org,
 dakr@kernel.org, panchuang@vivo.com, prakash.gupta@oss.qualcomm.com,
 akaieurus@gmail.com, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261109222214.3988154-1-sibi.sankar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konradybcio@gmail.com>
In-Reply-To: <20261109222214.3988154-1-sibi.sankar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/9/26 11:22 PM, Sibi Sankar wrote:
> From: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
> 
> Qualcomm SMMU-500 has an issue with TLBIVA/TLBIVAL where only the
> base-page-size entry at the base IOVA is invalidated, leaving stale
> TLB entries for the rest of the range.

[...]

> +static const char * const qcom_smmu_500_tlbival_errata[] = {
> +	"qcom,eliza-smmu-500",
> +	"qcom,glymur-smmu-500",
> +	"qcom,hawi-smmu-500",
> +	"qcom,ipq9650-smmu-500",
> +	"qcom,kaanapali-smmu-500",
> +	"qcom,maili-smmu-500",
> +	"qcom,milos-smmu-500",
> +	"qcom,nord-smmu-500",
> +	"qcom,sdx75-smmu-500",
> +	"qcom,shikra-smmu-500",
> +	"qcom,sm8550-smmu-500",
> +	"qcom,sm8650-smmu-500",
> +	"qcom,sm8750-smmu-500",
> +	"qcom,x1e80100-smmu-500",
> +	NULL,
> +};

It's not inconceivable that this list is mightily incomplete and
finding out whether a device is affected is difficult, or at least
very non-obvious..

Is there a chance we should simply apply this workaround to all
qcom platforms?

Konrad
