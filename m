Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576492;
	b=X453gAFnPIUZpZ+cLw7kd3PEBgnKqLylC1Kc9Rw2/SvEjq15CA7/GazdXYAZO6PQlTdH
	 FA9hN+7rDA3kN0fNOy17uwv+UAA4CkyvepN+v94GFll10xeU4eB1kQrjXJWl7mbiVRQv/
	 pgYERnAl5PwueAjazs2Z7uHhrqDysXZXvkDBNEO4JaAmLrZc0ZMAMcOY73ngHlWGpcjz1
	 J9I78gx/8FYkqtJZvAFbk5fRa7Cw6vT/G4wO1QgUgETJJgxYW1F38RcucZ7J/iuYlqnPL
	 wAwqpi7PYWKZUL999MRYg9MdWnTrKAjaI++bDsNnZgmDic4Vn3QhrhkCGpoV9dRy5qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576492;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jAqOlsdOmZlQfZDICDc6aaR65/WUmhSCqg2J+qlZ/tk=;
	b=Pz80H+qytERk91yQIEIvISD6NIXANQHGhIdpMwCSjSz4mi7fk2feqosXMJ4JSgzzOAuH
	 +5CKP0s02BtCTiTid76+BEX9+3UX+lun8q/4r2WuLODyQ7i3uQB99iwtvyKv7bY2aZjj/
	 4oBjpn53JVuNJJBJJWZhyvGzkXjgZi3HDvPGt37s6skvlAjZHH+gGhHNlVRkXtpchrEJk
	 48hc3do+DU4Wh2WnRWhb6lDBDx++eqVNh5GWZ48ei3TYL/FPegileQ5QtEayzEtiFhaVe
	 v6Srx49ILssKH6+1XURaOSDKNoeclbFh+kGIhM5Vdti/Q54csgsLPf2SA3zk5USe/TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=ntAW2EGZ;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=QrWTmrMJ;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31FA4606A31F
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 20:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31FA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=ntAW2EGZ;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=QrWTmrMJ
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1798576473; bh=jAqOlsdOmZlQfZDICDc6aaR
	65/WUmhSCqg2J+qlZ/tk=; b=ntAW2EGZAMlIq/9Z4zIqnBUPHPbi1rnnZxxLrRSvOKaOt3phtZ
	9pxVeWiUJ14YHzXFA7F3THQlPSZwrNBOQ6CA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1798576473; bh=jAqOlsdOmZlQfZDICDc6aaR
	65/WUmhSCqg2J+qlZ/tk=; b=QrWTmrMJGbTTcBE+sXhH3H+8cGFqun/R9/vjKDLFOVbPnC23V4
	n6E0PHF0v8Lw5o/CAWKNOaNcZf+8K5HIBUue9d/16gYimUm3JReHoqSTB4+6uDCIlraJS9nojoc
	7oIh871WHed0PEoHDQDSUkIQfF4YVuGKE18sYVAMZmhpvKmezfDCQxM+aSHXBZAezNrLZmHc2mO
	kBlVSLPWMxgxJqu1njQKojxLhGoT2jFTZDwyf6vrzYjpWfPD6ZXuyIQFHz4aoc/uvVQDYYRsn0z
	fgzSJXm7+2VIRSB58F/D4NOGVhzZUvlUiFP3vQ2E9b0KpaP8tSJE7C9BQycuzZZWm4A==;
Message-Instance: m=1; h=sha256:GeghYZhMeZZ42s2vmBuSFzSmlqSgEBq0HNlh6w/9
	05w=:Lo2uCcWFIiN2Uwws4ATgJA92hP89Nb9DDi0SniU+Etc=;
