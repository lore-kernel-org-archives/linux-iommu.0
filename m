Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595661;
	b=pdJEg+4HOjaXBvIIZmk5I5ZmqebagI+0mdKTt8VYkGOYnuUp0lzEoECQf6n1b77Hkw2f
	 aDyTG4p7klv5i3mZAjvLIC/UI5HtDcbAiHDgnk+ubLzH8vBRC9Nlc6rV0mHCIEAZzz/rE
	 FL9wQNKTxR782xfqPBnXopYQSlvTsG8qn613OGWsuIk/Y9fVWgjvov3ANDfqKxBAE/3B6
	 EntuijpAHpvAbRpYUeb583Q1t0WYecd+RBCmbyeOtVE/Ha7Qm0OAJiJHD6mEex86PD8Pr
	 9WA6GeNzgRwnmbnAazoA3yY+UXd5T9/aMZMGPenAsdeG0EYdaaoP4/SBJljo14g/cbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595661;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=8y9h5MvtX/DBL5iIHB1CUBl9DAHUVVBR4Abi8KSmIxM=;
	b=dYUH1N316+vhymceCN6nLYDGxIxdR0t+itkJEqTnJKxJ5ngtzHTt+SBSzQgFymv1E/XH
	 FQBbHYAuCKVSFKUaCpa+N8w4U5k7gcoeHZXnTcE59tXdq9YtkcchY0kgvsTLW8J/XRpEH
	 kiJ8vrrDRcOFOt/bSzmdyESh37s7V9W/fcfqtbFl5mTIUQKChzPJqJFyXAUoEYtU+PRGh
	 XMspfmCFvHov2w/J96E1FFTtOkTYC0E/wBqsJfGkQ5apN6rFnMOjOV6dh04vaDnY7OJcS
	 us9EYO8ewzSFFEMiLUu+PH50o39f0wScZAc8UQV0Ze9z+weUVhKjqfzFAlY4D9e7fWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=UWn8h4iD;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2185606A684;
	Wed, 30 Dec 2026 01:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2185606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=UWn8h4iD
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5579A1780A7;
	Wed, 30 Dec 2026 02:54:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798595658; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=8y9h5MvtX/DBL5iIHB1CUBl9DAHUVVBR4Abi8KSmIxM=;
	b=UWn8h4iDR8npIGv2s9e/NbdNxEpZJaWaW4WaLsSgWt9Q2ecSlVKe2s+H3XzbPdJ2b5CbZU
	ngVxcXXjeqRpX3T/R24ULO6HHkJerTT9sSKAk0Ors18qNa91uu85DDJ8lmhHVRncOxGCms
	1Fs5uQQBrfoq719d2WMCrNU8ZsfiLFSdQUWmPoTtE0JXZt2bwmNVoGcJuWL/faYE7SLrne
	yvAXvlKZNOunY1PGUyWlTWfZxCcyhL4MWmt4ugqBKF652knbEYmuwyq8K+p5Rpp+od6jV7
	KMnVoo9J5JvzMRpw35wF6V3mAtIhhJQbcjQt+p+qEg4xXHFoDDJrDi2Q5hi0qw==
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
Subject: [PATCH 2/2] iommu/sun50i: Restore the registers after system suspend
Date: Wed, 30 Dec 2026 02:54:03 +0100
Message-ID: <20261230015403.2105669-3-leow149@lucidmail.xyz>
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

On the A133, some IOMMU registers are cleared in system suspend, among
them the interrupt enable and the domain permissions. The driver only
writes them when a domain is attached, so they stay cleared after resume.

A page fault then raises no interrupt, and the master that caused it is
stuck. If that is the display engine, the screen freezes until the next
suspend.

Turn the IOMMU off in suspend and set it up again in resume.

Signed-off-by: Leonard Widler <leow149@lucidmail.xyz>
---
 drivers/iommu/sun50i-iommu.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/iommu/sun50i-iommu.c b/drivers/iommu/sun50i-iommu.c
index 14579ae6f..2d0ace757 100644
--- a/drivers/iommu/sun50i-iommu.c
+++ b/drivers/iommu/sun50i-iommu.c
@@ -1086,10 +1086,45 @@ static const struct of_device_id sun50i_iommu_dt[] = {
 };
 MODULE_DEVICE_TABLE(of, sun50i_iommu_dt);
 
+static bool sun50i_iommu_is_enabled(struct sun50i_iommu *iommu)
+{
+	return iommu->domain && iommu->domain != &sun50i_iommu_identity_domain;
+}
+
+/*
+ * The registers may be lost in system suspend. The masters are suspended in the
+ * normal phase, so use the late and early ones.
+ */
+static int sun50i_iommu_suspend_late(struct device *dev)
+{
+	struct sun50i_iommu *iommu = dev_get_drvdata(dev);
+
+	if (sun50i_iommu_is_enabled(iommu))
+		sun50i_iommu_disable(iommu);
+
+	return 0;
+}
+
+static int sun50i_iommu_resume_early(struct device *dev)
+{
+	struct sun50i_iommu *iommu = dev_get_drvdata(dev);
+
+	if (!sun50i_iommu_is_enabled(iommu))
+		return 0;
+
+	return sun50i_iommu_enable(iommu);
+}
+
+static const struct dev_pm_ops sun50i_iommu_pm_ops = {
+	LATE_SYSTEM_SLEEP_PM_OPS(sun50i_iommu_suspend_late,
+				 sun50i_iommu_resume_early)
+};
+
 static struct platform_driver sun50i_iommu_driver = {
 	.driver		= {
 		.name			= "sun50i-iommu",
 		.of_match_table 	= sun50i_iommu_dt,
+		.pm			= pm_sleep_ptr(&sun50i_iommu_pm_ops),
 		.suppress_bind_attrs	= true,
 	}
 };
-- 
2.98.0

