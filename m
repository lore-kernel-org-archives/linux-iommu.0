Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020042;
	b=msG+EJ/K5yDoIfsS2GDcOyCvY97emOqdCqTFYOjC56cijfc8GSrrYjy5WxuC9TMFrjKQ
	 scRJeEymyAnlQ0edDpnNLGXgBdKIL/0pZHOT2BAhuoXHgAVfm/1LSafiWSj5wUm9y0bGA
	 yiZnTU5oi2b8VnMcZjXi00RFuGzvR8XA2U1vGLQAOnHxQ8BWEQ+ZHLRXPnIC68KlaJtYX
	 SAwxlKKZO8vwdNcNM70FJF91zXUOCNgUtVjvLGgp16tWW4sSq9c9WHsv/190UGdP5a2fG
	 8uM2HAbFOcXrry82pFiu3nn9lhWqVmd6jXdxsAPWMscfW+luDrySVsa6Ej8rjGogrDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020042;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nNraKFvYFP/s0DB/RT+nACsuAonR7C1bVm0P/AqOaKE=;
	b=HwoRyL7wLlgv3aIcDV8HBBTAvhOnQmCGiyxRpJ01cdGDq9iBizgku7MUB+zNulEnnPyi
	 7n4bFG4DokDMsDO4bJutJbXOiLn+rcMIZDWIRVIbL3Jmg+fk/i2Ng4yEsfMuKiWxpVV3C
	 XB5VcwAALeT+Pih2eraq9iB/55xtZg2lRIwdMF2YqAQAoOQZOwNgxNGy0yLrlPseii80h
	 CGLy/IFe9M9Rcqr5tD9pQ1ABdPsxRy9bKDT4h0XFyYPUseURcgo7GbDGA2gwV48EizFsH
	 ql3UKZQBwE0az2bFdLUK60oDZe37sW/Q8CuN15boI8sq6nPJpPPLUbqVGLMMuDMPXeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNJCM1qu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4A8606A333;
	Wed, 23 Dec 2026 10:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNJCM1qu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ED191F000DB;
	Wed, 23 Dec 2026 10:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020041;
	bh=nNraKFvYFP/s0DB/RT+nACsuAonR7C1bVm0P/AqOaKE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZNJCM1qu1Mq+nOm+y/bingYrP0+jNfdGdTANeQXyDFahHG3ifxVDazfLq3DlS5W98
	 hS2QHHHgCMWSxPL5QAtAyjgWcfvVHRbPn+SdYLv8HBWMfHUBegf6yEFrVHuC5rqlNN
	 UwjNVdj8uvFHHEHtKikwPqwwfhERSiUGgelMf5egVzC3afoX4X7Li9VLH9GOwmrap4
	 qAFJyYpXIkYEo3jPAcmKLHbqDgd1/jd+M/sKoRJ8LVbhfsH/5QKvJ4m7+O/hTfvu82
	 OF2lu9M9C6SoHD3ePOcyX8uMyueb5z4SnOQwkjakjdHGJhCGCEOlIiJJ6BeoNtJ81a
	 H0zNUdUBtvANQ==
Date: Wed, 23 Dec 2026 11:00:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	=?utf-8?Q?Micha=C5=82?= Szczepaniak <m.szczepaniak.000@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Luca Weiss <luca.weiss@fairphone.com>, 
	devicetree@vger.kernel.org, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Stephen Boyd <sboyd@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, iommu@lists.linux.dev, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Alex Williamson <alex@shazbot.org>
Subject: Re: [PATCH v3 02/19] dt-bindings: iommu: arm,smmu: document the
 MSM8974 GPU SMMU
Message-ID: <20261223-ruddy-successful-wildebeest-d585ee@quoll>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-2-4a3c5e71e61f@oss.qualcomm.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-2-4a3c5e71e61f@oss.qualcomm.com>


On Wed, 23 Dec 2026 02:16:56 +0200, Dmitry Baryshkov wrote:
> The MSM8974 GPU SMMU is an SMMU v1 implementation that, unlike the other
> MSM8974 IOMMU instances, is not secured by TZ: the OS owns its global
> register space, so it can be driven by the generic arm-smmu driver.
> 
> Add a compatible for it. The hardware raises context faults on context
> interrupt index 1, so the context interrupt list has to cover that
> index. List clock-names before clocks, as the other entries in this
> file do.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/iommu/arm,smmu.yaml        | 40 ++++++++++++++++++++++
>  1 file changed, 40 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




