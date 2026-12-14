Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211014;
	b=eHQSTaZo5zur32gFkWQsWWpnQ7UQA4DGTGSkplwVjWGkg7Qh/1RfEtLksMdts6VtUidX
	 5D3cPZtnOCu+KNMLf8wukeai94IF62erbMIRLfvdz/TIoyoTXVdCehQxwT8wCOvSBG5jk
	 6slpCNTFFLjW4ZCdqa/NAWQLq/d1oS3B+U/LdtdIxpqfQ4HGb+gPTx5NngVtBVUxAYQ4G
	 AUCMxErwrKq9bhlOM/itXvDnpH0BVIME2jATjJj4foI9OuQ3Ip8vw69FwmCVPjjJWpgPD
	 ecC55Re7asz9dsBay/pIuohb4zf2hg2vmQ5RiS96S2q0HU50kyQ6EaHyMhmC0WYD/kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5ICRQx5JjG8JhlmFOZ/HdtLeH1dq2SP8aGOBM/bbrNA=;
	b=BqAZbscM0ZhP3mGVhKSwWSxyxb8t7NqFFQ8uflAPPDmZ32Bzc5GNWDEHkgx5HnvMFUDI
	 JWFCG4tqw6ZnS17ZjakE2X6xd+dDzZV+04Ru9drbqL3RvLTj5vL/GK+9ZiZlqqnPViwxy
	 nfiq+C6co5tz6PvlJ4y6kOSK92BDL+/dm13Q+KtZ5IEp+Fu30XW8Xz5M+VXLAb2nt04Sk
	 Xem4hDy+2KYlC5SxpTTqKvR/60ryWJYFV7/jwFid1Qt99c5sHgV9WxdVohiXNb1oEfPw4
	 1PCZZhnKwXA2KudhjwrJYPy6TWHc2csrKG9HX5WAjGGTz+Z0swlwpXFGvQMBhrqFm4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CTvgzPWd;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED55F606A334
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 01:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED55F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CTvgzPWd
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8615cc92488so3519394a34.2
        for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 17:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797211013; x=1797815813; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ICRQx5JjG8JhlmFOZ/HdtLeH1dq2SP8aGOBM/bbrNA=;
        b=CTvgzPWdSIHRY+GrNvPj/rW9wSMsNusTTf1nFjOAMneqMULnU6+/NKAb/qztQRxSsr
         Zz4JzhDZgoFKbOfmmrdv5DLZASW4drCMlylR7stOxMcKJFPSUt8PAGD5ZRBze1eZ1jLA
         Z1YEA61K9p2UlbTrNL4ef9w4NWc7f6d8E6r3ZWdei+uOw1fPP3H8NzFbXARmIlFAAvyG
         WO3FpsY45ANLt36oSiRVPwS5M/eDkPB2MvjvvG8kUWDxCaBYlrLxYGPGzaj+RkBV7CYF
         vnVNJhmQrCZTqKn0c4jgXCcoRn+idwUHM62BVjhD/jp1efAx6yDclTWb/mftui5xbbQF
         qRnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211013; x=1797815813;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ICRQx5JjG8JhlmFOZ/HdtLeH1dq2SP8aGOBM/bbrNA=;
        b=WNJdm6GsI2BTyObOkRsBdkMiwYJvlk3wC4yF1TvlTVmbh9mfNwsWbIvY/wc7QHm9XH
         QHgtM8mKgGfGEjUXOk8GYYtyMJtH0o1LWeFOA0eIREmk0r88IQKpDoIF841t/xGUAuO1
         CLkyF5z8b/YXbfc0o0y3holCZ3X8Mj7m/f8Ff2mqUOen5thSUThw2HmCj5W9bg4sMVRc
         eAGprOKkjku6DzILBUNKzqyNntBkQ+LbHeO4IK/+hT/J93vTTtK+1CTp43cfHmoRH/GM
         X8WvjwdfKAAfi+4gjFY7LqE/wSelkB8f+BedwiENG2wy9ASh8iJXvaQp1tTqlYFWAyFl
         mzYw==
X-Forwarded-Encrypted: i=1; AL+hErHLft0G6NvV0DE+hBry3lt3ccHvLBV8lfFNMIrPqXpz9ANGOkRl5nzUoxBMdBH51TuRXalRkA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/9x0aEpOihQO0CG5Z5y0b71NYeqnb6O8OB+yFWRk+U7jPHCRWk
	Z0Us3AVa771hbpVdo5u+gSKvcsmkk8nhcqq91ko9sdwDjO2+K4UTu9PDqdPAOuYDavitcF9/7cO
	EWW746nMYSN00ow==
X-Received: from iobdk19.prod.google.com ([2002:a05:6602:1b13:b0:9c3:eac2:1bcf])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1522:b0:71b:80a8:27fd with SMTP id 006d021491bc7-71c5fbe157bmr6194025eaf.69.1797211012844;
 Sun, 13 Dec 2026 17:16:52 -0800 (PST)
Date: Mon, 14 Dec 2026 01:16:31 +0000
In-Reply-To: <20261214011648.1324877-1-skhawaja@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214011648.1324877-1-skhawaja@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214011648.1324877-2-skhawaja@google.com>
Subject: [PATCH v9 01/18] liveupdate: Export symbols needed by modules
From: Samiullah Khawaja <skhawaja@google.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	David Woodhouse <dwmw2@infradead.org>
Cc: Vipin Sharma <vipinsh@google.com>, Samiullah Khawaja <skhawaja@google.com>, 
	Pranjal Shrivastava <praan@google.com>, David Matlack <dmatlack@google.com>, 
	Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>, 
	Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Ankit Soni <Ankit.Soni@amd.com>, 
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Content-Type: text/plain; charset="UTF-8"

From: Vipin Sharma <vipinsh@google.com>

Export liveupdate_register_file_handler() and
liveupdate_unregister_file_handler() so live update file handlers can
be registered from modules. iommufd uses them in a subsequent commit,
and it can be built as a module.

Reviewed-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
Signed-off-by: David Matlack <dmatlack@google.com>
Signed-off-by: Vipin Sharma <vipinsh@google.com>
[skhawaja: reworded the commit message for iommufd]
Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 kernel/liveupdate/luo_file.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 9bda37b0dc4f..de6c7fe6f4fa 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -936,6 +936,7 @@ int liveupdate_register_file_handler(struct liveupdate_file_handler *fh)
 	up_write(&luo_register_rwlock);
 	return err;
 }
+EXPORT_SYMBOL_GPL(liveupdate_register_file_handler);
 
 /**
  * liveupdate_unregister_file_handler - Unregister a liveupdate file handler
@@ -953,6 +954,7 @@ void liveupdate_unregister_file_handler(struct liveupdate_file_handler *fh)
 	luo_flb_unregister_all(fh);
 	list_del(&ACCESS_PRIVATE(fh, list));
 }
+EXPORT_SYMBOL_GPL(liveupdate_unregister_file_handler);
 
 /**
  * liveupdate_get_token_outgoing - Get the token for a preserved file.
-- 
2.56.1.987.g2ec0ab4260-goog

