Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285721;
	b=r7NQQ09OKcZ/F8ewyFCAGgLEEmCJaGbMi63ZWBm1Ewqe/Hiohxb5gJBWrPZW7eSop1qk
	 u5Ed32eh6x98pMWx8jH5jpgvzHdd09/+VnDV7juxkFoEzdRQlUXC1jwfyBvo/EsrTXs5H
	 8wbu5MNIKOefLBlGbTMB5Jsbz7KevV1TIs5T6o81hkfYjXl8oVikoD+dc6IfY6N2gf7R2
	 TpSDYDz8+dc4ERTdzDv9DnEjCAHJfPbbDLXPvEu2RsYwXPUneyuJAcsO/1+OHZGK4k+OL
	 FAyzk3SCVTtKNzdIe9zeVNKo7iIaQ6Rb7qvCyeAePlaArjJ/rRpTzdCMYY44yAOOXSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285721;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=CuL2J07j2SS6Y+WAOn67aswkum9brlHPcBHUSDf2vls=;
	b=jnDKCpwog2X35qGaMlpXdz+Eie9NobYsKB7tmELhK1bCIb18N5ZPvQz/mdlDxA/BM7FZ
	 YKImo9PH9hR6X++qrrNyjsfNclkavzMSgDcth9KUOg08LvZ0CFdxioNAJoE/rrnzYGUHi
	 fY5fTOR6QOCsW7vubuhHaWvz5MWinHBORRbc7kuNJrNOshtYq2gITgbF9ACkqTiPGeCRB
	 xVqOl4YKYAlGcwdiTapZIwJE6k80NvoVLQx5Dlj4YhnLFju2BZkHiDb6DFs932epRmP91
	 TT3upMHXlqgNjeC0qmamTOrylkzOSG1Rfv4BMzx0rrAqESmZPycd59Ut1N2EVnE4Z9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWlH3Sdd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BA9606A31A;
	Sat, 26 Dec 2026 11:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWlH3Sdd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285721;
	b=twno5kzaSPnNDzDiM2Mmf7zelaLS4UYXsJaquUjvun8MpAQyiuVYySjRzOblbAIZAInb
	 muzNIc6nJxfO6Hg/zkvh/eFtmwPCXOgDNRN4+5l1bovEzez3ab0OKN87DzEDxrfeTvBnR
	 tbqV9zw1rqS5vRHmvF2sWT5U4oUFkLQu0jFt2jPwiIcdpYWaPsRbdAWGsLyd7ee8syJEc
	 SQrZsMCDkKIVfS0V3DSd/NEUM9u7Rr8CnYz9IMBu6OAHJr3apeSjf/fcGvOG2mowDalws
	 Ztw+jw6CUHWRTKqiVDOCospALVQUXQEKA2r6pUNCZ2aNGu9hZvIAzChRYA8U8oT27RQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285721;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=CuL2J07j2SS6Y+WAOn67aswkum9brlHPcBHUSDf2vls=;
	b=Ps/t3J06s2vJAqNPwE+9dmu4Bdls3PMAZ28V5/OXCJ5YRtujabGxpAB/jDC1XkJoORbM
	 kFWuzmFXdSaP//dvnRjtDuk7wssX46j8NfUUi4T/vLrBihMDHZfQxufiPyYYmeFpHbdIG
	 E1nrxVs5Bxsv2dTdaaiCfNfXrrBYahi9TznlQ5cX2jZT3IO3BrqR9+H5oZ2ohLzNo2a06
	 zoXGqODrpL9nK51js7k+EQRsMDISDBVTnyc84ST5n9NFik9Aj+AaMhSA52eLQFKWYwMgT
	 E9kSu3loU6ijlsYGh+cVm0W0YSmFPYnifiHpaldoDh4RsAhWFUhBMPv1JQ74MeGv1kg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 93B3D1F000D9;
	Sat, 26 Dec 2026 11:48:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285721;
	bh=CuL2J07j2SS6Y+WAOn67aswkum9brlHPcBHUSDf2vls=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BWlH3SddGndLRfHiHpT2xK1uFm7hmWI/1IWJurf5BmCfc7r2G3+tVGr5zDoLdeu8h
	 OvPIjAoBu0qCuy2LyWsbB7m4OXBtj2bUbndP+hAHbRfa2r6xREktGoBHzb2ShKdHtB
	 dRPlHRZTe3EiH0GqMXKwjo8E4uUs9diPOOdFPXWc8qKcUqHodAvYnHTYAGb0G5o80B
	 3KW44Fo9H6AbtKCkcODOo+EnT0TFhQpVE/8wM5ex+13teu5k3+uHm9YImwNKv7cZqy
	 Fz5/2wmCkzImMB5HeiZaJMMjFkOBC068G6q+bMfj/isr05Lyi0DpN8jhLpc7FIQxY8
	 /2INX7Og7a0Hw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F69D57C3B;
	Sat, 26 Dec 2026 11:48:40 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/5] iommu/exynos: Move rpm_lock to sysmmu_drvdata and fix
 owner lifetime
