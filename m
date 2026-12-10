Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796933674;
	b=0N6Jf0ESOQhj/6Cq70vSBo1HHOKbjW4a5vW1BOiNp8ZIEpMiMNZLlhrR1E0hgnk8QnWH
	 dGICAyV1aV4aoHDZBencVwUoYRX87b57pNQVCFcExkL6d6j2QEFN1SRrNDqAIeKjFDwTD
	 ylTF7J1uNao/ZsFtvj4B8PqxBRJs7w0AijW6B+iK7ujxam0SmPrW/W1F/2irXMDCfu3s5
	 IPAWqVMWpcq+LnVeaIT8aN34Ohq7L3VRVQl7ymsqH2eqGeRm3t17D1aYiVlLZLRZTao/B
	 RBrt2JbiYBdc0SK4gveorrY6leCb/IrjZLPFJYYzU+17FWL1w55x+Y/XUHWLWnjYiaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933674;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=eUJ+/ueAcE5t5kxc9gXSv9YhFvycBbuT7e8El69AcJ4=;
	b=FG7z/w4Wiyes/ZY1yyzks8/GFao1rMUrZpRhMQH5Xb5YV5c21FAez/M2nnK/Ff5K09KS
	 nrbFphrYyWQfen+UKKvVfuBElNGeZiKi49LjEXzZB3HdkcBqmDynae38g/So3EtRCsTMm
	 jypA9JhCVes0WhdSTc6NSCXQ4OvahBl77uLdMCj29aZcBZFOQIofiy7U0RawBcfM99DWQ
	 UQTf4HwgvOGg2N0UBzUFNM8hjedBfRNHikbfLlk5Ugu/LPXQXRhYWU39fP8w2Qw37YtZk
	 MY3jQmfpZ9a+B9HwkbOoBOpC+3QhKQqTmuoQ1MERm7TvmEx/MblAHLSAUeCE/GHJ84A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZN1U36U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF752606A31A;
	Thu, 10 Dec 2026 20:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZN1U36U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796933674;
	b=FyAGn98H8T0xr9pNjSKYpFkLW2bzdxl2zv08z5LCHdddUnQ5HA1WCsjcjqSnAaI+X+el
	 07uhwxpahlnVaa6Rn6uRE5FfUk63GKom8SLZ8R25HhE+6J2YoDPXmUpd+dVh92Iux8fN+
	 Q6jr8zjoieKO10N1/WebwSplP+gKdi+N5SPUoF7KKiEmSa0BT8s61Y/Kf4PTUOTdCiejA
	 /WgMJ7jbVkVTuxwslpkmwlpKfyBZetMWCi31TLrRq4iNQMR/d3sEblpMX/Cz4BPH0vZbs
	 LbsClmBO91emjekr5jQMWJymdOCev+epX0IIr4surDmBNNoKAyket7ToLHW3/rCd4IQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796933674;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=eUJ+/ueAcE5t5kxc9gXSv9YhFvycBbuT7e8El69AcJ4=;
	b=B4m4jRPHL0cLFpcRWTVezy21HhKBbQsiiN66au8Tg5aR2nJOEBx/ugH/T+KnKqTsVg1h
	 PBM6bXHfQpFMmgcuippzSR3AjORvsS5acNSQRM5J+xtOwo4izncAj/Ky1z//K26zGKczl
	 bGgtyeEuELO2T069+vnIC4nUfEG28kBt4UCvVntN+SxskESaL9GJUpyveq1sOrwIsKSQQ
	 yRFhEY5LZdzfA+BTKW9aTZVhh6tVt5n7jMN4tLxhSyYiM9b8TOQ+ltkO9C96X+47foql+
	 9vmYrowjFKjJF/obOac5O2BgE9Zdsj/fV1Wl+dyCF5bLOT5FRaM+jMdcV/k/XSM+HSg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 051E71F00936;
	Thu, 10 Dec 2026 20:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933674;
	bh=eUJ+/ueAcE5t5kxc9gXSv9YhFvycBbuT7e8El69AcJ4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=jZN1U36Uf8JBNTSWuQfT9CRdYoBMEXZ1EtGuvmz7kEBS/9p5EHaNw+dvE8nwGYY9B
	 7YSIUGoQ2IBbc0H5+bHP/+tmnhIvbC3IOOTusNW+sIK5SM+8uagZAu/L53EdzrEjLQ
	 ma7i8zmJsGYiqOOTgAIe5cJqnuSsVHP+qMXGTyyKadI68vccWXhEeTX1q8eMXCvszO
	 uVNOzGeeHlG8pI91ngXXGoM0uNjSb7YuarnfT1GTimXMEhitAZcxOnLGha+IYeg+5r
	 FgWZKBQyOSXq4A4FU9OjoUaTubUEkTY/fGAq5eyKxAQPiQoCNZaJ6H5oY36IzdD9Ke
	 jnQ7cKqrQQRHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5A074522BF;
	Thu, 10 Dec 2026 20:14:33 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v5 0/3] iommu/arm-smmu-v3: Keep the clock of the RK3588
 PCIe SMMU running
