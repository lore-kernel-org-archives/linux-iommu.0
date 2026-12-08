Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747773;
	b=WZnoP8AePMtxJNf7z1p4cPBCEK90wJawDu5Da3mDrLR1t6nGVxQB3eU6aWOHoOruHshN
	 LofkL/ix+eVmXetDYOVdGDXT8FkX3qI9I4Lx0CKSFax0pW/dBztjhrF5nCitHe2xsNh6y
	 YAKmUe5HIm4XlUbFiW4tHesJsOH/oOnRTcHIi5VUJGjNrRCfcwOodPpZ0QAp4rdRrWrav
	 hgAzXsn1LxxB1+Jxq2UIUcB/GuU+Of/zkI0VOVtZZolI/TKiAJRqQRSx76WgdtOXipcQ9
	 IToh3/Bj71F+AYX9ZAFlV5hLAZmUsvAYZFtLvdvQgEUDLyoHEmeNrd0Wtq9AU2r2l6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zKXSaGJ3r3RfK3Yufh8TRqpga7uWsFs1XWqVPWHhpgM=;
	b=rA/RERzudMKD/ImyH7SLCVFHG6fsh71vkVj+4jwZASV7uX05UTxpFfJlqWkRVXwxPrSV
	 ytnSH7B2PqqFtXXOvqeGgtZyUejUEyqgzluOnZAEFzZw4qAY6TlEKU/8g0Wo10p0N+PgA
	 2/9jDIxSE3PCjNuXOqmTl+oNkVBS88bJwS1zih5StbcMTzPYkCTOjsXF2Eui54nuEgSS7
	 2HtxMt/rkf6BtxpqTPVgMRM8rkbBFldQaLmDA8KnCcwFybj4B+xK0IoXSXO3kNdY4HiCv
	 lmT4ryOwCLNQgZq41H7194ECXdDv/YwwEYlgJpAPBlCgzV1bjYpjXnNfq2VFBcAPw3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMI3E21k;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B71606A684
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 16:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0B71606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMI3E21k
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so5189736d50.2
        for <iommu@lists.linux.dev>; Tue, 08 Dec 2026 08:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747772; x=1797352572; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zKXSaGJ3r3RfK3Yufh8TRqpga7uWsFs1XWqVPWHhpgM=;
        b=vMI3E21kwlRsFDDzIqq4oZ+gnT5Zx0CuJQGKO51fppW9oJmXaiaRDl1eIvAaNCAIPu
         ClhavgsxuuvBsste+DvYzNMiRwduRrWq5lRNPgLPoScrJABnM6Htor7k0HGEeRuGbOBl
         /y5j4Iw9uOj746P7VZuRzTlb/pJcMfeiIk1B7k/RDeBDZln2DJOtd+7+3ssj+KRQik08
         WcUmP+3qyiPGIZvIj8LEP5lxv+j9j1QqRFSeIxV/H0gVxG4YJaifYso5ezmUFPyL1Yeg
         oL/vAvnDnFKEtTOu/1QelWbioqOprKEAphxIaMp9cBGNBwez9laQ8DdX1KXYlMbcjNBj
         V8Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747772; x=1797352572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zKXSaGJ3r3RfK3Yufh8TRqpga7uWsFs1XWqVPWHhpgM=;
        b=WvBVDaRLuaQJG1Kdnd5Q7XTH7XynPCKQJLiYdbtZWXxi6zugaWvUzEHmkSDiYkvVpk
         ZP08pIU3YValaFK/OFTriXsA9/Ps+xfatNrN1QT3FzPHyZNMN5lO1f5QVh0N/mxXW3zA
         24MyrBygJs3mkgfFPgwAPWvMZFE/s4RlrjLX6BHPuISerZnqYJdqkNRwGHVvjCWQWwe1
         w40d3ln2WcewIXPBmvQ9kKsHlaWD/M0cVuB126t7h8tIdPoFaCb9yPZK073OX85sAeyL
         hph4gheK50iLx+invSnMTuhv/On++ojKp/De02vRqMsJOFr+gX/qVPxbnuuNDhp3uLIc
         Qcug==
X-Forwarded-Encrypted: i=1; AL+hErGcYVrIBW7bdSh2zJGoxJI6+YwQRus3+UEadIDjKUuGuvyWpJ9CPdS/slmpyn6kJr52yr9a9w==@lists.linux.dev
X-Gm-Message-State: AB4q+uHOKczjhSpC7R7TXWCnfMdguET5yviBVl0hHBZBr8mYtYXrd1cF
	WKF5KAZs7b6HrhznUe46KWa74zKNGvSuCKZRfJoj2BmOzl0Gw7m7jOMG
