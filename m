Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548900;
	b=Qht6Odwf4tH7JngMHL4MvNmlvR5dmrOPOtDRpeGthtU3VqMKx0LoQgnu2nHTSISIyV4O
	 cdgRQgjfUehJ+78i3u1ukoA8TVutOjapy28Bhr0mpZtAUi06Z6kd1Eh0YqIQgkBIG+v87
	 3QXJDZUnbcQclF3WBjssAUUVKRzvgvJcdJP6KKJAZPXnUkQOQGvtnmn0fxi1SWa9TPW/s
	 BiOlny2wMMcCIOPuCuRL0zVnsePziMIhLlMGw+wrMFUqoDMzfFH5S8j8x+NUliHtxpkkI
	 O34nnOlnBwA6bHtsLQLyHb1lGbPPZMBh10E47+Ks2iV2DVcKOWWxeei0WZVwYzB/ucQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548900;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7nv/JMLBohESzTF0LqZAbQIg9aKKIY0U/2I859XmzgQ=;
	b=1WJioWokFjFjC5NoiAikFduJIRv6PpBEy1rpN0w/FmlFPMbVbpaikKWtFlmnY9aDhNxD
	 a3ewbJU3XdEEQZXpwqgUUmdzK5IgQrAXtEo2e6nd0JNLrwOouwP4Tz/m0zxWVi1u5Qi67
	 IEcIJ9gtPeS3Tt08YK5DODAh0EW5GcF5I+6OUFdB7mlpXcufkaFp48XgHQ8UI8xNkdSXX
	 +3nWN0VHYppLLd2aWVVZNobSUSPxMj/uzZUfVwEwV0y+Txog+rMlkK3zSMqiHOrf7TmOY
	 4cwb0V3gEGvU9T9fzAp/Y+ci3o7CxnUxOpFq/dyOaawj+sGoF0hGSE1r+jBF89NR7Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+jcDaYD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB80606A686;
	Tue, 29 Dec 2026 12:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+jcDaYD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4452C1F000D9;
	Tue, 29 Dec 2026 12:54:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548899;
	bh=7nv/JMLBohESzTF0LqZAbQIg9aKKIY0U/2I859XmzgQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j+jcDaYDGM8PcvXsv7vKYAVu20+sTxKYFoiUnapjlavfxDpKsc4OyhXeguPrq3V6l
	 X7PGioG7S8kbh+4Yeweaxh1LQmcl+OuAMlUMMhsWw5FJD59kph70Wn+yF+oliHPmmv
	 Zm7ifPrwEnE83TBoojkGehyrehIEm88JtJBfvS3k8fif7vJSw4EeXe9j/m2UsDF/GG
	 WXiXClY6Nc8U1xFRcr/8BpQbwtIlNUGM1ufNsMAV2eOV4bbvrztAQ5hbl2DLej6Z4m
	 8s7MlPw2E7i69j/BQKiOi4ZTCoiDGREQDAMR3gUtOf6jsrD4CUy2WIxwKYkxhKXeHP
	 WZBcNdAaOOCFA==
Date: Tue, 29 Dec 2026 13:54:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: congcong.yao@mediatek.com
Cc: Yong Wu <yong.wu@mediatek.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Zhengnan Chen <zhengnan.chen@mediatek.com>, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, devicetree@vger.kernel.org
Subject: Re: [PATCH v2] memory: mtk-smi: Use contiguous MT8189 IDs for OSTD
Message-ID: <20261229-roaring-avocet-of-assurance-c3b1a0@quoll>
References: <20261229-8189-smi-ostd-id-fix-v2-1-3ac95bd986af@mediatek.com>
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
In-Reply-To: <20261229-8189-smi-ostd-id-fix-v2-1-3ac95bd986af@mediatek.com>

On Tue, Dec 29, 2026 at 05:26:13PM +0800, Congcong Yao via B4 Relay wrote:
> From: Congcong Yao <congcong.yao@mediatek.com>
> 
> The MT8189 memory port binding assigns IDs 0 through 12 to its
> 13 SMI LARBs, while the OSTD table uses physical LARB numbers.
> The driver indexes the table with the binding ID, so some LARBs
> receive incorrect OSTD settings, while those without an entry
> retain their default settings.
> 
> Prefix the MT8189 SMI LARB ID macros so mtk-smi can include the
> header alongside other MediaTek memory port headers. Use these
> IDs as the OSTD table indices.
> 
> Fixes: 771c036d72ee ("memory: mtk-smi: Add MT8189 support")
> Signed-off-by: Congcong Yao <congcong.yao@mediatek.com>
> ---
> Use the MT8189 binding IDs to select the OSTD values for each LARB.
> The per-port OSTD values and the numeric binding IDs are unchanged.
> 
> Based on linux-next commit 742bc5bf1c12.
> 
> Changes in v2:
> - Use named MT8189 binding IDs as OSTD table indices, as suggested by Yong Wu.
> - Prefix the binding's LARB ID macros with MT8189_ to avoid name collisions.
> - Add the Fixes tag.
> - Link to v1: https://patch.msgid.link/20261209-8189-smi-ostd-id-fix-v1-1-e5658ef3eb54@mediatek.com
> 
> Changes in v1:
> - Reindex the MT8189 OSTD entries to match the binding's LARB IDs.
> ---
>  drivers/memory/mtk-smi.c                           |  46 +--
>  .../memory/mediatek,mt8189-memory-port.h           | 394 ++++++++++-----------

Bindings are always separate, along with a proper explanation/reason why
doing that.

Best regards,
Krzysztof

