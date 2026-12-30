Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618161;
	b=0X0Wki+0I05lfHSqw/+GAJ0Xn4r87Qg1UUUCSI+D/agzBBHATi/4cuCDByBdb1DNV5ry
	 AMjocrfF/GS3RjBjH9mgSyYmLTrm/D00efXvXRS5l8v04pfpk1e3lftXYiutf4vTSG70z
	 /JTdVmdJcVElkZMZZ7pKehPKgwSXOKa8FBxtkHS9rJhbJxburFxSwyQWzFQcoFjhnztea
	 a/W3jxpYDebTzUm3nv/AGtUsyDz5ybq6Vlm/Q+Eu6eZXZWYFyWSeXXkPNGa14JvlnazO8
	 H+w+cImpaUXTV9x/a9qEX0PI7vYZ9ld5ma/Bfd2IXsCR9B/l6k4TSTMrEx6L6hO0WTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618161;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MMgL3DFMIljAnfo2vghO9iBCzUF/U32w2EsP5pTgv3Y=;
	b=Ef6IJ8PWPWQtFBgV0ATtYho47btpm54ZOhWX+pdmdRzIE8+C7PJiJ/EoVfcBJg3fSSD6
	 2+tw4rVHoNAM4jWEZVHp/njSx+e6kCfVrAm/lSQrImWiJr4u0yAUdOoM3aeLEKv7Rdhdd
	 /2Kly+Wl366AgeeDR8FkKDbJXqNgD1KO4JqEJLEOa4pSXGCgmbb96L0ivqNqeAhe8sJ8c
	 PgXHy2t7OSVPqd3VweENgRXD3/lMtAUbt4pK8Gci/SdTBbOtTXhkkiagQ/xFJ1SeCt9wl
	 xm9BJDNXGWx5DRKZkPs/Nqbea1naDX+A/sJMxLjyp+9m825W88x57udA0dpllb490pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CGo7hiIJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6372B606A31F;
	Wed, 30 Dec 2026 08:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CGo7hiIJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 292171F000D9;
	Wed, 30 Dec 2026 08:09:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798618161;
	bh=MMgL3DFMIljAnfo2vghO9iBCzUF/U32w2EsP5pTgv3Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CGo7hiIJr38rXxfkCf14a0BUGGaidxuzImfaAfNekfZd2Uzb80FR8+eW/5amZRiLs
	 bFpJqwK6E/EhmyL/26Xr4PPKv2jA1GgK2ExYdIqHyccEMji92aqLrLjXxOcwJTsM2e
	 TAh3t3dV7s3hv46Q2F7CNxBFhW3ahdczgYx3IeDlHibmmyUJrJQ5E9HC/B/LR4Qwil
	 F0rpgm57u8PbomeGDXY4H8km3kSFoq9UdV1Dh+Ezunpg3LLuONqTgJqmbpjeoIwCcy
	 nXLZF7dfi38MpRGd8U1PnuBb7X6pGyzslymzNQJgAiwjZCkCr0l6RU7YEs9iXdzYzL
	 yq46/LNg37b2Q==
Date: Wed, 30 Dec 2026 09:09:16 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Rob Clark <robin.clark@oss.qualcomm.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
	Marijn Suijten <marijn.suijten@somainline.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jean-Philippe Brucker <jpb@kernel.org>, Sumit Semwal <sumits@kernel.org>, 
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, iommu@lists.linux.dev
Subject: Re: [PATCH v5 03/25] dt-bindings: display: msm: Add Qualcomm DCP
Message-ID: <20261230-thick-aardwolf-of-attraction-fde4c3@quoll>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-3-a036104d5bbf@oss.qualcomm.com>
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
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-3-a036104d5bbf@oss.qualcomm.com>

On Wed, Dec 30, 2026 at 11:42:37AM +0530, Jayant Shekhar wrote:
> Add a binding for the Qualcomm DCP VirtIO display function.
> Document the framebuffer IOMMU context, DCP INTF output graph, DSI host
> indices, and connections to the external display chain. Firmware-owned
> display resources and internal paths are discovered at runtime.
> 
> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
> ---
>  .../bindings/display/msm/qcom,dcp-power.yaml       |  96 +++++++++++
>  .../devicetree/bindings/display/msm/qcom,dcp.yaml  | 177 +++++++++++++++++++++
>  2 files changed, 273 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml b/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml
> new file mode 100644
> index 000000000000..4d827d39c711
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml
> @@ -0,0 +1,96 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/display/msm/qcom,dcp-power.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm Display Co-Processor (DCP) host interface
> +
> +maintainers:
> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
> +
> +description: |

Do not need '|' unless you need to preserve formatting.

> +  The Qualcomm Display Co-Processor (DCP) is a firmware-controlled display
> +  subsystem. Its host interface comprises a VirtIO-MMIO register window and an
> +  IPCC mailbox channel with an interrupt for notification signaling.
> +
> +properties:
> +  compatible:
> +    const: qcom,dcp-power

As discussed some time ago, you need SoC specific compatibles. Only.

Best regards,
Krzysztof

