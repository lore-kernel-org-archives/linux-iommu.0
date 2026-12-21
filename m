Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846821;
	b=azJrk1bJTlQCTVcDw/OhAkv5UOuRYS61qH32YsX6wF1KGqJGfME8Mu1/RittSHUCV/Qo
	 2DaO4PDUnWmpkautoEch+iUjng+SVA48G1NvdMg8N5zcWvqvadEx5Ofjl99OlIqeywG1D
	 KToDU0+d6yweEYljjaP2EBDJG+Iz9HxM5XIXsBWnhbvO4r4utlyT8yZVN84Z37COazRuy
	 kkh3LZcW4EXOkiN4z0RDK7pwh36bGqMQJQf03+LrvTPG27sZ8iT45GeTaRNnmi1nj7WK2
	 D6E8IL+kOKEbr0TjkJS5Orl313fvzb4t8qQNQPzkcFKCx/xaUkzkg6cjWip9wVxqZxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846821;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=AV7TjrIoIkysWIr4nbDop143l7hzqQpjbiABsNHdDzw=;
	b=5Qw3vKCR2liZp90rUQ1+3cNvPpF8DCxkj6ajkYh9O23g4u/J7GlgHFSShbdKTSeBXNSX
	 DmAIrR0Fcp3C2T9dh2QSduc7JCSKDgqxsG+IWvGXcX8VbV847zsgStJJgwFrc3FmgJSm/
	 31nDlM84M/SCtRFWrqThmgV0LyWpgba2auWZDuOYMfQZOtf2q0qg9T1mAZaAdl8nC0bxa
	 Pv+ADHFwKZYlfe5e/Q78TROvmgvalHh8D39jaRg3pvtQJIGyqpKOvyQ4bVRmV4d4bUStb
	 Kt2g7i3XO6kAE6+hf3cTqYN9HPHol4rVFkg0iMz6VZH+tBgo9UYLUl4i4SPCwLz7+GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IasceRvX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB1E606A332;
	Mon, 21 Dec 2026 09:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IasceRvX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CDC21F000DA;
	Mon, 21 Dec 2026 09:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846820;
	bh=AV7TjrIoIkysWIr4nbDop143l7hzqQpjbiABsNHdDzw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IasceRvXtpYk9O8tlZ75cr/27pmaDtlEwirlD6UYam8k/uf+uIAN9tD2AvcLTMysv
	 EUfFjFspTpd9qCk6DDZ71t9zSwhGSwBoc9ZPGqL6yQOwkJdvCfmWPDcYxnN8jzUn/Z
	 l8NxVslxFyILBPA53qIGJfEP2q62zHDT2AgsEv3W8WaGK3ouL0U0kmdhLZbta1mFON
	 dL2eDajZjDbWqYbYzzdxzmq6UXWVkptr3kr6KrEhXEB47m5hE6xSPIbPw6Xc3hOg9p
	 haNFdm6qp/erJ5ybf4To5tDOaGahTgAMdPd6QFjqYxZygdndEREwUfZbotzTxqPKB+
	 Jqp90YYTLd8sw==
Date: Mon, 21 Dec 2026 10:53:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Alex Williamson <alex@shazbot.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>, iommu@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, 
	=?utf-8?Q?Micha=C5=82?= Szczepaniak <m.szczepaniak.000@gmail.com>
Subject: Re: [PATCH v2 01/18] dt-bindings: iommu: qcom,iommu: document the
 MSM8974 IOMMUs
Message-ID: <20261221-fluffy-pretty-bear-dcdd2f@quoll>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
 <20261219-msm8974-iommu-upstream-v2-1-12882002dc07@oss.qualcomm.com>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-1-12882002dc07@oss.qualcomm.com>

On Sat, Dec 19, 2026 at 01:48:48PM +0200, Dmitry Baryshkov wrote:
> MSM8974 has several IOMMU instances, based on ARM SMMU v1 spec.
> Nevertheless, the combination of implementation-specific registers and
> the way TZ and hypervisor protect those instances make them not
> compatible with the normal ARM SMMU programming sequences (nor with the
> MSM8916 and later programming interfaces).
>=20
> Add per-instance compatibles for the display and Venus MSM8974 IOMMU
> instances. The per-instance (rather than per-SoC) compatibles let the
> driver carry the per-instance prefetch tuning tables, which are not
> derivable from the hardware. Document the meaning of reg on these
> instances.
>=20
> The GPU IOMMU is not secured by TZ and is driven by arm-smmu instead.
>=20
> Tested-by: Micha=C5=82 Szczepaniak <m.szczepaniak.000@gmail.com> # Motoro=
la Moto X 2014 (MSM8974PRO-AC)

Please drop the tag here.

> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/iommu/qcom,iommu.yaml       | 21 +++++++++++++++=
++++++
>  1 file changed, 21 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

