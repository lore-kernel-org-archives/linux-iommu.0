Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930485;
	b=Gqh6S3h8YtltJYG61F/eIvL/Lx6j2Qqp3b83tvBgSBWgvr8y2syUI363CumcLJDigS2I
	 HoUJgy78MYx5HEnJtoLlIfFoiKdPPoqXxGTElwdWeUPM8qentmT4VMpR2P9+hi1Klb8J1
	 s6dIKZJKn75VriHQQ3GUdAj7BPTyQIZsceFuBlzdGiIVeLM2f9gYtuIwbJFdWk9cISqdB
	 B3bTOix00jasRhRfIOI9BUV8XonInLlhdc5WmcD6VxUwQToFbTaJUypym9FNfbvlP6W7B
	 XwJRhB2IkhnizuyxZp0jrj6zD0eb5Oek+tVOBbbwTQbKMtAbm3nBYvTopuUnW8C2I0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930485;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=ocSH6gV/MkjZbgfL2OlUHnE5s66j5weE9qcsE7qaDGs=;
	b=fyJDShJ5qWdfAozg7uL7j9qHi+nnuSM70R3lI7I5+yibfXUKm0RMtATQX9He4a+48dCM
	 uH8i0DV5PyMO0e2qZaQoeEZ3Tm89lpIkCYRM4m14cLfQE/8kdo0Se6BmyE6+Hpj/epumJ
	 6u/QnxPhx55I5NdM7JaELlUjYjJyfc9+oOXCEYGckEz2eVlBSE5eGzqmFXDCWJHxybAv8
	 KwSFpLJwIwj6a0lIHLFrIN6016PsP8SWoWh601ZEtTtEmK5QtuHNH4Lvzy/KkJ/6nLQaE
	 KJbDeoa8T6Uy8gQUqdFp5+aHZoFdzNczsGp84lqrIDIJ7LIEiqUrpTRlEWvri/M7wVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gr3VBbQq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC89606A31A
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 19:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gr3VBbQq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1023A1F00936;
	Thu, 10 Dec 2026 19:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930485;
	bh=ocSH6gV/MkjZbgfL2OlUHnE5s66j5weE9qcsE7qaDGs=;
	h=Date:From:To:Cc:Subject;
	b=Gr3VBbQqbTwkeviD7kszaHdB90kDJFni08VikdejbqF3d3LwXPEMwF+F6Dn9kVQjP
	 k0f0tzfB0/8PK+qLpyGWtAP3EOm5qIdiVfICJuNVZ9tNRRWPb7HJdTiuw9nRHid2Pz
	 vUDWQPrRaVFtZGcn+y8R0yotYt4Sk70/iHs89LuMTng0e6YCORm684RKRj9SEvxlrs
	 0F5xVMQ3Gm9HhBh7GOLLyX7er+qrpMLtCRl/MJ3iQsxMCUS24wAmTLhNOHDCyE+qeP
	 Ivwhez8SD/Yf3/hEYPGlEioFGr1zGCn9QChMmIYZlpD60v6qwtOjExsr9co1wNR5mg
	 CcCn7OiNrIW2Q==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 9E805780069;
	Thu, 10 Dec 2026 14:21:24 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 14:21:24 -0500
X-ME-Sender: <xms:tPsaa1gNGP6dJ2nfgxKK-MKIup_9SSsru-0vApADwZbYvyXsfQ1s8w>
    <xme:tPsaa02S6USaekplBMa09ncXl6odllaMMlo8KHL2RAMZyhscIuLvp6dwaVQjIJcYU
    d6kzo3pJw9cbjtZ_PjuLNDgZoVWXRa4GNmMU9IrzYUgOb60ao9yOtDK>