DKIM2-Signature: i=1; m=1; t=1798576473; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGpvcm9AOGJ5dGVzLm9yZz4=,PHJvYmluLm11cnBoeUBhcm0u
	Y29tPg==,PHdpbGxAa2VybmVsLm9yZz4=,PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFk
	ZWFkLm9yZz4=,PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=,PHNldG90YXVAbWFpbmxpbmluZy5v
	cmc+,PHJvYmluLmNsYXJrQG9zcy5xdWFsY29tbS5jb20+,PGpyb2VkZWxAc3VzZS5kZT4=,PGxp
	bnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==; s=v2-ed25519-20261206:
	ed25519-sha256:GksLIOwJ32LXIXb0lIDD/HKTX4jWLPk+Pv30tKN1+N+UF3J5NFJ5GgkBHohb
	+sdB5GeUqNBBebJaOH/qPj3vBQ==|v2-mldsa44-20261206:mldsa44:5XJcIWihv0DCVin1
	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|v2-rsa-20261206:rsa-sha256:
	tLsVgF/X0TGJtPKCvDRNi/jmC4+1ehtlZdABAZO84Pdy/570PBYSZmgdhY8pGZZLOMOF/5mg
	jjMVpFh4oW/AAyDlMtEga5P2Cbmz03BSAQwV+ugWDEG/rS38GjYLhDqH3bZyW0rEboUCWXWg
	oJwRP3tz3nGSN9qGpAG5FiWEfaP3mrBgtvndTcf+NpUrS2tHAcRx8V5g1Xb7Md4xZiXOksJI
	qmrz4UYx6ipTdX7sgeareOiti1hQUdoOcaEVwIGDj10XEh8fpEyu8FIaXCxtJol3fmqOV99c
	c9SK0T48yOpR/DwtcAlBxQIIPrggPU0cOPkiJ7ALXMpYRz7LWesnFw==;
From: Nickolay Goppen <setotau@mainlining.org>
Subject: [PATCH v3 0/2] iommu: preparations for ipa2 support
Date: Tue, 29 Dec 2026 23:34:29 +0300
Message-Id: <20261229-qcom-iommu-dma-for-ipa2-v3-0-69a0a96a7818@mainlining.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBQFr0K69hvaEoquvIdxUUoL39gWWyAaw
 t2luDExxuUk783MJOqAOpJjNpOgJ4zo3Qp8lxHVSddqwGZlwnJWUsYE3JW3gN7aERorwfgA2Es
 GwmgqCyG4qjhZ333QBh+b+Xx5cxzrq1ZD0qVFh3Hw4bmlJ5p2/ysThRwKXnNJWWFE3ZysRHdDh
 67d+9CSlJrYp6z6LWOrrCq5KqlS+iD5l2xZlheC50VlIgEAAA==
X-Change-ID: 20261227-qcom-iommu-dma-for-ipa2-7fe1a4773c83
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Joerg Roedel <jroedel@suse.de>
Cc: Nickolay Goppen <setotau@mainlining.org>, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798576472; l=1888;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=Lo2uCcWFIiN2Uwws4ATgJA92hP89Nb9DDi0SniU+Etc=;
 b=WbfRgvQm8BeC/Suh4TKxXp1h1IhYqfdKiRPfoo8Bun0Lo455vt/n3cSm/BvZJCs3AGD1L6C3k
 fQc4T4A72W8DxJGogBEEp5gCe6eZrew6HoveoNfhaN4d5mkxIKsjxr6
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

This series adds support for device grouping in qcom_iommu driver to
support ipa2 on systems such as msm8953 and fixes probe-order bug 
where ipa driver should be probed first, and then ipa_bam on arm-smmu 
systems, such as sdm660. This is a prerequisite for upcoming ipa2-series
respin.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
Changes in v3:
- Removed the second declaration of addr in qcom_iommu_tlb_inv_range_nosync (Sashiko).
- Wired release_device callback (Sashiko).
- Added spinlock into ctx and domain scans (Sashiko).
- Disable SCTLR on leave (Sashiko).
- Replaced 0..max_asid scans with per-domain ctx_mask bitmap (Sashiko).
- Link to v2: https://patch.msgid.link/20261228-qcom-iommu-dma-for-ipa2-v2-0-863c61cce9a3@mainlining.org

Changes in v2:
- Dropped export of internal dma function
- Fixed early return in arm_smmu_device_group (Sashiko)
- Fixed memory-management issues in qcom_iommu (Sashiko)
- Link to v1: https://patch.msgid.link/20261227-qcom-iommu-dma-for-ipa2-v1-0-43b3a124f7bd@mainlining.org

To: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Joerg Roedel <jroedel@suse.de>
Cc: linux-arm-kernel@lists.infradead.org
Cc: iommu@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org

---
Nickolay Goppen (2):
      iommu/arm-smmu: do not clobber group with ungrouped SID
      iommu/qcom: Group devices that share context banks

 drivers/iommu/arm/arm-smmu/arm-smmu.c   |  30 ++-
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 390 ++++++++++++++++++++++++++------
 2 files changed, 342 insertions(+), 78 deletions(-)
---
base-commit: e79dd793b0596318e0edde5d622e8d6d07c58566
change-id: 20261227-qcom-iommu-dma-for-ipa2-7fe1a4773c83

Best regards,
--  
Nickolay Goppen <setotau@mainlining.org>

