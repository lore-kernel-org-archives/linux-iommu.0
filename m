Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261442;
	b=zZS4TZSjtAAayvz1gqzgwEpCCBqTyFI4B0+Vyb8WWLswUAF0+w1vCXCTEPggHo/FlaO6
	 8pHnGOVuThOScMLPOdFeXiKabKnxgaooG9uhGK7eIEpC/zdiMuVr93+GB8UcN2FI+LoJJ
	 3JDTrqidV4KIIyhyxigWe/MHwIuoJR1XChY8YTVOdgiB0+7Ocdq1yswcbPp/jd3U2FPzI
	 USniKQ/pjE+H9fPMTRQXdgZ9QjPyfqkHJnQTw7POo9LBfnkh7ER3249DWkacB84mZcqN9
	 2ZeuSbA13ZE9QpKql58S69zYoaQ4LQvw3DsefdqXB57hJkqUk4Q85fChpLxpmvS+ebw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261442;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gTA34eHlG+DbOtlGZi/FcWKkNU1Y2Og6bTe2OBYwHpg=;
	b=1+BY2Bg26JBa+iMa2xL97Km9RsYA9JdRn0d1b27tEc9tgPSYik3Bgsgokv8g1fNVcnXD
	 4wfk3Dp5ewEzPgY5Lc99aixPh8An7TZZuRTnjMcghBcIvoMOLjRmvBA/sjktPgon5wz7e
	 saBGdHSkmnhFm2GDQAXWer78Afa+/7kVicdiYlbW64/TaTsLuCSiQ+44D+ARQ/uu6iAvW
	 FmCRTiIwkFaLMF6Um+oIbMFEUzssqy5tdIqlQni5U2BexvTMXySEEAg5S1/8cyVxTcn1d
	 RO+lSBj2Nr/NijpQ54ATEV4HXYHGNVJjHoc6vuvcwf8iDemWxKkSotHBto1Dy1tvFJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQaZFGfO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90AA3606A329;
	Mon, 14 Dec 2026 15:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQaZFGfO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E7601F00936;
	Mon, 14 Dec 2026 15:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261442;
	bh=gTA34eHlG+DbOtlGZi/FcWKkNU1Y2Og6bTe2OBYwHpg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZQaZFGfOqjdg8gItzB91asJjJCwog5+6mLzEwd1tq6mBPvwb6Rmmn/jCGvop+mOe7
	 g0vXG7HwiBaf0m6/VGWKCec9mWMpDXqTMBf7XHLfo/Fa8R75EIf4m2yKT7OcQtAoy3
	 BUPiH1YB5w7Wt03SqTggAw9pHCkGxVBsHCnuSUrFyjf4b7Wm3RmpyF5EtD7ie6xnE/
	 BwRnQ42Mj+A1a+Z/Ga4RhekiJnuz5sIRw7rpHyJ1P4xmw+k1f+EE0U4EtlKXfPXXgw
	 adXCCkDWFuWI103I1VDK3jMJl8JJNQNXiR3SjQne+yUiedr5BOBqXVW4VAVmN5bdhq
	 UM2tQeKC/Lqow==
From: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Niklas Cassel <cassel@kernel.org>,
	Arun Iyengar <aiyengar1990@gmail.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Pranjal Shrivastava <praan@google.com>,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Finley Xiao <finley.xiao@rock-chips.com>
Subject: Re: [PATCH v5 0/3] iommu/arm-smmu-v3: Keep the clock of the RK3588 PCIe SMMU running
Date: Mon, 14 Dec 2026 15:16:48 +0000
Message-ID: <179725330311.413545.4305146269202991082.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210-smmu-v3-pcie-pd-v5-0-05caafd9401b@gmail.com>
References: <20261210-smmu-v3-pcie-pd-v5-0-05caafd9401b@gmail.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Thu, 10 Dec 2026 20:14:32 +0000, Arun Iyengar wrote:
> On RK3588 boards without an enabled PCIe controller, ACLK_MMU_PCIE is
> gated as unused while arm-smmu-v3 is bound to the PCIe SMMU, and reboot
> hangs in arm_smmu_device_shutdown() until the watchdog fires.
> 
> Patches 1-2 are for the iommu tree, patch 3 for the Rockchip tree. The
> clock can move into the runtime PM callbacks of Pranjal Shrivastava's
> pending SMMUv3 sleep ops series once it lands.
> 
> [...]

Applied bindings change to iommu (arm/smmu/bindings), thanks!

[1/3] dt-bindings: iommu: arm,smmu-v3: Allow a clock and a reset
      https://git.kernel.org/iommu/c/e0060b7dbb9b

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