X-ME-Proxy-Cause: dmFkZTFoSZ46v+WQS5EMDIQYh9Nb0RF7bFgKXwdpe7MceEfGqGetShG/wf32LMC9Tij/gV
    jGRd578ts/1V4MFrEBjySGWKlAWhgYzltLtua4xYWTQ0WBJ1Ll/Ddzgv4nf4sYwL4xepgF
    k9pTrrylnvdZsG4hovBxv+64xGrQ8CovMmOTqGQr7w0PVleG0NOITnJ/Yfo8r0hNZmiF8C
    OFMBAkVA20str7pwo56GrkQCOfM6Yle38icouaG27uJwaKbmNUMVXRRF8hqzBo5GuQjROZ
    y9pJ2JZgOYJYgNCpu29IPVtHlVUZHUdr/YQL3smPMAooY5XwK9A4j7b+E1LmkXArw7yuie
    17gySHImrKjrGWBLaQ6PkMeT/St8xRuTH2m/7A2Itml0Nez9ALvzlFU2neruM6vHZM1WHU
    fT/uSYo47I0Ey7ZuIZFIWQaB2M/mf0/afrkkOVSx5EzRpRbSW+NfFtuc/OCAFllHiOrv3N
    fZ0fBlzJj3oiJleLWYh9rFTwHN3muTTNYb2RpXcTkZp7TrOV0k8j1HadSH2OGaNk6n/zeQ
    58lLxohRBsrp906mzWJ7fHi3rb9BBuG25pD90jVcNTc0grzNe+VMQ8qI65Ct6g8oIxIOSx
    Sebka1f1ncnf/fhkj+HDzsXiFTho2+C0a1dr4nRENwFlP/4FtytfFoG2BZ+Q
X-ME-Proxy: <xmx:tPsaa3P4SBeHJUHsaYMR_WIfKpRlTL_49iRu6RI2PDM8qXdQGYfthQ>
    <xmx:tPsaa3-STxb0yGRDim0shpP6cAqaXexrvMXUXJT-eaR0B7OJqBZqGg>
    <xmx:tPsaaxHjU8AeXowQiQdvVY7WLZoHYsVfVbSLKeGUeL4ykn8VdTK5LA>
    <xmx:tPsaa-gE1xWpl1o3PVagtJ6eJ9LUOfd1fZ7bWejSutnrlWtFKrjnuA>
    <xmx:tPsaa-tIULqMLe38sV30kmuRZIpduJiDFF_x2HdrurJe1cQNfTqV2QeG>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 35943F60088; Thu, 10 Dec 2026 14:21:24 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AhJsTuRoKwKR
Date: Thu, 10 Dec 2026 14:21:04 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Joerg Roedel" <joro@8bytes.org>, "Vasant Hegde" <vasant.hegde@amd.com>,
 iommu@lists.linux.dev
Cc: "Mario Limonciello" <mario.limonciello@amd.com>,
 "Suravee Suthikulpanit" <suravee.suthikulpanit@amd.com>,
 "Alex Deucher" <alexander.deucher@amd.com>, "Jason Gunthorpe" <jgg@ziepe.ca>,
 "Will Deacon" <will@kernel.org>, "Robin Murphy" <robin.murphy@arm.com>,
 linux-kernel@vger.kernel.org
Message-Id: <20261210190452.31717-1-mason@kernel.org>
Subject: [PATCH] iommu/amd: Keep PerfOpt off while an iGPU is assigned
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The driver turns off translation for a guest's integrated GPU when an
older discrete AMD GPU is returned to the host.

set_device_perfopt() assumes that only the integrated GPU toggles
PerfOpt, a per-IOMMU bit that lets this GPU bypass translation. But the
driver misidentifies older discrete GPUs as integrated, so they toggle
it too:

    integrated GPU is assigned to a guest
      blocked_domain_attach_device()    /* PerfOpt off */
    discrete GPU is returned to the host
      amd_iommu_identity_attach()       /* PerfOpt on again */

The fix used here is to keep PerfOpt off unless every GPU that might be
integrated is in the identity domain. The discrete GPUs that radeon and
amdgpu list are recognized by device ID, and no longer turn PerfOpt on
or off.

Fixes: b32ecac779bb ("iommu/amd: Enable PerfOpt automatically for integrated GPUs")
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix for a regression in v7.4-rc2.  It was only
tested in QEMU with an emulated PerfOpt bit, not on real hardware.

Mario's "iommu/amd: Don't force identity mode for dGPUs with a ROM BAR"
also avoids the bug for cards that have a ROM BAR, but it looks like it
misses cards without one, and virtual functions.  The two patches don't
conflict.

