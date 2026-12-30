Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595656;
	b=Xu9dNzU6E39m0GOdGze8jZ9ksRsqRADTp6MA7akwqt1oYO1EM2eC5pEmPlH5MPn7yPRS
	 7JQBQKPt+dliiuI0NASGo/Jz4Qn8qUC8O1q0z1QUP8WlQ4OgFT43zCBpVDinO0ECdOpZW
	 JtlaP0NHWGenMJPU9biXZ/NANLo0BvO7cs1HKOQx3s4MD0zES3QUZ5z1ZTRFGmIiJ2N5E
	 gZKU5GyD4opjND9MtMwYerc+y1zSaSKcFDORyWABUUQN3Chq/mlq60wbgjaUMZNWlSzdO
	 ny+ZrScYpICR90tXWGO4fPEODUv8B/nuI7Hlp8GMsKnQl5FVqz2jA9zQbufFlmCPtbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595656;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=NyQPBQ5IM8KYOkOhfynsrljCaZFjN5HT0bJvFCqr5F0=;
	b=D/z81M2NsM9aZB9mf+yTFuOyZCjac8hPpbjH+t+yDTPxbRb2pOsqeouF6Z2IFkQS9nYP
	 uEOEzKt/pKV0amt+ERq5f1s+BGo7DI7pL/YPCojq+fAA+SH3XWbd8CAWhkK1aQ0Fll2RX
	 /MiAKJByVmNKbWk8noQNfIwq9k3ocOZvzW9UzyRm9pZWgAqHkG2pQlCTI36z8p6dDEPR/
	 eipYpxq5t9/peCL089Nf/CSbZnUPGaU2Cas9M4aQ4gdugSMUTe+omuPpM2ZYaOrrMkByu
	 D+4rkBKnb/Cxx8kRHVSGYoi1o5EyFE823aQY+edKXZ0zY6UI6OoBILh/Er0h4JffeKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=cKJmiFWY;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28DC2606A683;
	Wed, 30 Dec 2026 01:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28DC2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=cKJmiFWY
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D405B1780A7;
	Wed, 30 Dec 2026 02:54:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798595653; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=NyQPBQ5IM8KYOkOhfynsrljCaZFjN5HT0bJvFCqr5F0=;
	b=cKJmiFWY3oeWK/wZcZ4ieTCrq87qN9KeXAUxTYVc9clhp5+F860CrejYAxH2fvuD+4pS75
	+vD6wW0COuD+4L4Gk/dtF277MzjJpCh6RVTU8CoR5TWzhlAVnuI0POfOnQccaneLlTKXwg
	c4SUjwg1rkmU6RVbiePBV1cYoY3PFbBkl5kJ5olOZZ7otxKJYuMr2+/snoeSS4Or6Iq80O
	U+173grR6dIDqH/PSvGSzX1JgGEtRJhZiwWPFA99ik6qvhBc5vE3hv0keG2xJPM/jP+eby
	NDuqMtz6CTEeiOxRfpcpWUWqJGxLwKFuGc67CPGU2V1AkxoIEiI1A8bLzzIm/w==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] iommu/sun50i: Fix write protection of read-only mappings
Date: Wed, 30 Dec 2026 02:54:02 +0100
Message-ID: <20261230015403.2105669-2-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230015403.2105669-1-leow149@lucidmail.xyz>
References: <20261230015403.2105669-1-leow149@lucidmail.xyz>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

The permissions of the read-only and the write-only domain are in the same
register. The driver writes it once for each of them, so the second write
clears the bits of the first one. Masters can then write to memory that is
mapped read-only.

Set the bits of both domains in one write.

Fixes: 4100b8c229b3 ("iommu: Add Allwinner H6 IOMMU driver")
Signed-off-by: Leonard Widler <leow149@lucidmail.xyz>
---
 drivers/iommu/sun50i-iommu.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/sun50i-iommu.c b/drivers/iommu/sun50i-iommu.c
index 1e157e6b3..14579ae6f 100644
--- a/drivers/iommu/sun50i-iommu.c
+++ b/drivers/iommu/sun50i-iommu.c
@@ -478,15 +478,14 @@ static int sun50i_iommu_enable(struct sun50i_iommu *iommu)
 		    IOMMU_DM_AUT_CTRL_RD_UNAVAIL(SUN50I_IOMMU_ACI_NONE, 5) |
 		    IOMMU_DM_AUT_CTRL_WR_UNAVAIL(SUN50I_IOMMU_ACI_NONE, 5));
 
+	/* The read-only and write-only domains share a register */
 	iommu_write(iommu, IOMMU_DM_AUT_CTRL_REG(SUN50I_IOMMU_ACI_RD),
 		    IOMMU_DM_AUT_CTRL_WR_UNAVAIL(SUN50I_IOMMU_ACI_RD, 0) |
 		    IOMMU_DM_AUT_CTRL_WR_UNAVAIL(SUN50I_IOMMU_ACI_RD, 1) |
 		    IOMMU_DM_AUT_CTRL_WR_UNAVAIL(SUN50I_IOMMU_ACI_RD, 2) |
 		    IOMMU_DM_AUT_CTRL_WR_UNAVAIL(SUN50I_IOMMU_ACI_RD, 3) |
 		    IOMMU_DM_AUT_CTRL_WR_UNAVAIL(SUN50I_IOMMU_ACI_RD, 4) |
-		    IOMMU_DM_AUT_CTRL_WR_UNAVAIL(SUN50I_IOMMU_ACI_RD, 5));
-
-	iommu_write(iommu, IOMMU_DM_AUT_CTRL_REG(SUN50I_IOMMU_ACI_WR),
+		    IOMMU_DM_AUT_CTRL_WR_UNAVAIL(SUN50I_IOMMU_ACI_RD, 5) |
 		    IOMMU_DM_AUT_CTRL_RD_UNAVAIL(SUN50I_IOMMU_ACI_WR, 0) |
 		    IOMMU_DM_AUT_CTRL_RD_UNAVAIL(SUN50I_IOMMU_ACI_WR, 1) |
 		    IOMMU_DM_AUT_CTRL_RD_UNAVAIL(SUN50I_IOMMU_ACI_WR, 2) |
-- 
2.98.0

