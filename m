Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485126;
	b=S1Oi3E+LrdMKEQcIzqOGi7lK02GwlrpnHbLMCU2H2+xCobwWJ+5mBJIGZrPGyMLQ5Dzl
	 tY6VqjVKkpHsyM1EmZFya4Ymd9Jag275alpZLWPTBQB9s7HuiTiImZ3YkrcetUsj9maGU
	 LGTNCRLgVG+VfC4VCD/L+8bEukVeSRppwHP97yWb6Pdhr2Cx5UA7IhPczzPV9LuFehDZ6
	 OjM8kqtSRg02P6JRzLGqctmr8fPS7St3KqHbhpoDDqyiE2+t29jvw3ddQrFaB+LplT8Bn
	 0W62wzSz4L3E8c+3L6HKAsL5tQDg2YX+VS96CU0F8Aem7H/QrxIDM9u2s32oA/ZGlgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485126;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xhAT6OFg0cY/ZAPpXg3BsEDHeuBs+Co4/8QtsN5gsOY=;
	b=yNk6zWKyLhTwAYoam62rCD1YDmXPmW19kuyxhT4u8z8aDulClckyHRH1DunaUi5v69qn
	 sxqMhOps+KZ0uQ7s+Yhbu/vKA6Omcz5UzlYNBFhrwGNntuxBmuUHRfDbVcE0cb6cT/sDu
	 8c8UA4wkvTo16O94chQfi5k1nwFMazvHBh8ukRl00Q6n4uAPHClp33ybNKabfCl0Qu9Gw
	 +xQsJ4S/hFZA68IBwU6W893fIxak6Mt4uAOEVOBEWlBz+s4Tj0U5g3WF8JRbGmaimoLVy
	 LZlneSPws/vr5DPJjLLiFCRHQWGtPBoNu/49/XMcKqIbPLpFjh3HTGRArUDnuJtJLBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=fi3SgfnD;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=rFxamuTc;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC72606A33B
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 05:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC72606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=fi3SgfnD;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=rFxamuTc
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=Message-ID:Subject:To:From:Date; t=1797485093; bh=xhAT6OFg0cY/ZAPpXg3BsED
	HeuBs+Co4/8QtsN5gsOY=; b=fi3SgfnDqQQpN+5Ov3XVh1D4GCDLAVB79jF2UixSb2w489VC3c
	EfyU9VZqGsmyemPc7iYFPd7Ix1RonNMndNBw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=Message-ID:Subject:To:From:Date; t=1797485093; bh=xhAT6OFg0cY/ZAPpXg3BsED
	HeuBs+Co4/8QtsN5gsOY=; b=rFxamuTcAM2ITxB6iU2oEa+toPj5pG8iD/4q0nl3yp6LFxNvIa
	Zbpca2xXpdPIaSiVodh97/rXmQn0sSH3XVGHqUX8hcTNlk3roZdO1DYCkxvr7FRjz8/X+OgbNlv
	xAgRGoUDr+PYXFZ02lwZXQbLXJk41MxetsYnbHjaJu4hnTFNNrqb+/QtSdSCF1Qf7L+w/RFLCP5
	FgQcNUpE9B+FSRkT5PdQ/aGwSZxDkU3vzLGCL5TfKhD9ihh7MPoYspGCvweRdVMszJtFWRvULvn
	75DfiE5zCDnfWnoLblkY/l5hqq4X7qZqcKGpujkRPUWTMPvrZTCM9ESKeL/0diiUSKQ==;
Message-Instance: m=1; h=sha256:oZ1KRELhh8otfLeHh1ux6GBUIHQWmRyoHdc4cGvB
	psc=:nPxXTlsbY7itE4bEYDLzgp17dpovUh0p36ELPP17LkA=;