X-Gm-Gg: AZFdTZf9tgfTbf2Aw1aoWceNsg92pJYtn53E6e2oFfopMrwUMpa4W8XAvLEqzChOmF0
	eM7ridjhLuWQ+swITWF0GtyCkUvYHs2mldls7L52Wy9VmaBMmS8txuZUYY3MHa8dkwwd0D/EssA
	IK7Tu11gAaBdtk8V3hFeK6LG6bE4B+OwVSpuRXHUOnu6PlpGLRCuZurDsEMrKE4hHfjsJZ7bXC3
	q1qcbw7gdtnkAk69eQM0YZVjzUvpRBEPcu3p3Yx+AZXULhbHC+k6JQduQDJQ4CaEHt1nb+6JBOB
	cLM1midvw4Tu4RLsswsJrN8HTYwgzamcu7Z6Ju38Xdr2QRIV3nSiHjrSu1xI15/W0ge1V79FyPq
	+Eq+i6JB+IyFS8koHdpO6NAZJxwH2jtlQzxY8LE5HgVzpGM3W9VyE2nZuq+qkXsUaDwpHk4somX
	D/Q2oOdW5/g2ZZH8YTLq/B2VRjzr2l1FuMYXRdC+44qUcb9Ff11XymdqD8iEWEFPm6GzRvFZaQv
	5bk+EjXp6rlun3pmsg1NXeN9QNB3c+T5bXYBB/H6MGpPgtLRZ+KMANVgzoFBCFf4Lia5dhBm/aM
	l25UJwErf+arW6QkM0XzPaMGe+yqSZMocwdU0JF4C6OQFVBfJGZq+kHjtssj1Q==
X-Received: by 2002:a05:690e:11cd:b0:67e:d925:f584 with SMTP id 956f58d0204a3-67f7245e3bcmr4935821d50.93.1796747771598;
        Tue, 08 Dec 2026 08:36:11 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadd53esm8008d50.13.2026.12.08.08.36.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:36:11 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>
Cc: James Widner <jameswidner2@gmail.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	iommu@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] iommufd/selftest: Reject real devices before mock_dev conversion
Date: Tue,  8 Dec 2026 16:36:09 +0000
Message-ID: <20261208163610.1069158-1-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208011000.GT1074888@ziepe.ca>
References: <20261208011000.GT1074888@ziepe.ca>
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

IOMMU_TEST_OP_DEV_CHECK_CACHE and IOMMU_TEST_OP_TRIGGER_VEVENT resolve a
user-supplied iommufd device ID and convert the resulting struct device to
struct mock_dev without first checking that it belongs to a selftest mock
device.

A real VFIO PCI device embeds struct device in struct pci_dev instead. The
mock-only field accesses then overlap unrelated PCI state. On the tested
x86-64 debug-kernel layout, TRIGGER_VEVENT changed BAR0 metadata from
0xfeb80000-0xfeb9ffff to 0xfeb80000-3.

Reject non-mock devices before either conversion and release the held
iommufd object before returning an error. Use to_mock_dev() after the check
for consistency with the other selftest paths.

The change passed an exact-current full-kernel vulnerable/fixed A/B. The
vulnerable kernel accepted both unsafe paths and reproduced the BAR0
mutation. The patched kernel returned -EINVAL, kept BAR0 intact, retained
VFIO usability, and produced none of the relevant warnings.

This finding, its tests, this fix, and this changelog were prepared with
substantial assistance from language-model-based coding tools.

Fixes: 576ad6eb45d6 ("iommufd/selftest: Add IOMMU_TEST_OP_DEV_CHECK_CACHE test command")
Fixes: b3cc0b7599cc ("iommufd/selftest: Add IOMMU_TEST_OP_TRIGGER_VEVENT for vEVENTQ coverage")
Cc: stable@vger.kernel.org
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
 drivers/iommu/iommufd/selftest.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/iommufd/selftest.c b/drivers/iommu/iommufd/selftest.c
index 25387969ab75..6ca2a1ef9067 100644
--- a/drivers/iommu/iommufd/selftest.c
+++ b/drivers/iommu/iommufd/selftest.c
@@ -1303,7 +1303,11 @@ static int iommufd_test_dev_check_cache(struct iommufd_ucmd *ucmd, u32 idev_id,
 	idev = iommufd_get_device(ucmd, idev_id);
 	if (IS_ERR(idev))
 		return PTR_ERR(idev);
-	mdev = container_of(idev->dev, struct mock_dev, dev);
+	if (!iommufd_selftest_is_mock_dev(idev->dev)) {
+		iommufd_put_object(ucmd->ictx, &idev->obj);
+		return -EINVAL;
+	}
+	mdev = to_mock_dev(idev->dev);
 
 	if (cache_id > MOCK_DEV_CACHE_ID_MAX || mdev->cache[cache_id] != cache)
 		rc = -EINVAL;
@@ -1788,6 +1792,10 @@ static int iommufd_test_trigger_vevent(struct iommufd_ucmd *ucmd,
 	idev = iommufd_get_device(ucmd, cmd->trigger_vevent.dev_id);
 	if (IS_ERR(idev))
 		return PTR_ERR(idev);
+	if (!iommufd_selftest_is_mock_dev(idev->dev)) {
+		iommufd_put_object(ucmd->ictx, &idev->obj);
+		return -EINVAL;
+	}
 	mdev = to_mock_dev(idev->dev);
 
 	down_read(&mdev->viommu_rwsem);
-- 
2.43.0

