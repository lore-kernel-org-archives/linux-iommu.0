Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469800;
	b=pnJqVxuIn2vgppJSaND5grttdwrMxwrOEjEWaskefWGo8tFgKgk6C/HzganmutGBpAFA
	 sUomGYkOqAe1SN5DC1ruyPF19ppD2I8l2CGSMW+twDJUVl8HVkUVRDAmxy5GVslTNbQeg
	 APFM1vZyIgRXQTU7WaJBoN7hB2gJqPBoSRpmX6EWqqz4Suumq3FUjPrO5A5iKwlYn8fHg
	 YkDqimeDW2xP6Z6yIqAeHfs6eJNrxj/HicpjARjTMCeJruAVzVciazRiUS3N4zzkSm2zU
	 8gX1QVetuBNz6qipOv3s/KTf6p/uT8in82yrNRRUumM3qglvqHYzRKvIx5u3Tp1z5Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469800;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8QTLZqZSP9awwjocaCeGgUPe0XLHxhOZ3M4dfBe9R8A=;
	b=0PFaq2/XiPvq4wcjQVflZESPBc/XgQcZjqJ25zy3m12JOG0x7RJv1hKYBWEtqNZzWvG8
	 uSiaScNkRz9fygcrXehA1Jq+DcpriO97qUK1+HWTok6Xw4hlfOcK3U46JsrDMrpt++Daf
	 2R7JCjLIjq45CRmYZpAa1fZzLejP/HAt13wEIP4oa+Lwo6ENoPzUgWeOobS8aCY8CXhLR
	 XR+RXA8PaLFfiwyX40KkljVARRNHKg1Lbc9xZg3xVrm+dUcxiuBBgIqImkpd50eWmMToi
	 +4oP3bl4izXb/1DKtzFQUJTt/MkYNRQPwYxdE0zpc9/EdOw00VhHVJ2vxQhFc0oum6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHwmCq9Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73062606A682;
	Mon, 28 Dec 2026 14:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHwmCq9Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AC181F000D9;
	Mon, 28 Dec 2026 14:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469799;
	bh=8QTLZqZSP9awwjocaCeGgUPe0XLHxhOZ3M4dfBe9R8A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lHwmCq9QaltrlsbDdbWCkeMoK2V41jHC115hANIq0Etk632M66kggZkYjGMDYUrcO
	 FIcdIagcGe7dmbJsIDOXLyKdWVGMUWjKx/YcaTOKRhY6iLMhMg7qpg3r6hMPFIH0XH
	 umLybiO1MlU6TIRiozB1qfqeuEqlRWPNsmxoJvFaqflzWCuirfDZZP28o5aVal5IQQ
	 68dQqbvPYXK5CCOdOiwAUe1xP+OWxodlE/tayUt5FIA7vDZWrtm1wIKEI2Y/5HtgcB
	 IHWlk9dUZWEVgD8ADz1MiKjlEx9VPa2K/n4FTwp6NqFIzw5T02xWY1/F7aBLlT73yX
	 VtKfUZZQZQUKA==
Date: Mon, 28 Dec 2026 08:56:38 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Robin Murphy <robin.murphy@arm.com>, iommu@lists.linux.dev,
	Martin Botka <martin.botka@somainline.org>,
	Conor Dooley <conor+dt@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
	Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Dmitry Baryshkov <lumag@kernel.org>, linux-kernel@vger.kernel.org,
	Abel Vesa <abelvesa@kernel.org>
Subject: Re: [PATCH 1/4] dt-bindings: iommu: arm,smmu: Allow interconnects on
 non-Adreno SDM630 SMMUs
Message-ID: <179846979753.4177386.10825769130351014188.robh@kernel.org>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
 <20261224-sdm630-mmss-smmu-path-v1-1-59eb5f9fc6d7@gmail.com>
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
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-1-59eb5f9fc6d7@gmail.com>


On Thu, 24 Dec 2026 14:37:56 -0300, Fabricio Akio wrote:
> The MMSS SMMU of SDM630 and SDM660 sits behind the multimedia NoC and
> needs that NoC's bus clock. The CPU reaches the SMMU's registers through
> the same NoC.
> 
> Allow the interconnects property on SDM630's SMMUs, except on the Adreno
> one, to describe that path.
> 
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---
>  .../devicetree/bindings/iommu/arm,smmu.yaml          | 20 +++++++++++++-------
>  1 file changed, 13 insertions(+), 7 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