DKIM2-Signature: i=1; m=1; t=1797485093; d=mainlining.org; mf=PGRhbmcuaHV5
	bmhAbWFpbmxpbmluZy5vcmc+; rt=PGpvcm9AOGJ5dGVzLm9yZz4=,PHJvYmluLm11cnBoeUBh
	cm0uY29tPg==,PHNlYmFzdGlhbi5yZWljaGVsQGNvbGxhYm9yYS5jb20+,PGFpeWVuZ2FyMTk5
	MEBnbWFpbC5jb20+,PHByYWFuQGdvb2dsZS5jb20+,PGNhc3NlbEBrZXJuZWwub3JnPg==,PGNv
	bm9yK2R0QGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9y
	Zz4=,PHdpbGxAa2VybmVsLm9yZz4=,PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFk
	Lm9yZz4=,PGxpbnV4LXJvY2tjaGlwQGxpc3RzLmluZnJhZGVhZC5vcmc+,PGlvbW11QGxpc3Rz
	LmxpbnV4LmRldj4=,PGZpbmxleS54aWFvQHJvY2stY2hpcHMuY29tPg==,PHNoYXduLmxpbkBy
	b2NrLWNoaXBzLmNvbT4=,PHh4bUByb2NrLWNoaXBzLmNvbT4=,PGhlaWtvQHNudGVjaC5kZT4=,
	PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5l
	bC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:mm8Efe5WW/OjROJ7bS9DFKApBliX
	LSXDFBvtst/LfSoTF2XeM1ufHgkJolEvUmrSMDhmczZeFpwQiCrVrg6fCg==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAAsWIzY=|v2-rsa-20261206:rsa-sha256:mqpaWHteUbepg+jILQokhxT2St2X
	ZKB+TnLZM+/kR9hiRhVS3ZLa4mjzDE/hzBOa66E+og9Af6ftG2sBDiAjPIOoy/jtbfNoPVbT
	w66iaXn3CAgMb66AzHqeDiGlnK1MTBrEjJX6f7Rg0TjQF7PGYdRneBnelIYHalwPrs+TU6fq
	2HEHWdGA0bs54ZnrAmvHWrS/iQOZcN8hjNY+mAHZd7oXOlz6jD6+uMrnDA55g36Gh3/0W4Vg
	9QT0Ue8d+46gwRuHzcyudsSMkjTUTJ1LN5I8oVsOGUuyxiRONdov6ArGk57lGeEMeTuxlm8F
	K1In8mixDXcrmVzD9cHlarwi6g==;
Date: Thu, 17 Dec 2026 12:24:44 +0700
From: Dang Huynh <dang.huynh@mainlining.org>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Niklas Cassel <cassel@kernel.org>,
	Pranjal Shrivastava <praan@google.com>,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Finley Xiao <finley.xiao@rock-chips.com>
Subject: Re: [PATCH v5 3/3] arm64: dts: rockchip: Add the clock and reset of
 the RK3588 PCIe SMMU
Message-ID: <ayNyHA5hWQbqMWy9@melt-pi5>
References: <20261210-smmu-v3-pcie-pd-v5-0-05caafd9401b@gmail.com>
 <20261210-smmu-v3-pcie-pd-v5-3-05caafd9401b@gmail.com>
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
In-Reply-To: <20261210-smmu-v3-pcie-pd-v5-3-05caafd9401b@gmail.com>

Hi,

On Thu, Dec 10, 2026 at 08:14:35PM +0000, Arun Iyengar wrote:
> With no PCIe controller enabled (e.g. Orange Pi 5, M.2 in SATA mode),
> ACLK_MMU_PCIE is gated as unused and reboot hangs in SMMU shutdown.
Tested-by: Dang Huynh <dang.huynh@mainlining.org> (OPi5 v1.2)

> 
> Fixes: da92d3dfc871 ("arm64: dts: rockchip: enable the mmu600_pcie IOMMU on the rk3588 SoC")
> Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
>  arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
> index aa69fd3793fd..45c1bb335447 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
> @@ -559,6 +559,8 @@ mmu600_pcie: iommu@fc900000 {
>  			     <GIC_SPI 374 IRQ_TYPE_EDGE_RISING 0>,
>  			     <GIC_SPI 367 IRQ_TYPE_EDGE_RISING 0>;
>  		interrupt-names = "eventq", "gerror", "priq", "cmdq-sync";
> +		clocks = <&cru ACLK_MMU_PCIE>;
> +		resets = <&cru SRST_A_MMU_PCIE>;
>  		#iommu-cells = <1>;
>  	};
>  
> 
> -- 
> 2.55.0
> 
