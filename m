Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442664;
	b=Qpyl7mgJ3uskk1gjY0uCFkUVPAx/xdZ9e1R9lW0QjxPd/zTwMTSF5eZpnH+GhRED5/uF
	 3H/LghuH5aLq/FevGZQy+V34JkYU1SFQQYujdq2aiPDjZo6cOdkSD2zMDGHRcjycFhsAB
	 AU+G3bSLwKdx1bpgyf6YRvhM+HyB1e5WgKtRMnQzzbpNsOwLXtsrOVmzb3oui2EAuh/7k
	 Y2MDO5ZFhA1m1D2sE/RMMCY1VVafjC4AzFiyc1L+GKB1iOxCquUtIFg4QLg6f+aSqe7g7
	 ycA73JQJvA5LhzplFiaHbca5652DW9UqyAJZiGvFZM+6uuVv47bas0R0dTnwvgVqgvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442664;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=I6b430D8sY4rj2EFGstWYpSeXygwvqL2+Gxh4CnJc88=;
	b=5EquQ2VHjCyifftKJoBCqWzFr9xd8wELpW9aRwTUq8rIFtPPLtlIFDQOP4D1AeyFx3Zv
	 zpmZNOrwlVZKqE0/8vPDcPNxSEkVKvl5DE+OB31v5qpbhboZTyZuMbdy82XEiz+y32//t
	 cBIubE8KFgD8dUZY+TUKibu2evhkEDUZdBlweyDSFaH1IK4ttptkYXOSdxpNvvZd0yHUM
	 5vXJatLtGR0PMoQt/ZxbZ20ULCWKZKxoIxb5U8tST0EK6FBbKFTv+EUfTIYDqeNg5+Kkf
	 LNt4v+Q6WOX3IMmVs471Bia+KdGaLI6aki11K9aflotxenXjs+SHWf8xNotwhKqNnaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEgPpn36;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFB3606A31F;
	Mon, 28 Dec 2026 07:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEgPpn36
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6230C1F000DA;
	Mon, 28 Dec 2026 07:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442664;
	bh=I6b430D8sY4rj2EFGstWYpSeXygwvqL2+Gxh4CnJc88=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FEgPpn36BrDXEf28T2ccoM+z8AqY2pvrxx/6dSWwlpjT4YEsldVCZGOuQklxNmYyR
	 FTtaKKtXL53ZDaWxcNvYnYBpWVdNxxbcULnmcnujIm6vCpLzwCGvQq2Coe2fAsxwN3
	 1vrNTMp2Ur4O/n67eSGtEq2yxaziGMu4LjjXWiq9Ag3XA6pEpM6tJg4cNWEfa+iwXh
	 yqW619Dz564F+8m0f64gSBWRDERQs/FsBYGRxaGBLgSNfSKXCC4l+tIKI1x1BjH6za
	 AmXCLZPQv7PppoP47vnesGxOOo3kbY74IyInvMR+GEQYfteiDOcaDJ6CxYhrt8K/1l
	 T/A0zMB7PfOUA==
Date: Mon, 28 Dec 2026 08:24:19 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	devicetree@vger.kernel.org, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, 
	Conor Dooley <conor+dt@kernel.org>, Will Deacon <will@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Srinivas Kandagatla <srini@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Bhupesh Sharma <bhupesh.sharma@linaro.org>, Rob Clark <robin.clark@oss.qualcomm.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, iommu@lists.linux.dev, 
	Bjorn Andersson <andersson@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v3 3/5] dt-bindings: remoteproc: qcom,sm8150-pas: Add
 SM8150 fallback for SC8180X SLPI
Message-ID: <20261228-passionate-grateful-wapiti-e9230f@quoll>
References: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
 <20261227-sdm845-slpi-v3-3-7c8e1e575302@oss.qualcomm.com>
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
In-Reply-To: <20261227-sdm845-slpi-v3-3-7c8e1e575302@oss.qualcomm.com>


On Sun, 27 Dec 2026 10:31:21 +0200, Dmitry Baryshkov wrote:
> The SC8180X SLPI compatible is documented on its own, but nothing uses
> it, and the SLPI has the same PAS interface as on SM8150: the same PAS
> ID, power domains, interrupts and crash reason item. Make
> qcom,sm8150-slpi-pas its fallback, so that the remoteproc driver doesn't
> need a separate match entry. With no users of the standalone compatible,
> this doesn't break the ABI.
> 
> The conditional for the LCX and LMX power domains matched the
> compatible as a whole, so wrap it in contains to keep checking the
> SC8180X SLPI, and drop the SC8180X SLPI entries the fallback now
> covers.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml  | 16 +++++++++-------
>  1 file changed, 9 insertions(+), 7 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