https://lore.kernel.org/all/20261204-superm1-iommu-apu-rom-v1-1-f6c40e4b16a7@amd.com/

 drivers/iommu/amd/amd_iommu_types.h |  7 ++++-
 drivers/iommu/amd/iommu.c           | 40 ++++++++++++++++++++++++++---
 2 files changed, 42 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/amd/amd_iommu_types.h b/drivers/iommu/amd/amd_iommu_types.h
index f98770db00902..eae0dc18aa641 100644
--- a/drivers/iommu/amd/amd_iommu_types.h
+++ b/drivers/iommu/amd/amd_iommu_types.h
@@ -663,6 +663,9 @@ struct amd_iommu {
 	/* Saved PerfOpt activation state, protected by @lock. */
 	bool perfopt_enabled;
 
+	/* APU GPUs that are blocked or translated, protected by @lock. */
+	unsigned int perfopt_blockers;
+
 	/* PCI device id of the IOMMU device */
 	u16 devid;
 
@@ -824,7 +827,9 @@ struct iommu_dev_data {
 	u8 ppr          :1;		  /* Enable device PPR support */
 	bool use_vapic;			  /* Enable device to use vapic mode */
 	bool defer_attach;
-	bool perfopt;			  /* Device is eligible for PerfOpt */
+	bool perfopt;			  /* No ATS/PRI/PASID in identity */
+	bool apu_gpu;			  /* PerfOpt may affect this GPU */
+	bool blocks_perfopt;		  /* Counted in perfopt_blockers */
 
 	struct ratelimit_state rs;        /* Ratelimit IOPF messages */
 };
diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 0f04013f590d4..e03cfc0064679 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -2931,19 +2931,34 @@ void amd_iommu_domain_free(struct iommu_domain *dom)
 	kfree(domain);
 }
 
-/* Each IOMMU has at most one PerfOpt-eligible GPU. */
+/*
+ * PerfOpt lets the GPU in an APU bypass translation. So it must be off unless
+ * every GPU that could be that one is in identity mode.
+ */
 static int set_device_perfopt(struct iommu_dev_data *dev_data, bool enable)
 {
 	struct amd_iommu *iommu = get_amd_iommu_from_dev_data(dev_data);
+	int ret;
 
-	if (!dev_data->perfopt)
+	if (!dev_data->apu_gpu)
 		return 0;
 
 	guard(raw_spinlock_irqsave)(&iommu->lock);
-	if (iommu->perfopt_enabled == enable)
+	if (!enable && iommu->perfopt_enabled) {
+		ret = amd_iommu_perfopt_set(iommu, false);
+		if (ret)
+			return ret;
+	}
+
+	if (dev_data->blocks_perfopt == enable) {
+		dev_data->blocks_perfopt = !enable;
+		iommu->perfopt_blockers += enable ? -1 : 1;
+	}
+
+	if (iommu->perfopt_enabled || iommu->perfopt_blockers)
 		return 0;
 
-	return amd_iommu_perfopt_set(iommu, enable);
+	return amd_iommu_perfopt_set(iommu, true);
 }
 
 static int blocked_domain_attach_device(struct iommu_domain *domain,
@@ -3227,6 +3242,21 @@ static bool quirks_force_identity_mapping(struct pci_dev *pdev)
 	return true;
 }
 
+/*
+ * Discrete GPUs can pass the test above too. No APU's GPU has a device ID in
+ * these ranges.
+ */
+static bool is_apu_gpu(struct pci_dev *pdev)
+{
+	switch (pdev->device) {
+	case 0x3000 ... 0x743f:
+	case 0x9400 ... 0x95ff:
+		return false;
+	}
+
+	return true;
+}
+
 static int amd_iommu_def_domain_type(struct device *dev)
 {
 	struct iommu_dev_data *dev_data;
@@ -3254,6 +3284,8 @@ static int amd_iommu_def_domain_type(struct device *dev)
 
 		dev_data->perfopt = get_amd_iommu_from_dev_data(dev_data)->features &
 				    FEATURE_PERF_OPT;
+		dev_data->apu_gpu = dev_data->perfopt &&
+				    is_apu_gpu(to_pci_dev(dev));
 
 		return IOMMU_DOMAIN_IDENTITY;
 	}

base-commit: 15e8f9651c2027eaee7a0db01a8a219876f47287
