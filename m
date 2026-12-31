Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713278;
	b=5lpHskMhV79Mlu6DWT2kK4nDEYR9ytsUcEYnAh/e+hZ3e8RClRlawVORNMUH5/8iHKxO
	 xhJ9uNOVwhjhHSm5q2AzvAjf9KrSfR+szFgKolz0TYo7X098cqpfS9YRwXYZm6/rPNkfz
	 tu8Uwnv0SubCyWu9KXqzZEwMqVK3s0a9fxwT11nTWImk/FmXxXwQGmuVBd8gIb6SdQ6pT
	 Yc/YrQLjxBmt+8qfarggQX71zzppucWC5YKbqCy3FOjt96XOzW6AaVSXFNLMthsjImb7F
	 MzgvDJONLVsbT3+5gU6e1oOz2JJzKargwwE+502J6hhJbTjOtrOt/MombPF91pjCSQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713278;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tjQue3lWg/IftJNeU3JmZfwEXQk9bDJ+ciJj/Hs5sKg=;
	b=ZS6VAwGJpcsauaFVz+2U3aChVTjq/50zu4rtKHHUKROo/3zMGXheY7jEaDXYthX/24nG
	 w5ylRtXFYv6djsPuZyVtBskYFFBOHt9SQorCdtO6l64MChtxgriFpbBeIR/rNCK+5mcL3
	 Nm5GvjYj+oz6MeTfqJUkgWbuJzLnxQ8HgE8nQ63NsuUNTTJEdfk+tY6QjSpewnIba/uyY
	 2/71/45psS0ReiPY1uqOfPqoTf5yZNOSkMzikpza3EGsG4WedVzhEMVkbKTffZmwWtg4G
	 bIjXmwjh33NkGHii0wiGSHmWUYzRL8Bc/yjzFKHwWXN6tb87g/isfGgqdGuLoTlDhKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WWYuNZ/z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1757B606A31F;
	Thu, 31 Dec 2026 10:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWYuNZ/z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B10961F000DB;
	Thu, 31 Dec 2026 10:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798713277;
	bh=tjQue3lWg/IftJNeU3JmZfwEXQk9bDJ+ciJj/Hs5sKg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WWYuNZ/zq/9LVFG0m/k3id6BUMa/ckYkdSx6b03btRnOQPR0NFPFZzOCo7Dvc2JeI
	 heIlp0bPwJASiYkfE6GNSdkZyot83Ctr62tzy6CDGCE3b01d/srE4skd1S5o2OMqC5
	 OlOBgd8o6kORT6opiaDY4mpYAmeJhTX2GyLuqmBv9MBJ2utdcaye/Sx27DC6Wd3wt/
	 95CbiyEHTcgmUJolVPtm/jchBEpFm4TGOKiq88FGYmn+rmXLdvIUMf1kOD+U/jXu0P
	 c5nIkEEtps6wHqjuo6oOsUEcnSNaRSDRpAuUD7HOce+f8i0hqTFZsOs+nCSa+vFR3X
	 cHNzvdWOXT0iw==
Date: Thu, 31 Dec 2026 11:34:34 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: devicetree@vger.kernel.org, iommu@lists.linux.dev, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, linux-kernel@vger.kernel.org, Will Deacon <will@kernel.org>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, linux-arm-kernel@lists.infradead.org, Igor Velkov <iav@iav.lv>, 
	linux-rockchip@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, Detlev Casanova <detlev.casanova@collabora.com>, 
	Robin Murphy <robin.murphy@arm.com>, linux-media@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: iommu: rockchip: allow a third clock on
 the RK3576
Message-ID: <20261231-great-steel-kangaroo-bf05b2@quoll>
References: <20261230043030.3150867-1-gahing@gahingwoo.com>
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
In-Reply-To: <20261230043030.3150867-1-gahing@gahingwoo.com>


On Wed, 30 Dec 2026 17:30:29 +1300, Jiaxing Hu wrote:
> The IOMMU of the RK3576 video decoder needs a second bus clock,
> ACLK_RKVDEC_ROOT_BAK. The other IOMMUs with this compatible have two
> clocks, so make the third one optional.
> 
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
> ---
> The binding patch for the RK3576 NPU MMU, reviewed but not applied yet,
> touches the same lines:
> https://lore.kernel.org/all/20261222041731.2543354-1-gahing@gahingwoo.com/
> I will rebase whichever of the two is applied later.
> 
>  .../bindings/iommu/rockchip,iommu.yaml         | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