Date: Sat, 26 Dec 2026 11:48:38 +0000
Message-Id: <20261226-iommu-exynos-owner-lifetime-v1-0-d55d25fefc95@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NSw7CIBQAr9KwloRShKZXMV3weegzFhSo1jS9u
 2hdTjKZWUmGhJDJ0KwkwRMzxlChPTTEXnQ4A0VXmXDGZcu5pBinaaawvEPMNL4CJHpDDwUnoN5
 0glsO0ilGauGewOPyq5/GnfNsrmDLN/k3Ejzmui27RozOQG2dYBkaZrmxCpTyvRb1f3TS6U5pJ
 vpKHpRzwgAXZNy2D1Amru3LAAAA
X-Change-ID: 20261226-iommu-exynos-owner-lifetime-fb342c2e6d70
To: robin.murphy@arm.com, joro@8bytes.org, will@kernel.org, 
 m.szyprowski@samsung.com
Cc: iommu@lists.linux.dev, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285718; l=2736;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=RixIXKL73DxFXRs5VNYfJFYjQOkYoM4G7EAcA1dqEvo=;
 b=tM4ulCduE1G5RAuSAc7Ca/PjcnshU1ybsfdxFCweqh4w5PeTH7Owo3YDYaHVPkM3fgDCBi0D0
 mcPPNyMa8cAAzY0eaHmpTT8wYqSIbVu9lfap5KHNF0QFAqYG4k3tdN0
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

This 5-patch series fixes struct exynos_iommu_owner and data->master
lifetime bugs in drivers/iommu/exynos-iommu.c by moving rpm_lock into
struct sysmmu_drvdata, tracking rpm_active across both runtime PM and
pm_runtime_force_suspend()/resume(), fixing locking/PM bugs in
identity_attach() and domain_free(), serializing data->master in
of_xlate(), and properly releasing owner/link/master state in
exynos_iommu_release_device().

Overview:
  1/5: Harden exynos_sysmmu_irq() and show_fault_information() against
       NULL master and zero pgtable, moving WARN_ON(!data->active)
       under data->lock.
  2/5: Move rpm_lock from owner to sysmmu_drvdata, add rpm_active,
       initialize list heads in probe, introduce
       __sysmmu_detach_controller(), and fix identity_attach()
       multi-device detach and RPM_SUSPENDING/RPM_RESUMING/force-suspend
       races.
  3/5: Fix self-deadlock and sleep-in-atomic in
       exynos_iommu_domain_free() using __sysmmu_detach_controller().
  4/5: Serialize data->master ownership checks and updates in
       exynos_iommu_of_xlate().
  5/5: Safely detach (defensive), remove device link with
       device_link_remove(), clear data->master under data->lock, unlink
       owner_node, clear dev->iommu->priv directly (avoiding lockdep
       splat), and kfree(owner) in exynos_iommu_release_device().

This series stacks cleanly on top of the previously sent probe error
cleanup patch ("iommu/exynos: clean up runtime PM and dma_dev on probe
error").

Known core boundary:
- Partial multi-SYSMMU failure inside of_iommu_configure()
  (of_iommu_configure_dev() / of_iommu_configure()) frees dev->iommu
  without calling ops->release_device() and requires a core rollback
  hook in a separate patch.

Testing:
- Compile-tested per patch (bisectable) on v7.4-rc7 (arm64 W=1
  KCFLAGS=-Werror) under both CONFIG_PM=y and CONFIG_PM=n.
- Not runtime or lockdep tested on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (5):
      iommu/exynos: Harden fault handler against NULL master and pgtable
      iommu/exynos: Move rpm_lock to sysmmu_drvdata and track rpm_active
      iommu/exynos: Fix locking and PM handling in domain_free() fallback
      iommu/exynos: Serialize data->master ownership in of_xlate()
      iommu/exynos: Release owner state and clear data->master on remove

 drivers/iommu/exynos-iommu.c | 238 +++++++++++++++++++++++++++++--------------
 1 file changed, 159 insertions(+), 79 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261226-iommu-exynos-owner-lifetime-fb342c2e6d70

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


