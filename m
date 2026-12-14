Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261447;
	b=aKDYl8l/5yy8PjOS8ssH/H+ZlHjqc4G3Bsz50bDms/BxPbwA28m2YDChytWSKldknoFJ
	 +eWBG4qmixei44YUIWjgG5YzdWKsaBlsf5XiNDmas1ib2XPKkPiDYbd8nkpsCkaEUtU7/
	 E5vFGHa5qd6EVyYfoghbOXBtszP44JwAJzgo483/AKByiJjwABhy1A9pflOluyPr1T0SA
	 qhfnekZ5WGHCV0kvfPaTBY6K8Bafqpqg0ujw4Ytgu7KlG71DG4uOvWimFmppZM9n6G440
	 JnnQLPIkotjM8iiVppLR2U6NmcsBgwKH3JymAxtcQJP0AkpPQiCpld1NOCrh6olcaEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261447;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tRVesMTqSTMDJR1U3JkSlgUMKi7QtBlGaUnLAXnTqUE=;
	b=GnLqTjpW8KQhycCQ8UHpQDPHtuPTLFs80NjqMv/UOG0vO3ZeUUpKBjMvm6GBzfbsDCEW
	 knJGKWulMRYSSyo0zng3KYp5nnMODCuABh7qhhxDLtwibB7WEdCj0m27pLmdraBon569Q
	 kNBxq4oK/BGanAooZk8L2daTjiFDaHdFg5WaD6q6dHg8xJg+2RAiIZcgIqP5IbEGvVKk+
	 AbDS336baIhUEP1TZoJ4OvaJ2ga9asKVxv0NSzyxIur1CoYeXETAmsMMqfLuDYg9E9/nx
	 VO1MSroMCuRlXPqwUSB7LMCQWlo9UNmdfx9NaxJOcOcuxF9wL1O7hCek/txCSdJ4zNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCQzy1VO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31FDC606A327;
	Mon, 14 Dec 2026 15:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCQzy1VO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEA511F00936;
	Mon, 14 Dec 2026 15:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261446;
	bh=tRVesMTqSTMDJR1U3JkSlgUMKi7QtBlGaUnLAXnTqUE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MCQzy1VOzx16stN5GFoFXqf6tzS1VAt/LiOg29pMadfPwB4GdC323r9XHyTAw48ex
	 t+76wo6B5WOLFlBu8A29/PGvlRfeOvgSNcS1n+05BWyI3bKEFlhcErQFCCAvtn1wzK
	 3Qh6T2ZjMvt0tCl7Ccfjfcxmk2c5XcBBNnPhNNW0MC+z00c/FsnY4iSAaTJbBuCZrh
	 TcH7NkxOSmetILjvdczUZxFPJTV+Nf0sP0dur1dXtMR2xCifxunAsLnmkqPSywOswa
	 z3NQaB3mMXPnzwfy1XB3MDKo2BsS9yDeh7/0x+TqSJAMNK7TnPxxHDoXTv2SUTM1Rr
	 PDfaG74EKwHQw==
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
Date: Mon, 14 Dec 2026 15:16:49 +0000
Message-ID: <179725338036.414699.12424626884559808222.b4-ty@kernel.org>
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

Applied driver change to iommu (arm/smmu/updates), thanks!

[2/3] iommu/arm-smmu-v3: Enable an optional clock
      https://git.kernel.org/iommu/c/a5435849d1c2

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
