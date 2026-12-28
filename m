Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487387;
	b=cYFHMrm7BoDf06C8lYC+iL1/ofcifzbI88r3kabdnoWvTLq/GLLxrLb2dnKr3Ph0uNYr
	 9pNEE40uyCfGK9uvL9Oq9Z1FwWf0ByKDeyZ9+go1Dy3rq8RTpbAwS3HfJThAauKrV3qux
	 vC1abgHzdxM0RZXuCGhG9LuW/A4t/KpkbggRfU6taSY7mjW49N9wWzNjS835pX7R0LpEh
	 FTnaBBTUkDtblouvdmWJp2tBHWAYQhZa3JOX2Da+RomskXOUIlOqGM9PJFgHFjlvPVcbH
	 18IQ+4XYGubGvVqie6gTuh6C76jJgLXG15OPV/+9VfFHE60JQA0w0AHh5UUF4CCuxUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487387;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=67sBK6J45wwWUWMwa38N0SrtD/goR0W6MtR2jELgOGU=;
	b=lo4hzo65crshnVUduYCHsnPktQVid/I4G0QH23R/Sqrop1F4i/JqlyxHDzWaeZQxYB8H
	 T50IRS/5Cqz08NnxlRlGrCv2lDm+PWTBMzXysbZKaPUrWG5vPw6qFKEU03vQbssvrtbrN
	 n8Dl817lwneA4yAoLLLoHlF8BHfV7xEiOD4Ih8B9F5dQMbtukG0u6mexYIuf1g2pellUQ
	 LHA0sL7SF8od7puYUT1loYz5yCozuHQSlh9X0KQ84KW/+YwsZHF0dnxACa0IgXI71Fn3/
	 Uvpuyhu/BeFypfTaWUCRXq6xwIEg5ELsincwKm8WdJSG7hQ0ww8igNFQZmUexl867Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=92FLAuvq;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=PgBs3WuJ;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94614606A31F
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 19:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94614606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=92FLAuvq;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=PgBs3WuJ
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1798487367; bh=67sBK6J45wwWUWMwa38N0Sr
	tD/goR0W6MtR2jELgOGU=; b=92FLAuvq7sBEiZNuvtUzuSnol5RWXzBni6/BzqdFKH/OaIDXTJ
	4F1MPkwIxoEJHlbVEygi1Kmx29r48/ERd/DQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1798487367; bh=67sBK6J45wwWUWMwa38N0Sr
	tD/goR0W6MtR2jELgOGU=; b=PgBs3WuJJsVM2tOdzgbYDjZjV+hLJjIwS6ryzu+8YLiA+stFdD
	OVl3nBqspQowiBQ4n2Fh0bbndL3dejmSNsTuGxTxIITHia/MSJB+csbXNwH+nDM3RBzV+olTH6t
	92e7Sp8NbGRuq9vyfD8156IThFdK7dCkyGCaaIcOBLOqnknhcLIbzKwvZrrwDW3CB2odQBZKUPR
	WU++wSMGAxf/qWgsMb1kSsJABTiRMynzJmbXwHK6VYjfwphKx6cqFg63vMCIq/4CfKh0ZulSbm5
	HscQgYscTYqZNg4R/pDzVHJjcMPg3T/BsF0dGfPBYKxmL2ydhmgwxbSwqUWu7YEpUSg==;
Message-Instance: m=1; h=sha256:btz1eR3HEq7rxBcv0cOp5T32BlvC1eHZCA5yL0gW
	wLo=:+J63U2DGNmdWoPjcZXkANggRP4tJs9O7E8VejaV5Bxk=;
DKIM2-Signature: i=1; m=1; t=1798487367; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGpvcm9AOGJ5dGVzLm9yZz4=,PHJvYmluLm11cnBoeUBhcm0u
	Y29tPg==,PHdpbGxAa2VybmVsLm9yZz4=,PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFk
	ZWFkLm9yZz4=,PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=,PHNldG90YXVAbWFpbmxpbmluZy5v
	cmc+,PHJvYmluLmNsYXJrQG9zcy5xdWFsY29tbS5jb20+,PGpyb2VkZWxAc3VzZS5kZT4=,PGxp
	bnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==; s=v2-ed25519-20261206:
	ed25519-sha256:mw2J8i1C1ZdR6BppFiTKyuVEFPSZPkoo5SJh2RNpzE55jVqrX0aaM8Qeo/0P
	dG+3gvz+XRlMQP6OMCXUO+j6DQ==|v2-mldsa44-20261206:mldsa44:fTGFtqGaJk0F5fmV
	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|v2-rsa-20261206:rsa-sha256:
	iGzgkQ3VMAdG20pWKVobPS/zusQ9xBuez6VH4NbQ+4dA97ChBTTc7dylPgcy7J9tnRf4h8qT
	20+7HXuldN2DURjr3iEPqgsVLrKG3syGD36TM88fEg4qaZKbMwUmfO9U5NqGdQFg9UcFlbEI
	W/V+SRZT1WYMz9vbcjG20hNrqQasn2zuG22B7/fntwnQlawG6QPuQvdtg9YM0t84PB2apiXG
	8Ytvd+xEl+BJG5TxVImRVgmJHr3kdsT6ahiF9KcIynW/OkGQFgxejxszVQTNVHKLmHbbrFmF
	d1O/dENMf3BNZj/IN+YxJ4MIl3HkzSJwDn2UOZxE3kY94UP25sXkhA==;
From: Nickolay Goppen <setotau@mainlining.org>
Subject: [PATCH v2 0/2] iommu: preparations for ipa2 support
Date: Mon, 28 Dec 2026 22:49:20 +0300
Message-Id: <20261228-qcom-iommu-dma-for-ipa2-v2-0-863c61cce9a3@mainlining.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr2Jm7RjaEmtceQ/DopQpjLEttkA0h
 LsLeACXL3n//RkyJaYM18MMiSbOHMMK8ngA25nQEnKzMshCnoWUGl82euTo/YiNN+hiQu6NRO1
 ImFJrZS8K1nWfyPF7L9+rH+exfpAdttxmdJyHmD779SQ27//LJLDAUtXKCFk6XTc3bzg8OXBoT
 zG1UC3L8gWI5v1a1QAAAA==
X-Change-ID: 20261227-qcom-iommu-dma-for-ipa2-7fe1a4773c83
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Joerg Roedel <jroedel@suse.de>
Cc: Nickolay Goppen <setotau@mainlining.org>, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798487366; l=1468;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=+J63U2DGNmdWoPjcZXkANggRP4tJs9O7E8VejaV5Bxk=;
 b=38pqgLAjsniIXXoUH7UUG80uN/dmzA36xC+n9EqTMk1c13ArFo+rJscE0XJ2xH6l9uchcNL24
 8C/GL1sR37bDH044PBO84Q5yZIovpiMhvKM0cc/LKtNhM7Qv/NMrIkP
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

This series adds support for device grouping in qcom_iommu driver to
support ipa2 on systems such as msm8953 and fixes probe-order bug 
where ipa driver should be probed first, and then ipa_bam on arm-smmu 
systems, such as sdm660. This is a prerequisite for upcoming ipa2-series
respin.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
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

 drivers/iommu/arm/arm-smmu/arm-smmu.c   |  30 ++--
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 252 ++++++++++++++++++++++++++------
 2 files changed, 224 insertions(+), 58 deletions(-)
---
base-commit: e79dd793b0596318e0edde5d622e8d6d07c58566
change-id: 20261227-qcom-iommu-dma-for-ipa2-7fe1a4773c83

Best regards,
--  
Nickolay Goppen <setotau@mainlining.org>

