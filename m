Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798382663;
	b=vu2GDiXa41DGKSUpzb9bB3ZZIgYegt4mqHwSxqpOoaezw8ZSPJRGE3UMg00PYRXvdlDd
	 Ta8bIk9U9W7qGScpiaa3mjDZa5LdFUCxFCEi3nyzBHDhK9n2uFPxVd61H8T5WX6kmuHoJ
	 5qSw4A55S0aD6EnuQlFHCMKWk5O0cgvAVn+ycTtIR3MRYrixV0A7bAtz535oSzHlmQ/EE
	 /Vwr30O1VrYfY0ixe+cQ+RDpGlKk6MuVVHThzeyfkTtZ/tXhQVNhbdkqMdPsWk6IdKrId
	 4J8n7FMWV7iEB9M0g7ClCerWsUgIhYbOC98Eukxj5i/ncxQcrZkotkirO+k92OeZ06g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798382663;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9EAyzp7nq3V9lDvmXZMCo09+X+pXjVUJOhoPs7rMHVM=;
	b=2Mz8aUcPAjlvSSObiNdVI4Lv5NFDfM4xZjSx14LZ9i7bGKLYZNER3eFoka2FX33I7p2g
	 QCBkrhTd/RQwviJWlziqQzwiMCI0CwIyB0B3sakrhkmONTzYo2m6WY4aMWx0rAnrubURK
	 B6V39TC+DcervNiMcEP6CYjabhBzyuK9s6sTu66zBvFMiBOTwM+HPY95DklNMw0XPHKcJ
	 AXq0UaEC/ETUGJ7Rf6S58EHLhLPGGX6sAtktKTliMQzCkIZuz2jcjqTcIT83i704KPJOW
	 U8KyIfHdd+H4V4KzV+qTKyMz56ehzP6IZDuCSjPEXr3V32h/H4E8yFcF4+dMXIMwwpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=WG+zYBDH;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=DenI8Gan;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41D1606A326
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 14:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D41D1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=WG+zYBDH;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=DenI8Gan
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798382577; bh=9EAyzp7nq3V9lDvmXZMCo09
	+X+pXjVUJOhoPs7rMHVM=; b=WG+zYBDHSxBAM+dVf6BIbbzMkvaj6PaSWsbgbamTuB6TD7mq/J
	7UBPhaYL8U+a8zar0NJclxNaqn4MEwbiUuDw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798382577; bh=9EAyzp7nq3V9lDvmXZMCo09
	+X+pXjVUJOhoPs7rMHVM=; b=DenI8GanTfInYsAzPB8rcRZ5qC1wZF1H/Z1xUxWHIc8F9Kjx8t
	omMhu2lDpDr+WNg06l9VZ1WM33mNxeKjUVTKQg5H1FyZ5yQTjyqcYLIpkEcZook5RMUZhmGvkxL
	HeJOmLinWSxh+qW+Qox1Ff8bolX8U+C+3iXOPcZrKyyPaQKMSS5Fin5qvBn5PFl+1wrtoix5RzA
	btcpLHod7CPzGm8R+SqMZPzjONhd5avmq4uAuhLfkhcQSPEo7Pn9kRMyPjZqkrNYt8Y5uSqmTPk
	+/Mg8ELUtRTyuIThJhEpS9fcoSclFGbiFfT+oQeTUcQShmP9YjzXv/ZcTOmTpaWEHgg==;
Message-Instance: m=1; h=sha256:cCXRGvX6i05vfsjgrZuEFPZjbUC1Ez91t61Rtr+v
	CCg=:mysY6A1xgy4UU0PRv0YNqNKwKmSZ0shs06kM3VYFtOg=;