Date: Thu, 10 Dec 2026 20:14:32 +0000
Message-Id: <20261210-smmu-v3-pcie-pd-v5-0-05caafd9401b@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XNzQ7CIBAE4FcxnMV0F2yLJ9/DeGCBKsb+pCjRm
 L67oJfGxuMk8828WHCjd4HtVi82uuiD77sUtusVM2fdnRz3NmWGBZYAUPDQtnceBR+Md3ywXGM
 DWFENtm5YUsPoGv/4LB6O3xzudHHmlmdy4+zDrR+fn8sIufd/PQIveIl1DcpoKUntT632143pW
 5bXI849Lj0mL3RVEVFJaOSvF3Mvll5krxzJRoHa4uJfzjyWSy+TN0IWBi1ZsDj30zS9Aas1NUC
 AAQAA
X-Change-ID: 20261110-smmu-v3-pcie-pd-a2f127b81d8f
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Niklas Cassel <cassel@kernel.org>
Cc: Pranjal Shrivastava <praan@google.com>, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, Simon Xue <xxm@rock-chips.com>, 
 Finley Xiao <finley.xiao@rock-chips.com>, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796933672; l=3338;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=LuHruAXhaxgqEqW5MKQ7aFcb5RD7nkZbEzEXbSuYKKE=;
 b=Sm6seSNsTepg+G/wz9aRTjWcpez3nmaxAHDyj5e08dij5kCcy/Wp2uLHQoFjLaKH6SM+S2rRM
 6BcLWwepvHIAwImWx3/vYsNWl3p519ZGn79kRHyNqq/QiA4WlVr7buJ
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com

On RK3588 boards without an enabled PCIe controller, ACLK_MMU_PCIE is
gated as unused while arm-smmu-v3 is bound to the PCIe SMMU, and reboot
hangs in arm_smmu_device_shutdown() until the watchdog fires.

Patches 1-2 are for the iommu tree, patch 3 for the Rockchip tree. The
clock can move into the runtime PM callbacks of Pranjal Shrivastava's
pending SMMUv3 sleep ops series once it lands.

Tested on an Orange Pi 5 with the M.2 slot in SATA mode and no PCIe
controller: ACLK_MMU_PCIE stays enabled, held by fc900000.iommu, and
reboot is fast (no watchdog hang); 20 boots with no KASAN report. The
resets property is unused by the driver and untested.

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Changes in v5:
- Rebased on iommu/next.
- 1/3: moved clocks and resets up, after reg (Sashiko). No other
  change, so the tags are kept.
- 1/3, 2/3: Reviewed-by Sebastian Reichel and Heiko Stuebner, given on
  v4.
- 2/3: Fixes tag added, so stable gets the driver change with the DTS.
- Link to v4: https://patch.msgid.link/20261126-smmu-v3-pcie-pd-v4-0-c340c2dbd1d2@gmail.com

Changes in v4:
- 1/3: Acked-by Rob Herring
- 2/3: kept dev_err_probe(): the clk getters do not print, and the
  message records the deferral reason (Sebastian Reichel)
- 2/3, 3/3: shorter commit messages; 2/3: shorter comment
- Rebased
- Link to v3: https://patch.msgid.link/20261113-smmu-v3-pcie-pd-v3-0-39eb4f919529@gmail.com

Changes in v3:
- Shortened the commit messages and the cover letter, and dropped the
  "on SoCs where ..." part of the binding's clock description
  (Sebastian Reichel).
- Squashed the DTS reset patch into the clock patch (Sebastian Reichel).
  His Reviewed-by of the clock patch is kept.
- Dropped the description of the binding's resets property.
- No code changes.
- Link to v2: https://patch.msgid.link/20261112-smmu-v3-pcie-pd-v2-0-3a77bbb6b2c4@gmail.com

Changes in v2:
- Moved the fix for the Tegra CMDQV reference leak on a bad
  #iommu-cells (Sashiko AI review) to a separate patch.
- Dropped the power-domain patches: the TRM puts MMU600_PCIE in PD_PHP,
  which Linux does not control (Sebastian Reichel, Shawn Lin).
- Binding: one clock instead of up to four (Sashiko, Sebastian Reichel).
- Driver: one optional clock, got before the firmware probe so a failure
  cannot leak the CMDQV reference (Sashiko); shorter comment (Sebastian
  Reichel).
- Added the reset to the binding and the DTS (Sebastian Reichel).
- Link to v1: https://patch.msgid.link/20261110-smmu-v3-pcie-pd-v1-0-628819ca44b9@gmail.com

---
Arun Iyengar (3):
      dt-bindings: iommu: arm,smmu-v3: Allow a clock and a reset
      iommu/arm-smmu-v3: Enable an optional clock
      arm64: dts: rockchip: Add the clock and reset of the RK3588 PCIe SMMU

 Documentation/devicetree/bindings/iommu/arm,smmu-v3.yaml | 8 ++++++++
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi            | 2 ++
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c              | 8 ++++++++
 3 files changed, 18 insertions(+)
---
base-commit: b7c5a37f96f4789a69d6d2612961a244237e2fb7
change-id: 20261110-smmu-v3-pcie-pd-a2f127b81d8f

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