DKIM2-Signature: i=1; m=1; t=1798382577; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGpvcm9AOGJ5dGVzLm9yZz4=,PHRzYm9nZW5kQGFscGhhLmZy
	YW5rZW4uZGU+,PGNhdGFsaW4ubWFyaW5hc0Bhcm0uY29tPg==,PG1hcmsucnV0bGFuZEBhcm0u
	Y29tPg==,PHJvYmluLm11cnBoeUBhcm0uY29tPg==,PHBhbG1lckBkYWJiZWx0LmNvbT4=,PGFv
	dUBlZWNzLmJlcmtlbGV5LmVkdT4=,PG1wZUBlbGxlcm1hbi5pZC5hdT4=,PGFsZXhAZ2hpdGku
	ZnI+,PG5waWdnaW5AZ21haWwuY29tPg==,PHJpdGVzaC5saXN0QGdtYWlsLmNvbT4=,PGNobGVy
	b3lAa2VybmVsLm9yZz4=,PGRpbmd1eWVuQGtlcm5lbC5vcmc+,PGd1b3JlbkBrZXJuZWwub3Jn
	Pg==,PHBqd0BrZXJuZWwub3JnPg==,PHZndXB0YUBrZXJuZWwub3JnPg==,PHdpbGxAa2VybmVs
	Lm9yZz4=,PG1hZGR5QGxpbnV4LmlibS5jb20+,PHNzaGVnZGVAbGludXguaWJtLmNvbT4=,PGxp
	bnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=,PGxpbnV4LXJpc2N2QGxpc3Rz
	LmluZnJhZGVhZC5vcmc+,PGxpbnV4LXNucHMtYXJjQGxpc3RzLmluZnJhZGVhZC5vcmc+,PGlv
	bW11QGxpc3RzLmxpbnV4LmRldj4=,PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==,
	PHNldG90YXVAbWFpbmxpbmluZy5vcmc+,PG1vbnN0ckBtb25zdHIuZXU+,PHJvYmluLmNsYXJr
	QG9zcy5xdWFsY29tbS5jb20+,PHNjaHVzdGVyLnNpbW9uQHNpZW1lbnMtZW5lcmd5LmNvbT4=,
	PGpyb2VkZWxAc3VzZS5kZT4=,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxp
	bnV4LWNza3lAdmdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5v
	cmc+,PGxpbnV4LW1pcHNAdmdlci5rZXJuZWwub3JnPg==; s=v2-ed25519-20261206:
	ed25519-sha256:pwfgJHogCPaEIC8IRirzbtFK7VmWAQyamXYZR5aplnY087wIrCSnBILo8RaJ
	oPQfKbOIcjIz4eLw8TOg5pBcCQ==|v2-mldsa44-20261206:mldsa44:M1D0XXyzlzXM62Vx
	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|v2-rsa-20261206:rsa-sha256:
	jirJi+OB/mOEvGvOknddyMpee/MxrlsJZ9pwFYlvyinYMpMa7TTEnd2julr2iXvShJoF4xgH
	Szz/M3TZlCqHBSL9eJN5DX6vYzAkqckwa8whZbRF9KfVU2YBwTVlyH73RPz12L98ffdSN2ov
	es0Ba4PnjZaKWLeeb6AcrKS4QjWXMpNRfpb8DrmwcNNi51Dg0f0sbY1PKz0vxvnQT+8jE0Kn
	yR7bQLOIOViQ+0EqSLPhaQKKeRMwVVsPnYn2lutPMb14e7gSg6p4VwlLZM1+/nxGcUnLYhgp
	I1nJ3KwehamSNi0d+aje9vppqo3y9KzkNuvGmyEf/wat+zB48GLfvQ==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Sun, 27 Dec 2026 17:42:51 +0300
Subject: [PATCH 2/3] iommu/arm-smmu: do not clobber group with ungrouped
 SID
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
Message-Id: <20261227-qcom-iommu-dma-for-ipa2-v1-2-43b3a124f7bd@mainlining.org>
References: <20261227-qcom-iommu-dma-for-ipa2-v1-0-43b3a124f7bd@mainlining.org>
In-Reply-To: <20261227-qcom-iommu-dma-for-ipa2-v1-0-43b3a124f7bd@mainlining.org>
To: Vineet Gupta <vgupta@kernel.org>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Guo Ren <guoren@kernel.org>, 
 Michal Simek <monstr@monstr.eu>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Dinh Nguyen <dinguyen@kernel.org>, 
 Simon Schuster <schuster.simon@siemens-energy.com>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Joerg Roedel <jroedel@suse.de>
Cc: linux-snps-arc@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, 
 iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
 Nickolay Goppen <setotau@mainlining.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798382571; l=1267;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=mysY6A1xgy4UU0PRv0YNqNKwKmSZ0shs06kM3VYFtOg=;
 b=7Ga+7nMzO6Edxfwpld7XJiuySUwvm5nUTyQhJf2U9TpLXqYruOYIuIugijQdkF+qa6e5qB2oq
 XijDUMLI/eyD9hIfl3zLRO4QTz8vq7++8EY4quJBmKNegjU0MT2Npq1
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

arm_smmu_device_group() overwrote a found group with NULL from an
ungrouped stream ID, so a device with one grouped and one ungrouped
SID got a second group and reprogammed the shared context bank.

Only assign group when the stream entry has one.

Fixes: 588888a7399db352d2b1a41c9d5b3bf0fd482390 ("iommu/arm-smmu: Intelligent SMR allocation")
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/iommu/arm/arm-smmu/arm-smmu.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
index d233781dfa22..f96a6d12d58a 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -1544,7 +1544,14 @@ static struct iommu_group *arm_smmu_device_group(struct device *dev)
 			return ERR_PTR(-EINVAL);
 		}
 
-		group = smmu->s2crs[idx].group;
+		/* Do not clobber a found group with NULL from an
+		 * ungrouped stream ID: a device with one grouped and
+		 * one ungrouped SID would otherwise lose its group
+		 * and get a second one, reprogamming the shared
+		 * context bank.
+		 */
+		if (smmu->s2crs[idx].group)
+			group = smmu->s2crs[idx].group;
 	}
 
 	if (group) {

-- 
2.98.0

